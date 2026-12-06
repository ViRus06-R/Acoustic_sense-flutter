import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/application/cached_fetch.dart';
import '../../../core/application/connectivity.dart';
import '../../../core/application/realtime.dart';
import '../../../core/application/sync.dart';
import '../../../core/models/models.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/offline/action_queue.dart';
import '../../../core/providers.dart';
import '../../../core/realtime/realtime_event.dart';
import '../../auth/application/auth_controller.dart';
import '../../machines/application/machines_controller.dart';

final notificationsProvider =
    AsyncNotifierProvider<NotificationsController, PagedList<AppNotification>>(
      NotificationsController.new,
    );

class NotificationsController
    extends AsyncNotifier<PagedList<AppNotification>> {
  @override
  Future<PagedList<AppNotification>> build() async {
    ref.watch(dataRefreshProvider);
    final user = ref.watch(currentUserProvider);
    final sub = ref.watch(realtimeEventsProvider).listen((e) {
      final cur = state.value;
      if (e is NotificationCreated && cur != null && !cur.fromCache) {
        if (cur.items.any((n) => n.id == e.notification.id)) return;
        state = AsyncData(
          cur.copyWith(
            items: [e.notification, ...cur.items],
            total: cur.total + 1,
          ),
        );
      }
    });
    ref.onDispose(sub.cancel);
    final res = await cachedFetch<Paged<AppNotification>>(
      ref,
      key: '${user?.id ?? 'anon'}.notifications',
      fetch: () => ref.read(notificationsRepositoryProvider).list(),
      encode: (p) => {
        'items': [for (final n in p.items) n.toJson()],
        'total': p.total,
        'page': p.page,
        'pageSize': p.pageSize,
      },
      decode: (j) => Paged.parse(j, AppNotification.fromJson),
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
    state = AsyncData(cur.copyWith(loadingMore: true));
    try {
      final p = await ref
          .read(notificationsRepositoryProvider)
          .list(page: cur.page + 1);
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

  void _markLocal(bool Function(AppNotification n) which) {
    final cur = state.value;
    if (cur == null) return;
    state = AsyncData(
      cur.copyWith(
        items: [
          for (final n in cur.items) which(n) ? n.copyWith(read: true) : n,
        ],
      ),
    );
  }

  Future<void> markRead(AppNotification n) async {
    if (n.read) return;
    _markLocal((x) => x.id == n.id);
    ref.read(unreadCountProvider.notifier).adjust(-1);
    await _send(
      () => ref.read(notificationsRepositoryProvider).markRead(n.id),
      PendingActionType.markNotificationRead,
      n.id,
    );
  }

  Future<void> markAllRead() async {
    _markLocal((_) => true);
    ref.read(unreadCountProvider.notifier).set(0);
    await _send(
      () => ref.read(notificationsRepositoryProvider).markAllRead(),
      PendingActionType.markAllNotificationsRead,
      null,
    );
  }

  Future<void> _send(
    Future<void> Function() call,
    PendingActionType type,
    String? targetId,
  ) async {
    Future<void> queue() => ref
        .read(pendingSyncProvider.notifier)
        .enqueue(type, targetId: targetId);
    if (!ref.read(isOnlineProvider)) return queue();
    try {
      await call();
    } on ApiException catch (e) {
      if (e.isNetwork) return queue();
      rethrow;
    }
  }
}

/// Bell badge: unread notifications, updated live.
final unreadCountProvider = NotifierProvider<UnreadCount, int>(UnreadCount.new);

class UnreadCount extends Notifier<int> {
  @override
  int build() {
    final user = ref.watch(currentUserProvider);
    ref.watch(dataRefreshProvider);
    if (user == null) return 0;
    final sub = ref.watch(realtimeEventsProvider).listen((e) {
      if (e is NotificationCount) state = e.unread;
    });
    ref.onDispose(sub.cancel);
    unawaited(_load());
    return stateOrNull ?? 0;
  }

  Future<void> _load() async {
    try {
      state = await ref.read(notificationsRepositoryProvider).unreadCount();
    } catch (_) {
      // Keep the last value offline.
    }
  }

  void adjust(int delta) => state = (state + delta).clamp(0, 1 << 30);
  void set(int v) => state = v;
}
