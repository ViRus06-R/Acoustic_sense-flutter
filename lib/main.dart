import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/config/app_config.dart';
import 'core/providers.dart';
import 'core/push/push_service.dart';
import 'core/storage/key_value_store.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/format.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kReleaseMode) {
    // Strip debug logging in release builds.
    debugPrint = (String? message, {int? wrapWidth}) {};
  }
  final config = AppConfig.fromEnvironment();
  final configError = config.validate();
  if (configError != null) {
    runApp(_ConfigErrorApp(configError));
    return;
  }

  Fmt.setTimezone(config.defaultTimezone);
  final kv = await HiveKeyValueStore.open('acoustic_sense');

  runApp(
    ProviderScope(
      overrides: [
        appConfigProvider.overrideWithValue(config),
        keyValueStoreProvider.overrideWithValue(kv),
        pushServiceProvider.overrideWithValue(
          DevicePushService(enableFirebase: config.enableFirebase),
        ),
      ],
      child: const AcousticSenseApp(),
    ),
  );
}

class _ConfigErrorApp extends StatelessWidget {
  const _ConfigErrorApp(this.message);
  final String message;

  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: AppTheme.light(),
    home: Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Text('Configuration error: $message', style: AppText.body),
        ),
      ),
    ),
  );
}
