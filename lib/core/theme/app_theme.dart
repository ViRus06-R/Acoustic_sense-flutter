import 'package:material_ui/material_ui.dart';

/// Design tokens. Every colour used by the app lives here.
abstract final class AppColors {
  static const navy = Color(0xFF0F1B2D);
  static const background = Color(0xFFF4F6F9);
  static const card = Color(0xFFFFFFFF);
  static const border = Color(0xFFE4E8EE);
  static const text = Color(0xFF111827);
  static const muted = Color(0xFF6B7280);
  static const teal = Color(0xFF0FA3A0);
  // Darker teal used for teal text on white (AA contrast for small text).
  static const tealDark = Color(0xFF0B7C7A);
  static const tealLight = Color(0xFFD7F1F0);
  static const tealFill = Color(0x260FA3A0);
  static const danger = Color(0xFFE5484D);
  static const dangerDark = Color(0xFFB4262B);
  static const dangerLight = Color(0xFFFDECEC);
  static const warning = Color(0xFFF59E0B);
  static const warningDark = Color(0xFF92400E);
  static const warningLight = Color(0xFFFEF3C7);
  static const success = Color(0xFF22A06B);
  static const successDark = Color(0xFF146C48);
  static const successLight = Color(0xFFE3F5EC);
  static const offline = Color(0xFF8A94A6);
  static const offlineDark = Color(0xFF4B5563);
  static const offlineLight = Color(0xFFEEF0F3);
  static const admin = Color(0xFF3B6FE0);
  static const adminLight = Color(0xFFE6EDFC);
  static const white = Color(0xFFFFFFFF);
  static const shadow = Color(0x0F0F1B2D);
  static const grid = Color(0xFFEEF1F5);
  static const scrim = Color(0x660F1B2D);
  static const shimmerBase = Color(0xFFE9EDF2);
  static const shimmerHighlight = Color(0xFFF7F9FB);
}

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
}

abstract final class AppRadii {
  static const card = 12.0;
  static const button = 12.0;
  static const input = 12.0;
  static const pill = 999.0;
  static const sheet = 20.0;
  static BorderRadius get cardRadius => BorderRadius.circular(card);
}

abstract final class AppSizes {
  static const buttonHeight = 48.0;
  static const minTouch = 48.0;
  static const maxTextScale = 1.3;
}

abstract final class AppShadows {
  static const soft = [
    BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: Offset(0, 2)),
  ];
}

/// Text styles. Numbers use tabular figures so scores don't jitter.
abstract final class AppText {
  static const fontFamily = 'Inter';
  static const _tabular = [FontFeature.tabularFigures()];

  static const headline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    height: 1.25,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
  );
  static const title = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    height: 1.3,
    fontWeight: FontWeight.w600,
    color: AppColors.text,
  );
  static const subtitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    height: 1.35,
    fontWeight: FontWeight.w600,
    color: AppColors.text,
  );
  static const body = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 1.4,
    fontWeight: FontWeight.w400,
    color: AppColors.text,
  );
  static const muted = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    height: 1.4,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
  );
  static const caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 1.3,
    fontWeight: FontWeight.w500,
    color: AppColors.muted,
  );
  static const label = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 1.2,
    fontWeight: FontWeight.w600,
    color: AppColors.text,
  );
  static const numeric = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.text,
    fontFeatures: _tabular,
  );
  static const scoreLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 26,
    height: 1.1,
    fontWeight: FontWeight.w700,
    fontFeatures: _tabular,
  );
  static const kpi = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    height: 1.1,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
    fontFeatures: _tabular,
  );
  static const chartLabel = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.muted,
    fontFeatures: _tabular,
  );
}

/// Semantic tones used by pills, KPIs and callouts.
enum Tone { danger, warning, success, neutral, info, brand }

extension ToneColors on Tone {
  Color get color => switch (this) {
    Tone.danger => AppColors.danger,
    Tone.warning => AppColors.warning,
    Tone.success => AppColors.success,
    Tone.neutral => AppColors.offline,
    Tone.info => AppColors.admin,
    Tone.brand => AppColors.teal,
  };

