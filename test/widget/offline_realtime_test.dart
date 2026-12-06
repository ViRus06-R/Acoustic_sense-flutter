import 'dart:async';

import 'package:acoustic_sense/core/application/connectivity.dart';
import 'package:acoustic_sense/core/application/sync.dart';
import 'package:acoustic_sense/core/router/app_router.dart';
import 'package:acoustic_sense/features/alerts/application/alerts_controller.dart';
import 'package:acoustic_sense/features/notifications/application/notifications_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_app.dart';

void main() {
  testWidgets(
    'offline: cached data, banner, queued acknowledge, replay on reconnect',
    (tester) async {
      final h = TestHarness();
      await startSignedIn(tester, h, kEngineer);
      final c = containerOf(tester);
      unawaited(c.read(routerProvider).push('/alert/A-2309'));
      await pumpUntil(tester, find.byKey(const Key('alert.acknowledge')));

      // Go offline.
      c.read(simulateOfflineProvider.notifier).set(true);
      await pumpFor(tester);
      expect(
        find.textContaining('Offline. Showing last saved data'),
        findsNothing,
        reason: 'banner lives in the shell, not on detail pages',
      );

      await tester.tap(find.byKey(const Key('alert.acknowledge')));
      await pumpUntil(
        tester,
        find.textContaining('Offline: acknowledgement saved'),
      );
      expect(c.read(pendingSyncProvider), 1);
      expect(find.text('Pending sync'), findsOneWidget);

      // Back in the shell the banner and pending indicator are visible.
      await tester.pageBack();
      await pumpUntil(
        tester,
        find.textContaining('Offline. Showing last saved data (updated'),
      );
      expect(find.text('Pending sync · 1'), findsOneWidget);

      // Reconnect: the queue replays.
      c.read(simulateOfflineProvider.notifier).set(false);
      await pumpUntil(tester, find.textContaining('Synced 1 offline change'));
      expect(c.read(pendingSyncProvider), 0);
      final admin = h.backend.login(kAdmin, kPassword).user;
      expect(h.backend.alert(admin, 'A-2309').status.name, 'acknowledged');
    },
  );

  testWidgets(
    'a replayed action rejected by the server shows a clear message',
    (tester) async {
      final h = TestHarness();
      await startSignedIn(tester, h, kEngineer);
      final c = containerOf(tester);
      final alert = (await c.read(alertsListProvider.future)).items
          .firstWhere((a) => a.id == 'A-2309');
      c.read(simulateOfflineProvider.notifier).set(true);
      final r = await c.read(alertActionsProvider).acknowledge(alert);
      expect(r.queued, isTrue);

      // Meanwhile someone else resolves it.
      h.backend.resolveAsSomeoneElse('A-2309');

      c.read(simulateOfflineProvider.notifier).set(false);
      await pumpUntil(
        tester,
        find.textContaining('someone else already updated it'),
      );
      expect(c.read(pendingSyncProvider), 0);
    },
  );

  testWidgets(
    'real-time: live ticks raise a new alert, update badges, notify',
    (tester) async {
      final h = TestHarness();
      await startSignedIn(tester, h, kEngineer);
      final c = containerOf(tester);
      await pumpUntil(
        tester,
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('3'),
        ),
      );
      final unreadBefore = c.read(unreadCountProvider);

      for (var i = 0; i < 20; i++) {
        h.backend.tick();
        await tester.pump(const Duration(milliseconds: 20));
      }
      await pumpFor(tester, const Duration(seconds: 1));

      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('4'),
        ),
        findsOneWidget,
        reason: 'open alerts badge went 3 -> 4',
      );
      expect(c.read(unreadCountProvider), unreadBefore + 1);
      expect(
        h.push.shown,
        hasLength(1),
        reason: 'local notification while app is open',
      );
      expect(h.push.shown.single, 'A-2312');

      // Tapping the notification deep-links to Alert detail.
      h.push.simulateTap('A-2312');
      await pumpUntil(tester, find.text('Alert #A-2312'));
    },
  );
}
