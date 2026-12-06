import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/application/auth_controller.dart';
import '../offline/action_queue.dart';
import '../providers.dart';
import '../theme/app_theme.dart';
import '../widgets/app_messenger.dart';
import 'connectivity.dart';

/// Time of the most recent successful fetch (for the offline banner).
final lastSyncProvider = NotifierProvider<LastSync, DateTime?>(LastSync.new);

class LastSync extends Notifier<DateTime?> {
  @override
  DateTime? build() => ref.read(cacheStoreProvider).lastUpdated;
  void mark(DateTime t) => state = t;
}

/// Bumped to make list providers re-fetch (after reconnect / resync).
final dataRefreshProvider = NotifierProvider<DataRefresh, int>(DataRefresh.new);

class DataRefresh extends Notifier<int> {
  @override
  int build() => 0;
  void bump() => state++;
}

final actionQueueProvider = Provider<ActionQueue>(
  (ref) => ActionQueue(ref.watch(keyValueStoreProvider)),
);

/// Number of queued offline actions ("Pending sync" indicator).
final pendingSyncProvider = NotifierProvider<PendingSync, int>(PendingSync.new);

class PendingSync extends Notifier<int> {
  @override
  int build() {
    // Replay when connectivity returns.
    ref.listen<bool>(isOnlineProvider, (prev, online) {
      if (prev == false && online) {
        unawaited(replay());
        ref.read(dataRefreshProvider.notifier).bump();
        unawaited(ref.read(authControllerProvider.notifier).revalidate());
      }
    });
    return ref.read(actionQueueProvider).length;
  }

  Future<void> enqueue(PendingActionType type, {String? targetId}) async {
    await ref.read(actionQueueProvider).enqueue(type, targetId: targetId);
    state = ref.read(actionQueueProvider).length;
  }

  Future<void> replay() async {
    final queue = ref.read(actionQueueProvider);
    if (queue.length == 0) return;
    final report = await queue.replay(_execute);
    state = queue.length;
    for (final r in report.rejected) {
      showAppMessage(r.message, tone: Tone.warning);
    }
    if (report.succeeded.isNotEmpty && report.rejected.isEmpty) {
      showAppMessage(
        'Synced ${report.succeeded.length} offline change${report.succeeded.length == 1 ? '' : 's'}.',
        tone: Tone.success,
      );
    }
    if (report.succeeded.isNotEmpty || report.rejected.isNotEmpty) {
      ref.read(dataRefreshProvider.notifier).bump();
    }
  }

  Future<void> _execute(PendingAction a) async {
    switch (a.type) {
      case PendingActionType.acknowledgeAlert:
        await ref.read(alertsRepositoryProvider).acknowledge(a.targetId!);
      case PendingActionType.markNotificationRead:
        await ref.read(notificationsRepositoryProvider).markRead(a.targetId!);
      case PendingActionType.markAllNotificationsRead:
        await ref.read(notificationsRepositoryProvider).markAllRead();
    }
  }
}
