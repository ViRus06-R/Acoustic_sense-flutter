import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/app_messenger.dart';
import 'features/auth/presentation/session_guard.dart';

class AcousticSenseApp extends ConsumerWidget {
  const AcousticSenseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'Acoustic Sense',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      themeMode: ThemeMode.light,
      routerConfig: router,
      scaffoldMessengerKey: appMessengerKey,
      builder: (context, child) => MediaQuery.withClampedTextScaling(
        maxScaleFactor: AppSizes.maxTextScale,
        child: SessionGuard(child: child ?? const SizedBox.shrink()),
      ),
    );
  }
}
