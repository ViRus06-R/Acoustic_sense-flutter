import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/application/cached_fetch.dart';
import '../../../core/application/realtime.dart';
import '../../../core/application/site_scope.dart';
import '../../../core/application/sync.dart';
import '../../../core/models/models.dart';
import '../../../core/providers.dart';
import '../../../core/realtime/realtime_event.dart';
import '../../auth/application/auth_controller.dart';

final dashboardProvider =
    AsyncNotifierProvider<DashboardController, Cached<DashboardData>>(
      DashboardController.new,
    );

class DashboardController extends AsyncNotifier<Cached<DashboardData>> {
  bool _refetching = false;

  @override
  Future<Cached<DashboardData>> build() async {
    final scope = ref.watch(siteScopeProvider);
    ref.watch(dataRefreshProvider);
    final sub = ref.watch(realtimeEventsProvider).listen(_onEvent);
    ref.onDispose(sub.cancel);
    return _load(scope);
  }

  Future<Cached<DashboardData>> _load(SiteScope scope) {
    final uid = ref.read(currentUserProvider)?.id ?? 'anon';
    return cachedFetch<DashboardData>(
      ref,
      key: '$uid.dashboard.${scope.cacheKey}',
      fetch: () => ref.read(dashboardRepositoryProvider).dashboard(scope),
      encode: (d) => d.toJson(),
      decode: (j) =>
          DashboardData.fromJson(Map<String, dynamic>.from(j as Map)),
    );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  void _onEvent(RealtimeEvent e) {
    final cur = state.value;
    if (cur == null || cur.fromCache) return;
    switch (e) {
      case MachineUpdated():
        final list = cur.data.attention;
        final i = list.indexWhere((m) => m.id == e.machineId);
        final inList = i >= 0;
        final statusChanged = inList
            ? list[i].status != e.status
            : e.status != MachineStatus.normal;
        if (statusChanged) {
          unawaited(_refetch());
          return;
        }
        if (!inList) {
          state = AsyncData(Cached(cur.data.copyWith(updatedAt: e.at), e.at));
          return;
        }
        final m = list[i];
        final updated = [...list]
          ..[i] = m.copyWith(
            score: e.score,
            sparkline: [
              ...m.sparkline.skip(m.sparkline.length >= 24 ? 1 : 0),
              e.score,
            ],
          );
        state = AsyncData(
          Cached(cur.data.copyWith(attention: updated, updatedAt: e.at), e.at),
        );
      case AlertRaised() || AlertChanged():
        unawaited(_refetch());
      default:
        break;
    }
  }

  /// Quiet re-fetch that keeps the current data on screen.
  Future<void> _refetch() async {
    if (_refetching) return;
    _refetching = true;
    try {
      final next = await _load(ref.read(siteScopeProvider));
      state = AsyncData(next);
    } catch (_) {
      // Keep showing the last good data.
    } finally {
      _refetching = false;
    }
  }
}
