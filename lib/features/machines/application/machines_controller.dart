import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/application/cached_fetch.dart';
import '../../../core/application/realtime.dart';
import '../../../core/application/site_scope.dart';
import '../../../core/application/sync.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';
import '../../../core/providers.dart';
import '../../../core/realtime/realtime_event.dart';
import '../../auth/application/auth_controller.dart';
import '../../dashboard/application/dashboard_controller.dart';
import '../data/machines_repository.dart';

// ---------------------------------------------------------------- query

final machineQueryProvider =
    NotifierProvider<MachineQueryController, MachineQuery>(
      MachineQueryController.new,
    );

class MachineQueryController extends Notifier<MachineQuery> {
  @override
  MachineQuery build() {
    ref.listen<SiteScope>(
      siteScopeProvider,
      (_, scope) => state = state.copyWith(scope: scope, lineIds: {}),
    );
    return MachineQuery(scope: ref.read(siteScopeProvider));
  }

  void setSearch(String s) => state = state.copyWith(search: s);
  void setSort(MachineSort s) => state = state.copyWith(sort: s);

  void toggleType(MachineType t) => state = state.copyWith(
    types: state.types.contains(t)
        ? ({...state.types}..remove(t))
        : {...state.types, t},
  );

  void toggleStatus(MachineStatus s) => state = state.copyWith(
    statuses: state.statuses.contains(s)
        ? ({...state.statuses}..remove(s))
        : {...state.statuses, s},
  );

  void toggleLine(String id) => state = state.copyWith(
    lineIds: state.lineIds.contains(id)
        ? ({...state.lineIds}..remove(id))
        : {...state.lineIds, id},
  );

  /// Used by dashboard KPI taps: show only this status.
  void showOnlyStatus(MachineStatus? s) => state = state.copyWith(
    statuses: s == null ? {} : {s},
    types: {},
    lineIds: {},
    search: '',
  );

  void clear() => state = MachineQuery(scope: state.scope, sort: state.sort);
}

/// Card view (false) or compact list (true).
final machinesCompactProvider = NotifierProvider<CompactToggle, bool>(
  CompactToggle.new,
);

class CompactToggle extends Notifier<bool> {
  @override
  bool build() =>
      ref.read(keyValueStoreProvider).get('machines.compact') == '1';

  void toggle() {
    state = !state;
    ref.read(keyValueStoreProvider).put('machines.compact', state ? '1' : '0');
  }
}

// ---------------------------------------------------------------- list

class PagedList<T> {
  const PagedList({
    required this.items,
    required this.total,
    required this.page,
    this.loadingMore = false,
    this.loadMoreError,
    this.fromCache = false,
    this.updatedAt,
  });

  final List<T> items;
  final int total;
  final int page;
  final bool loadingMore;
  final Object? loadMoreError;
  final bool fromCache;
  final DateTime? updatedAt;

  bool get hasMore => !fromCache && items.length < total;

  PagedList<T> copyWith({
    List<T>? items,
    int? total,
    int? page,
    bool? loadingMore,
    Object? loadMoreError,
    bool clearError = false,
  }) => PagedList(
    items: items ?? this.items,
    total: total ?? this.total,
    page: page ?? this.page,
    loadingMore: loadingMore ?? this.loadingMore,
    loadMoreError: clearError ? null : (loadMoreError ?? this.loadMoreError),
    fromCache: fromCache,
    updatedAt: updatedAt,
  );
}

final machinesListProvider =
    AsyncNotifierProvider<MachinesListController, PagedList<Machine>>(
      MachinesListController.new,
    );

