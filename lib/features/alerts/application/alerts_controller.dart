import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/application/cached_fetch.dart';
import '../../../core/application/connectivity.dart';
import '../../../core/application/realtime.dart';
import '../../../core/application/site_scope.dart';
import '../../../core/application/sync.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/offline/action_queue.dart';
import '../../../core/providers.dart';
import '../../../core/realtime/realtime_event.dart';
import '../../auth/application/auth_controller.dart';
import '../../dashboard/application/dashboard_controller.dart';
import '../../machines/application/machines_controller.dart';
import '../data/alerts_repository.dart';

// ---------------------------------------------------------------- query

final alertQueryProvider = NotifierProvider<AlertQueryController, AlertQuery>(
  AlertQueryController.new,
);

class AlertQueryController extends Notifier<AlertQuery> {
  @override
  AlertQuery build() {
    ref.listen<SiteScope>(
      siteScopeProvider,
      (_, s) => state = state.copyWith(scope: s),
    );
    return AlertQuery(scope: ref.read(siteScopeProvider));
  }

  void apply(AlertQuery q) => state = q.copyWith(scope: state.scope);
  void clear() => state = AlertQuery(scope: state.scope);
}

// ---------------------------------------------------------------- list

final alertsListProvider =
    AsyncNotifierProvider<AlertsListController, PagedList<Alert>>(
      AlertsListController.new,
    );

