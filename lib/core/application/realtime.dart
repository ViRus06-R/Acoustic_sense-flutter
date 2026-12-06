import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/application/auth_controller.dart';
import '../providers.dart';
import '../realtime/realtime_channel.dart';
import '../realtime/realtime_event.dart';
import 'sync.dart';

/// Live events for the user's sites.
final realtimeEventsProvider = Provider<Stream<RealtimeEvent>>(
  (ref) => ref.watch(realtimeChannelProvider).events,
);

/// Connection status; connects while signed in, pauses in the background,
/// and triggers a re-fetch of missed data after reconnecting.
final realtimeStatusProvider =
    NotifierProvider<RealtimeController, RealtimeStatus>(
      RealtimeController.new,
    );

class RealtimeController extends Notifier<RealtimeStatus> {
  bool _backgrounded = false;

  @override
  RealtimeStatus build() {
    final ch = ref.watch(realtimeChannelProvider);
    final s1 = ch.statusChanges.listen((s) => state = s);
    final s2 = ch.events
        .where((e) => e is Resynced)
        .listen((_) => ref.read(dataRefreshProvider.notifier).bump());
    ref.onDispose(() {
      s1.cancel();
      s2.cancel();
    });
    ref.listen<bool>(authControllerProvider.select((s) => s.isAuthenticated), (
      prev,
      signedIn,
    ) {
      if (signedIn && !_backgrounded) {
        unawaited(ch.connect());
      } else if (!signedIn) {
        ch.pause();
      }
    }, fireImmediately: true);
    return ch.status;
  }

  void onBackground() {
    _backgrounded = true;
    ref.read(realtimeChannelProvider).pause();
  }

  void onForeground() {
    _backgrounded = false;
    if (ref.read(authControllerProvider).isAuthenticated) {
      ref.read(realtimeChannelProvider).resume();
    }
  }
}
