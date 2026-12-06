import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../providers.dart';

/// Hides the wrapped screen from the app switcher preview and blocks
/// screenshots (Android FLAG_SECURE) while it is visible. Controlled by the
/// `SECURE_SCREENS` dart-define.
class SecureScreen extends ConsumerStatefulWidget {
  const SecureScreen({super.key, required this.child});
  final Widget child;

  static const _channel = MethodChannel('acoustic_sense/secure_screen');

  static Future<void> set(bool secure) async {
    try {
      await _channel.invokeMethod<void>('setSecure', {'secure': secure});
    } catch (_) {
      // Not supported on this platform or in tests.
    }
  }

  @override
  ConsumerState<SecureScreen> createState() => _SecureScreenState();
}

class _SecureScreenState extends ConsumerState<SecureScreen> {
  late final bool _enabled = ref.read(appConfigProvider).secureScreens;

  @override
  void initState() {
    super.initState();
    if (_enabled) SecureScreen.set(true);
  }

  @override
  void dispose() {
    if (_enabled) SecureScreen.set(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
