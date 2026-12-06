import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Global messenger so notifiers can surface feedback without a context.
final appMessengerKey = GlobalKey<ScaffoldMessengerState>();

void showAppMessage(String message, {Tone tone = Tone.neutral}) {
  final m = appMessengerKey.currentState;
  if (m == null) return;
  m
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              switch (tone) {
                Tone.danger => Icons.error_outline,
                Tone.warning => Icons.warning_amber_rounded,
                Tone.success => Icons.check_circle_outline,
                _ => Icons.info_outline,
              },
              color: AppColors.white,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        duration: Duration(seconds: tone == Tone.danger ? 6 : 4),
      ),
    );
}
