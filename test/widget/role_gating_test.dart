import 'dart:async';

import 'package:acoustic_sense/core/router/app_router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_app.dart';

Future<void> openAlert(WidgetTester tester, String id) async {
  unawaited(containerOf(tester).read(routerProvider).push('/alert/$id'));
  await pumpUntil(tester, find.byKey(const Key('alert.acknowledge')));
}

bool enabled(WidgetTester tester, String key) {
  final w = tester.widget<ButtonStyleButton>(find.byKey(Key(key)));
  return w.onPressed != null;
}

void main() {
  testWidgets(
    'Viewer: alert actions disabled, no resolve form, no admin menus',
    (tester) async {
      final h = TestHarness();
      await startSignedIn(tester, h, kViewer);
      await openAlert(tester, 'A-2311');
      expect(enabled(tester, 'alert.acknowledge'), isFalse);
      expect(enabled(tester, 'alert.assign'), isFalse);
      expect(find.text('Resolve with maintenance record'), findsNothing);
      expect(
        find.text('Your role has read-only access to alerts.'),
        findsOneWidget,
      );

      // Admin-only routes show the no-access screen.
      containerOf(tester).read(routerProvider).go('/users');
      await pumpUntil(tester, find.text('You do not have access'));
    },
  );

  testWidgets(
    'Engineer: can acknowledge, assign and resolve; cannot add machines',
    (tester) async {
      final h = TestHarness();
      await startSignedIn(tester, h, kEngineer);
      await openAlert(tester, 'A-2311');
      expect(enabled(tester, 'alert.acknowledge'), isTrue);
      expect(enabled(tester, 'alert.assign'), isTrue);
      expect(find.text('Resolve with maintenance record'), findsOneWidget);

      containerOf(tester).read(routerProvider).go('/machines');
      await pumpUntil(tester, find.text('Pump P-101'));
      expect(find.byTooltip('Add machine'), findsNothing);
    },
  );

  testWidgets('Admin: machines FAB, Users and Settings available', (
    tester,
  ) async {
    final h = TestHarness();
    await startSignedIn(tester, h, kAdmin);
    containerOf(tester).read(routerProvider).go('/machines');
    await pumpUntil(tester, find.text('Pump P-101'));
    expect(find.byTooltip('Add machine'), findsOneWidget);

    containerOf(tester).read(routerProvider).go('/more');
    await pumpUntil(tester, find.text('Users'));
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('Swipe-to-acknowledge only for operators', (tester) async {
    final h = TestHarness();
    await startSignedIn(tester, h, kViewer);
    containerOf(tester).read(routerProvider).go('/alerts');
    await pumpUntil(tester, find.textContaining('open ·'));
    expect(find.byType(Dismissible), findsNothing);
  });
}