class AlertsListController extends AsyncNotifier<PagedList<Alert>> {
  @override
  Future<PagedList<Alert>> build() async {
    final q = ref.watch(alertQueryProvider);
    ref.watch(dataRefreshProvider);
    final sub = ref.watch(realtimeEventsProvider).listen(_onEvent);
    ref.onDispose(sub.cancel);

    final repo = ref.read(alertsRepositoryProvider);
    if (q.filterCount > 0) {
      final p = await repo.list(q);
      return PagedList(items: p.items, total: p.total, page: 1);
    }
    final uid = ref.read(currentUserProvider)?.id ?? 'anon';
    final res = await cachedFetch<Paged<Alert>>(
      ref,
      key: '$uid.alerts.${q.scope.cacheKey}',
      fetch: () => repo.list(q),
      encode: (p) => {
        'items': [for (final a in p.items) a.toJson()],
        'total': p.total,
        'page': p.page,
        'pageSize': p.pageSize,
      },
      decode: (j) => Paged.parse(j, Alert.fromJson),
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
          .read(alertsRepositoryProvider)
          .list(
            ref.read(alertQueryProvider),
            page: cur.page + 1,
            pageSize: AlertsRepository.pageSize,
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

  void replace(Alert a) {
    final cur = state.value;
    if (cur == null) return;
    state = AsyncData(
      cur.copyWith(items: [for (final x in cur.items) x.id == a.id ? a : x]),
    );
  }

  bool _matches(Alert a) {
    final q = ref.read(alertQueryProvider);
    return (q.statuses.isEmpty || q.statuses.contains(a.status)) &&
        (q.severities.isEmpty || q.severities.contains(a.severity)) &&
        (q.machineId == null || q.machineId == a.machineId) &&
        (q.scope.siteId == null || q.scope.siteId == a.siteId);
  }

  void _onEvent(RealtimeEvent e) {
    final cur = state.value;
    if (cur == null || cur.fromCache) return;
    switch (e) {
      case AlertRaised(:final alert):
        if (!_matches(alert) || cur.items.any((x) => x.id == alert.id)) return;
        state = AsyncData(
          cur.copyWith(items: [alert, ...cur.items], total: cur.total + 1),
        );
      case AlertChanged(:final alert):
        replace(alert);
      default:
        break;
    }
  }
}

// ---------------------------------------------------------------- counts

final alertCountsProvider =
    AsyncNotifierProvider<AlertCountsController, AlertCounts>(
      AlertCountsController.new,
    );

class AlertCountsController extends AsyncNotifier<AlertCounts> {
  @override
  Future<AlertCounts> build() async {
    final scope = ref.watch(siteScopeProvider);
    ref.watch(dataRefreshProvider);
    final user = ref.watch(currentUserProvider);
    if (user == null) return const AlertCounts();
    final sub = ref.watch(realtimeEventsProvider).listen((e) {
      if (e is AlertRaised || e is AlertChanged) unawaited(_reload());
    });
    ref.onDispose(sub.cancel);
    final res = await cachedFetch<AlertCounts>(
      ref,
      key: '${user.id}.alertCounts.${scope.cacheKey}',
      fetch: () => ref.read(alertsRepositoryProvider).counts(scope),
      encode: (c) => c.toJson(),
      decode: (j) => AlertCounts.fromJson(Map<String, dynamic>.from(j as Map)),
    );
    return res.data;
  }

  Future<void> _reload() async {
    try {
      final c = await ref
          .read(alertsRepositoryProvider)
          .counts(ref.read(siteScopeProvider));
      state = AsyncData(c);
    } catch (_) {}
  }
}

/// Red badge on the Alerts tab.
final openAlertsBadgeProvider = Provider<int>(
  (ref) => ref.watch(alertCountsProvider).value?.open ?? 0,
);

// ---------------------------------------------------------------- detail

final alertDetailProvider = AsyncNotifierProvider.autoDispose
    .family<AlertDetailController, Alert, String>(AlertDetailController.new);

class AlertDetailController extends AsyncNotifier<Alert> {
  AlertDetailController(this.id);
  final String id;

  @override
  Future<Alert> build() async {
    ref.watch(dataRefreshProvider);
    final sub = ref.watch(realtimeEventsProvider).listen((e) {
      if (e is AlertChanged && e.alert.id == id) state = AsyncData(e.alert);
    });
    ref.onDispose(sub.cancel);
    final uid = ref.read(currentUserProvider)?.id ?? 'anon';
    final res = await cachedFetch<Alert>(
      ref,
      key: '$uid.alert.$id',
      fetch: () => ref.read(alertsRepositoryProvider).get(id),
      encode: (a) => a.toJson(),
      decode: (j) => Alert.fromJson(Map<String, dynamic>.from(j as Map)),
    );
    return res.data;
  }

  /// Returns true when applied now, false when queued for later sync.
  Future<bool> acknowledge() async {
    final cur = state.value;
    if (cur == null) return false;
    final r = await ref.read(alertActionsProvider).acknowledge(cur);
    state = AsyncData(r.alert);
    return !r.queued;
  }

  Future<void> assign(String userId) async {
    final a = await ref.read(alertsRepositoryProvider).assign(id, userId);
    _applied(a);
  }

  Future<void> resolve(MaintenanceRecord record) async {
    final a = await ref.read(alertsRepositoryProvider).resolve(id, record);
    _applied(a);
  }

  void _applied(Alert a) {
    state = AsyncData(a);
    ref.read(alertsListProvider.notifier).replace(a);
    ref.invalidate(alertCountsProvider);
    ref.invalidate(dashboardProvider);
  }
}

final alertAssigneesProvider = FutureProvider.autoDispose
    .family<List<AppUser>, String>(
      (ref, id) => ref.read(alertsRepositoryProvider).assignees(id),
    );

final alertScoresProvider = FutureProvider.autoDispose
    .family<ScoreSeries, String>(
      (ref, machineId) =>
          ref.read(machinesRepositoryProvider).scores(machineId, TimeRange.h24),
    );

// ---------------------------------------------------------------- actions

class AckResult {
  const AckResult(this.alert, {this.queued = false});
  final Alert alert;
  final bool queued;
}

/// Acknowledge is the one alert action that may be queued offline.
final alertActionsProvider = Provider<AlertActions>((ref) => AlertActions(ref));

class AlertActions {
  AlertActions(this.ref);
  final Ref ref;

  Future<AckResult> acknowledge(Alert alert) async {
    Future<AckResult> queue() async {
      await ref
          .read(pendingSyncProvider.notifier)
          .enqueue(PendingActionType.acknowledgeAlert, targetId: alert.id);
      final optimistic = alert.copyWith(status: AlertStatus.acknowledged);
      ref.read(alertsListProvider.notifier).replace(optimistic);
      return AckResult(optimistic, queued: true);
    }

    if (!ref.read(isOnlineProvider)) return queue();
    try {
      final a = await ref.read(alertsRepositoryProvider).acknowledge(alert.id);
      ref.read(alertsListProvider.notifier).replace(a);
      ref.invalidate(alertCountsProvider);
      ref.invalidate(dashboardProvider);
      return AckResult(a);
    } on ApiException catch (e) {
      if (e.isNetwork) return queue();
      rethrow;
    }
  }
}

/// True when an offline acknowledge for [alertId] is waiting to sync.
final alertPendingSyncProvider = Provider.family<bool, String>((ref, alertId) {
  ref.watch(pendingSyncProvider);
  return ref
      .read(actionQueueProvider)
      .pending
      .any(
        (a) =>
            a.type == PendingActionType.acknowledgeAlert &&
            a.targetId == alertId,
      );
});
