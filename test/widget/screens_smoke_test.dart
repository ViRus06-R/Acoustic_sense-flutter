import 'package:acoustic_sense/core/router/app_router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_app.dart';

/// Visits every screen on a small phone at 1.3x font scale. Any layout
/// overflow or build exception fails the test.
void main() {
  const routes = <String, String>{
    '/dashboard': 'Fleet overview',
    '/machines': 'Pump P-101',
    '/alerts': 'Pump P-101',
    '/nodes': 'AS-N-001',
    '/more': 'Reports',
    '/machine/m-p-101': 'Anomaly score',
    '/alert/A-2311': 'Reconstruction error',
    '/alert/A-2290': 'Score · last 24 h',
    '/node/AS-N-011': 'Wi-Fi RSSI',
    '/node/AS-N-019': 'Wi-Fi RSSI',
    '/notifications': 'Mark all as read',
    '/reports': 'Report type',
    '/profile': 'Details',
    '/users': 'Hamza Ranjha',
    '/users/audit': 'Audit log',
    '/settings': 'Detection defaults',
    '/settings/general': 'Organisation',
    '/settings/sites': 'Wah Plant',
    '/settings/detection': 'Warning rule',
    '/settings/notifications': 'Email',
    '/settings/security': 'Self-registration',
    '/settings/broker': 'Test connection',
    '/settings/retention': 'Keep data for (days)',
  };

  testWidgets('all screens render at 1.3x text on a 360dp phone', (
    tester,
  ) async {
    final h = TestHarness();
    _captureErrors();
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await startSignedIn(tester, h, kAdmin);
    tester.view.physicalSize = const Size(1080, 2220); // 360 x 740 dp
    tester.view.devicePixelRatio = 3;
    await pumpFor(tester);

    final router = containerOf(tester).read(routerProvider);
    for (final e in routes.entries) {
      router.go(e.key);
      await pumpUntil(
        tester,
        find.textContaining(e.value),
        timeout: const Duration(seconds: 5),
      );
      await pumpFor(tester, const Duration(milliseconds: 300));
      _noException(tester, e.key);
      await _scrollToEnd(tester);
      _noException(tester, '${e.key} (scrolled)');
    }
  });

  testWidgets('sign-in and request access render at 1.3x on a 360dp phone', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    tester.view.physicalSize = const Size(1080, 2220);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(TestHarness().app());
    await pumpUntil(tester, find.byKey(const Key('signin.email')));
    final router = containerOf(tester).read(routerProvider);
    for (final r in [
      '/request-access',
      '/forgot-password',
      '/reset-password?token=demo-valid',
      '/set-password?token=x',
      '/verify-email?token=demo-valid',
      '/check-email?email=a%40b.io',
    ]) {
      router.go(r);
      await pumpFor(tester, const Duration(milliseconds: 500));
      _noException(tester, r);
    }
  });
}

final _errors = <FlutterErrorDetails>[];

/// Keeps full error details (widget chain) for the failure message.
void _captureErrors() {
  _errors.clear();
  final original = FlutterError.onError;
  FlutterError.onError = (d) {
    _errors.add(d);
    original?.call(d);
  };
  addTearDown(() => FlutterError.onError = original);
}

void _noException(WidgetTester tester, String route) {
  final ex = tester.takeException();
  if (ex == null) return;
  final detail = _errors.isNotEmpty ? _errors.last.toString() : '$ex';
  fail('Exception on $route: $detail');
}

/// Drags every visible vertical list to the end so lower sections build.
Future<void> _scrollToEnd(WidgetTester tester) async {
  final lists = find.byWidgetPredicate(
    (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
  );
  for (var i = 0; i < 6; i++) {
    if (lists.evaluate().isEmpty) return;
    await tester.drag(lists.first, const Offset(0, -900), warnIfMissed: false);
    await pumpFor(tester, const Duration(milliseconds: 200));
  }
}
