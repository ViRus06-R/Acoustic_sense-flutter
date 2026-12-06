import 'package:acoustic_sense/app.dart';
import 'package:acoustic_sense/core/application/connectivity.dart';
import 'package:acoustic_sense/core/config/app_config.dart';
import 'package:acoustic_sense/core/mock/mock_backend.dart';
import 'package:acoustic_sense/core/providers.dart';
import 'package:acoustic_sense/core/push/push_service.dart';
import 'package:acoustic_sense/core/security/biometric_service.dart';
import 'package:acoustic_sense/core/storage/key_value_store.dart';
import 'package:acoustic_sense/core/storage/token_store.dart';
import 'package:acoustic_sense/core/utils/export_service.dart';
import 'package:acoustic_sense/features/auth/application/auth_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Demo accounts (MOCK only).
const kAdmin = 'admin@acoustic.demo';
const kEngineer = 'faaiz@acoustic.demo';
const kViewer = 'usman@acoustic.demo';
const kPassword = 'Demo@12345';

class TestHarness {
  TestHarness()
    : backend = MockBackend(),
      kv = MemoryKeyValueStore(),
      tokens = MemoryTokenStore(),
      push = NoopPushService(),
      exports = RecordingExportService();

  final MockBackend backend;
  final MemoryKeyValueStore kv;
  final MemoryTokenStore tokens;
  final NoopPushService push;
  final RecordingExportService exports;

  List<Override> get overrides => [
    appConfigProvider.overrideWithValue(AppConfig.test()),
    mockBackendProvider.overrideWithValue(backend),
    keyValueStoreProvider.overrideWithValue(kv),
    tokenStoreProvider.overrideWithValue(tokens),
    pushServiceProvider.overrideWithValue(push),
    exportServiceProvider.overrideWithValue(exports),
    biometricServiceProvider.overrideWithValue(FakeBiometricService()),
    deviceConnectivityProvider.overrideWith((ref) => Stream.value(true)),
  ];

  Widget app() => ProviderScope(
    overrides: overrides,
    retry: (_, _) => null,
    child: const AcousticSenseApp(),
  );
}

/// Pumps frames for [d] without waiting for infinite animations to settle
/// (shimmer, progress indicators and the "updated x s ago" ticker never do).
Future<void> pumpFor(
  WidgetTester tester, [
  Duration d = const Duration(milliseconds: 600),
]) async {
  const step = Duration(milliseconds: 50);
  var elapsed = Duration.zero;
  while (elapsed < d) {
    await tester.pump(step);
    elapsed += step;
  }
}

/// Pumps until [finder] matches or the timeout elapses.
Future<void> pumpUntil(
  WidgetTester tester,
  Finder finder, {
  Duration timeout = const Duration(seconds: 8),
}) async {
  const step = Duration(milliseconds: 50);
  var elapsed = Duration.zero;
  while (elapsed < timeout) {
    await tester.pump(step);
    if (finder.evaluate().isNotEmpty) return;
    elapsed += step;
  }
  throw TestFailure('Timed out waiting for $finder');
}

ProviderContainer containerOf(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(AcousticSenseApp)));

/// Large phone-sized surface so lists render enough items.
Future<void> usePhoneSurface(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.6;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// Starts the app and signs in through the real sign-in screen.
Future<void> startSignedIn(
  WidgetTester tester,
  TestHarness h,
  String email,
) async {
  await usePhoneSurface(tester);
  await tester.pumpWidget(h.app());
  await pumpUntil(tester, find.byKey(const Key('signin.email')));
  await tester.enterText(find.byKey(const Key('signin.email')), email);
  await tester.enterText(
    find.descendant(
      of: find.byKey(const Key('signin.password')),
      matching: find.byType(EditableText),
    ),
    kPassword,
  );
  await tester.tap(find.byKey(const Key('signin.submit')));
  await pumpUntil(tester, find.text('Fleet overview'));
  final auth = containerOf(tester).read(authControllerProvider);
  expect(auth.isAuthenticated, isTrue);
}
