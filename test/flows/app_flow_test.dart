import 'package:flutter_test/flutter_test.dart';

import '../../integration_test/flows.dart';

/// Same end-to-end flow as integration_test/, run headless with
/// `flutter test` (no device needed).
void main() {
  testWidgets(
    'sign in -> P-101 -> alert -> acknowledge -> resolve -> sign out',
    mainFlow,
  );
}
