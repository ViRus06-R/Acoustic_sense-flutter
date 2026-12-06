import 'package:acoustic_sense/core/models/models.dart';
import 'package:acoustic_sense/core/widgets/status_pill.dart';
import 'package:acoustic_sense/features/machines/presentation/widgets/machine_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test/helpers/test_app.dart';

/// sign in -> dashboard -> open Pump P-101 -> open an alert -> acknowledge
/// -> resolve with a maintenance record -> sign out (MOCK mode).
Future<void> mainFlow(WidgetTester tester) async {
  final h = TestHarness();

  // 1. Sign in as a Maintenance Engineer.
  await startSignedIn(tester, h, kEngineer);
  expect(find.text('Fleet overview'), findsOneWidget);

  // 2. Dashboard -> Pump P-101 (in "Needs attention").
  final p101 = find.widgetWithText(MachineCard, 'Pump P-101');
  await pumpUntil(tester, p101);
  await tester.tap(p101);
  await pumpUntil(tester, find.text('Detection events'));
  expect(find.textContaining('Line A · Node AS-N-007'), findsOneWidget);

  // 3. Open the open anomaly event (Alert #A-2311).
  final event = find.textContaining('0.071 vs thr 0.045');
  await tester.scrollUntilVisible(
    event,
    300,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.tap(event.first);
  await pumpUntil(tester, find.text('Alert #A-2311'));
  expect(
    find.textContaining('Score 0.071 vs threshold 0.045 (+58%)'),
    findsOneWidget,
  );
  expect(
    find.textContaining('Sustained for 9 consecutive windows'),
    findsOneWidget,
  );

  // 4. Acknowledge.
  await tester.tap(find.byKey(const Key('alert.acknowledge')));
  await pumpUntil(tester, find.text('Alert acknowledged.'));
  expect(find.widgetWithText(StatusPill, 'Acknowledged'), findsWidgets);

  // 5. Resolve with a maintenance record.
  final action = find.byKey(const Key('resolve.action'));
  await tester.scrollUntilVisible(
    action,
    300,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.tap(action);
  await pumpFor(tester);
  await tester.tap(find.text('Bearing replaced').last);
  await pumpFor(tester);
  await tester.enterText(find.byKey(const Key('resolve.downtime')), '45');
  await tester.enterText(
    find.byKey(const Key('resolve.parts')),
    'SKF 6205 bearing',
  );
  await tester.enterText(
    find.byKey(const Key('resolve.notes')),
    'DE bearing replaced; vibration normal.',
  );
  final submit = find.byKey(const Key('resolve.submit'));
  await tester.scrollUntilVisible(
    submit,
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.tap(submit);
  await pumpUntil(tester, find.text('Maintenance record'));
  expect(find.widgetWithText(StatusPill, 'Resolved'), findsWidgets);
  // The backend recorded the maintenance record.
  final admin = h.backend.login(kAdmin, kPassword).user;
  final resolved = h.backend.alert(admin, 'A-2311');
  expect(resolved.status, AlertStatus.resolved);
  expect(resolved.maintenanceRecord?.downtimeMinutes, 45);
  expect(
    resolved.timeline.map((t) => t.type),
    containsAll([AlertActivityType.acknowledged, AlertActivityType.resolved]),
  );

  // 6. Back to the app and sign out from More.
  await tester.pageBack();
  await pumpFor(tester);
  await tester.pageBack();
  await pumpFor(tester);
  await tester.tap(find.text('More'));
  await pumpUntil(tester, find.text('Sign out'));
  await tester.tap(find.text('Sign out'));
  await pumpUntil(tester, find.byKey(const Key('signin.email')));
  expect(find.text('Hear machine faults before they happen.'), findsOneWidget);
}