class MachinesListController extends AsyncNotifier<PagedList<Machine>> {
  @override
  Future<PagedList<Machine>> build() async {
    final q = ref.watch(machineQueryProvider);
    ref.watch(dataRefreshProvider);
    final sub = ref.watch(realtimeEventsProvider).listen(_onEvent);
    ref.onDispose(sub.cancel);

    final repo = ref.read(machinesRepositoryProvider);
    final uid = ref.read(currentUserProvider)?.id ?? 'anon';
    final cacheable = !q.hasFilters;
    if (!cacheable) {
      final p = await repo.list(q);
      return PagedList(items: p.items, total: p.total, page: 1);
    }
    final res = await cachedFetch<Paged<Machine>>(
      ref,
      key: '$uid.machines.${q.scope.cacheKey}.${q.sort.name}',
      fetch: () => repo.list(q),
      encode: (p) => {
        'items': [for (final m in p.items) m.toJson()],
        'total': p.total,
        'page': p.page,
        'pageSize': p.pageSize,
      },
      decode: (j) => Paged.parse(j, Machine.fromJson),
    );
    return PagedList(
      items: res.data.items,
      total: res.data.total,
      page: 1,
      fromCache: res.fromCache,
      updatedAt: res.updatedAt,
    );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  Future<void> loadMore() async {
    final cur = state.value;
    if (cur == null || !cur.hasMore || cur.loadingMore) return;
    state = AsyncData(cur.copyWith(loadingMore: true, clearError: true));
    try {
      final p = await ref
          .read(machinesRepositoryProvider)
          .list(
            ref.read(machineQueryProvider),
            page: cur.page + 1,
            pageSize: MachinesRepository.pageSize,
          );
      final now = state.value ?? cur;
      state = AsyncData(
        now.copyWith(
          items: [...now.items, ...p.items],
          total: p.total,
          page: cur.page + 1,
          loadingMore: false,
        ),
      );
    } catch (e) {
      state = AsyncData(
        (state.value ?? cur).copyWith(loadingMore: false, loadMoreError: e),
      );
    }
  }

  Future<Machine> create(MachineDraft d) async {
    final m = await ref.read(machinesRepositoryProvider).create(d);
    ref.invalidateSelf();
    ref.invalidate(dashboardProvider);
    return m;
  }

  void replace(Machine m) {
    final cur = state.value;
    if (cur == null) return;
    state = AsyncData(
      cur.copyWith(items: [for (final x in cur.items) x.id == m.id ? m : x]),
    );
  }

  void _onEvent(RealtimeEvent e) {
    if (e is! MachineUpdated) return;
    final cur = state.value;
    if (cur == null || cur.fromCache) return;
    final i = cur.items.indexWhere((m) => m.id == e.machineId);
    if (i < 0) return;
    final m = cur.items[i];
    final items = [...cur.items]
      ..[i] = m.copyWith(
        score: e.score,
        status: e.status,
        sparkline: [
          ...m.sparkline.skip(m.sparkline.length >= 24 ? 1 : 0),
          e.score,
        ],
      );
    state = AsyncData(cur.copyWith(items: items));
  }
}

// ---------------------------------------------------------------- detail

final machineDetailProvider = AsyncNotifierProvider.autoDispose
    .family<MachineDetailController, Machine, String>(
      MachineDetailController.new,
    );

class MachineDetailController extends AsyncNotifier<Machine> {
  MachineDetailController(this.id);
  final String id;

  @override
  Future<Machine> build() async {
    ref.watch(dataRefreshProvider);
    final sub = ref.watch(realtimeEventsProvider).listen((e) {
      final cur = state.value;
      if (e is MachineUpdated && e.machineId == id && cur != null) {
        state = AsyncData(cur.copyWith(score: e.score, status: e.status));
      }
    });
    ref.onDispose(sub.cancel);
    final uid = ref.read(currentUserProvider)?.id ?? 'anon';
    final res = await cachedFetch<Machine>(
      ref,
      key: '$uid.machine.$id',
      fetch: () => ref.read(machinesRepositoryProvider).get(id),
      encode: (m) => m.toJson(),
      decode: (j) => Machine.fromJson(Map<String, dynamic>.from(j as Map)),
    );
    return res.data;
  }

  Future<Machine> save(MachineDraft d) async {
    final m = await ref.read(machinesRepositoryProvider).update(id, d);
    state = AsyncData(m);
    ref.read(machinesListProvider.notifier).replace(m);
    return m;
  }

  Future<void> archive() async {
    await ref.read(machinesRepositoryProvider).archive(id);
    ref.invalidate(machinesListProvider);
    ref.invalidate(dashboardProvider);
  }
}

final machineScoresProvider = FutureProvider.autoDispose
    .family<ScoreSeries, (String, TimeRange)>((ref, args) async {
      ref.watch(dataRefreshProvider);
      return ref.read(machinesRepositoryProvider).scores(args.$1, args.$2);
    });

final machineEventsProvider = FutureProvider.autoDispose
    .family<List<Alert>, String>((ref, id) async {
      ref.watch(dataRefreshProvider);
      final sub = ref.watch(realtimeEventsProvider).listen((e) {
        if ((e is AlertRaised && e.alert.machineId == id) ||
            (e is AlertChanged && e.alert.machineId == id)) {
          ref.invalidateSelf();
        }
      });
      ref.onDispose(sub.cancel);
      final p = await ref
          .read(alertsRepositoryProvider)
          .list(AlertQuery(machineId: id), pageSize: 50);
      return p.items;
    });
