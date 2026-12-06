import 'package:acoustic_sense/core/models/models.dart';
import 'package:acoustic_sense/core/theme/app_theme.dart';
import 'package:acoustic_sense/features/alerts/presentation/resolve_form.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late List<MaintenanceRecord> submitted;

  Future<void> pump(
    WidgetTester tester, {
    Map<String, String> serverErrors = const {},
  }) async {
    submitted = [];
    tester.view.physicalSize = const Size(1080, 2600);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: ResolveForm(
              serverErrors: serverErrors,
              onSubmit: (r) async => submitted.add(r),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> chooseAction(WidgetTester tester, String label) async {
    await tester.tap(find.byKey(const Key('resolve.action')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(label).last);
    await tester.pumpAndSettle();
  }

  testWidgets('Action taken is required', (tester) async {
    await pump(tester);
    await tester.tap(find.byKey(const Key('resolve.submit')));
    await tester.pumpAndSettle();
    expect(find.text('Choose the action taken.'), findsOneWidget);
    expect(submitted, isEmpty);
  });

  testWidgets('Downtime must be a whole number in range', (tester) async {
    await pump(tester);
    await chooseAction(tester, 'Bearing replaced');
    await tester.enterText(find.byKey(const Key('resolve.downtime')), '-5');
    await tester.tap(find.byKey(const Key('resolve.submit')));
    await tester.pumpAndSettle();
    expect(find.text('Downtime must be between 0 and 10080.'), findsOneWidget);
    expect(submitted, isEmpty);

    await tester.enterText(find.byKey(const Key('resolve.downtime')), '99999');
    await tester.tap(find.byKey(const Key('resolve.submit')));
    await tester.pumpAndSettle();
    expect(find.text('Downtime must be between 0 and 10080.'), findsOneWidget);
  });

  testWidgets('a valid record is submitted with all fields', (tester) async {
    await pump(tester);
    await chooseAction(tester, 'Bearing replaced');
    await tester.enterText(
      find.byKey(const Key('resolve.notes')),
      'Noisy DE bearing',
    );
    await tester.enterText(find.byKey(const Key('resolve.downtime')), '45');
    await tester.enterText(find.byKey(const Key('resolve.parts')), 'SKF 6205');
    await tester.tap(find.byKey(const Key('resolve.recalibrate')));
    await tester.tap(find.byKey(const Key('resolve.submit')));
    await tester.pumpAndSettle();
    expect(submitted, hasLength(1));
    final r = submitted.single;
    expect(r.action, MaintenanceAction.bearingReplaced);
    expect(r.notes, 'Noisy DE bearing');
    expect(r.downtimeMinutes, 45);
    expect(r.parts, 'SKF 6205');
    expect(r.recalibrateAfterFix, isTrue);
  });

  testWidgets('server field errors are shown on the matching field', (
    tester,
  ) async {
    await pump(
      tester,
      serverErrors: {'downtimeMinutes': 'Downtime cannot be negative.'},
    );
    expect(find.text('Downtime cannot be negative.'), findsOneWidget);
    expect(
      find.text('Every action is logged with user and time.'),
      findsOneWidget,
    );
  });
}