  /// Darker variant used for text on light backgrounds (AA contrast).
  Color get textColor => switch (this) {
    Tone.danger => AppColors.dangerDark,
    Tone.warning => AppColors.warningDark,
    Tone.success => AppColors.successDark,
    Tone.neutral => AppColors.offlineDark,
    Tone.info => AppColors.admin,
    Tone.brand => AppColors.tealDark,
  };

  Color get background => switch (this) {
    Tone.danger => AppColors.dangerLight,
    Tone.warning => AppColors.warningLight,
    Tone.success => AppColors.successLight,
    Tone.neutral => AppColors.offlineLight,
    Tone.info => AppColors.adminLight,
    Tone.brand => AppColors.tealLight,
  };
}

abstract final class AppTheme {
  static ThemeData light() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.teal,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.teal,
          onPrimary: AppColors.white,
          secondary: AppColors.navy,
          onSecondary: AppColors.white,
          error: AppColors.danger,
          onError: AppColors.white,
          surface: AppColors.card,
          onSurface: AppColors.text,
          outline: AppColors.border,
          outlineVariant: AppColors.border,
        );

    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadii.input),
      borderSide: BorderSide(color: c, width: w),
    );

    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadii.button),
    );
    const buttonText = TextStyle(
      fontFamily: AppText.fontFamily,
      fontSize: 15,
      fontWeight: FontWeight.w600,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: AppText.fontFamily,
      scaffoldBackgroundColor: AppColors.background,
      canvasColor: AppColors.background,
      dividerColor: AppColors.border,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: AppText.fontFamily,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.card),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.teal,
          foregroundColor: AppColors.white,
          disabledBackgroundColor: AppColors.border,
          disabledForegroundColor: AppColors.muted,
          minimumSize: const Size(64, AppSizes.buttonHeight),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.teal,
          foregroundColor: AppColors.white,
          elevation: 0,
          minimumSize: const Size(64, AppSizes.buttonHeight),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.text,
          side: const BorderSide(color: AppColors.border),
          minimumSize: const Size(64, AppSizes.buttonHeight),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.tealDark,
          minimumSize: const Size(48, AppSizes.minTouch),
          textStyle: buttonText.copyWith(fontSize: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: border(AppColors.border),
        enabledBorder: border(AppColors.border),
        focusedBorder: border(AppColors.teal, 1.6),
        errorBorder: border(AppColors.danger),
        focusedErrorBorder: border(AppColors.danger, 1.6),
        labelStyle: AppText.muted,
        hintStyle: AppText.muted,
        errorStyle: const TextStyle(
          fontFamily: AppText.fontFamily,
          fontSize: 12,
          color: AppColors.dangerDark,
        ),
        errorMaxLines: 3,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.white,
        selectedColor: AppColors.tealLight,
        side: const BorderSide(color: AppColors.border),
        labelStyle: AppText.label,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.pill),
        ),
        checkmarkColor: AppColors.tealDark,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.white,
        indicatorColor: AppColors.tealLight,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontFamily: AppText.fontFamily,
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? AppColors.navy
                : AppColors.muted,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.tealDark
                : AppColors.muted,
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.white,
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadii.sheet),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.card),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.navy,
        contentTextStyle: TextStyle(
          fontFamily: AppText.fontFamily,
          color: AppColors.white,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.teal,
        foregroundColor: AppColors.white,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.white : null,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.teal : null,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.teal : null,
        ),
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: AppColors.navy,
        unselectedLabelColor: AppColors.muted,
        indicatorColor: AppColors.teal,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.teal,
      ),
      listTileTheme: const ListTileThemeData(
        minVerticalPadding: 10,
        iconColor: AppColors.muted,
        titleTextStyle: AppText.subtitle,
        subtitleTextStyle: AppText.muted,
      ),
    );
  }
}
