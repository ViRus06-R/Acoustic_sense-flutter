import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'flows.dart';

/// Run on a device/emulator:
///   flutter test integration_test/app_flow_test.dart
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'sign in -> P-101 -> alert -> acknowledge -> resolve -> sign out',
    mainFlow,
  );
}
