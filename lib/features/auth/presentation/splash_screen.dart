import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/misc_widgets.dart';

/// Shown while the session is restored; the router moves on automatically.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
    backgroundColor: AppColors.navy,
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppLogo(size: 84, light: true),
          SizedBox(height: AppSpacing.xl),
          Text(
            'Acoustic Sense',
            style: TextStyle(
              fontFamily: AppText.fontFamily,
              color: AppColors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          Text(
            'Machine health, from the edge',
            style: TextStyle(
              fontFamily: AppText.fontFamily,
              color: Color(0xFFB8C2D3),
              fontSize: 14,
            ),
          ),
          SizedBox(height: AppSpacing.xxl),
          SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              color: AppColors.teal,
            ),
          ),
        ],
      ),
    ),
  );
}
