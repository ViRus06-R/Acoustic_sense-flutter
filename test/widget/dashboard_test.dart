import 'package:acoustic_sense/core/widgets/kpi_tile.dart';
import 'package:acoustic_sense/features/machines/presentation/widgets/machine_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_app.dart';

Finder kpi(String label, int value) => find.byWidgetPredicate(
  (w) => w is KpiTile && w.label == label && w.value == value,
);

void main() {
  testWidgets(
    'Dashboard in MOCK mode shows fleet KPIs, attention, alerts and chart',
    (tester) async {
      final h = TestHarness();
      await startSignedIn(tester, h, kAdmin);
      await pumpUntil(tester, kpi('Monitored', 24));

      expect(kpi('Monitored', 24), findsOneWidget);
      expect(kpi('Healthy', 19), findsOneWidget);
      expect(kpi('Warning', 3), findsOneWidget);
      expect(kpi('Anomaly', 1), findsOneWidget);
      expect(kpi('Offline', 1), findsOneWidget);
      expect(
        find.textContaining('Live machine health · updated'),
        findsOneWidget,
      );

      expect(find.text('Needs attention'), findsOneWidget);
      expect(find.widgetWithText(MachineCard, 'Pump P-101'), findsOneWidget);
      expect(find.text('0.071'), findsWidgets);
      expect(find.text('thr 0.045'), findsWidgets);
      expect(
        find.textContaining('Last seen 2 h ago · Node AS-N-019'),
        findsOneWidget,
      );

      await tester.scrollUntilVisible(
        find.text('Recent alerts'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.scrollUntilVisible(
        find.text('Score 0.071 > thr 0.045'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Score 0.071 > thr 0.045'), findsWidgets);
      await tester.scrollUntilVisible(
        find.text('Fleet anomaly score · last 24 h'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.textContaining('Mean score across 23 reporting machines'),
        findsOneWidget,
      );

      // Alerts tab badge shows the 3 open alerts.
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('3'),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets('tapping a KPI opens Machines filtered by that status', (
    tester,
  ) async {
    final h = TestHarness();
    await startSignedIn(tester, h, kAdmin);
    await pumpUntil(tester, kpi('Warning', 3));
    await tester.tap(kpi('Warning', 3));
    await pumpUntil(tester, find.widgetWithText(MachineCard, 'Motor M-204'));
    expect(find.byType(MachineCard), findsNWidgets(3));
    expect(find.widgetWithText(MachineCard, 'Pump P-101'), findsNothing);
  });
}
