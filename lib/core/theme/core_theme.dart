import 'package:flutter/material.dart';

// --- Colors ---
class AppColors {
  // Brand / Primary
  static const Color primaryLight = Colors.black;
  static const Color primaryDark = Colors.white;

  // Backgrounds
  static const Color backgroundLight = Color(0xFFF5F5F7);
  static const Color backgroundDark = Color(0xFF121212);

  // Surfaces/Cards
  static const Color cardLight = Colors.white;
  static const Color cardDark = Color(0xFF1E1E1E);

  // Text
  static const Color textLight = Color(0xFF595959);
  static const Color textDark = Colors.white;
  static const Color textGrey = Color(0xFFB2B2B2);

  // Status/Accents
  static const Color error = Color(0xFFFF453A);
  static const Color success = Color(0xFF32D74B);

  // Specific UI Elements
  static const Color iconLight = Color(0xFF595959);
  static const Color iconDark = Colors.white;
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);
  static const Color shimmerBaseDark = Color(0xFF2C2C2E);
  static const Color shimmerHighlightDark = Color(0xFF3A3A3C);
}

// --- Dimensions ---
class AppDimens {
  // Radius
  static const double radiusS = 8.0;
  static const double radiusM = 16.0;
  static const double radiusL = 24.0;
  static const double radiusXL = 32.0;

  // Spacing / Margins
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;
  static const double paddingXXL = 40.0;

  // Grid
  static const double gridSpacing = 16.0;
  static const double gridAxisSpacing = 20.0;
}

// --- Text Styles ---
class AppTextStyles {
  static const String fontFamily = 'SF Pro';

  static const TextStyle header = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );

  static const TextStyle title = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );

  static const TextStyle body = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.normal,
    letterSpacing: -0.3,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textGrey,
  );

  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );
}

// --- Theme ---
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: AppColors.primaryLight,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      fontFamily: AppTextStyles.fontFamily,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.backgroundLight,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: AppColors.textLight,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          fontFamily: AppTextStyles.fontFamily,
          letterSpacing: -0.40,
        ),
        iconTheme: IconThemeData(color: AppColors.iconLight),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        selectedItemColor: AppColors.textLight,
        unselectedItemColor: AppColors.textGrey,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.40,
          fontSize: 12,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.40,
          fontSize: 12,
        ),
        type: BottomNavigationBarType.fixed,
      ),
      iconTheme: const IconThemeData(
        color: AppColors.iconLight,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.textLight),
        bodyMedium: TextStyle(color: AppColors.textLight),
      ),
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryLight,
        surface: AppColors.backgroundLight,
        onSurface: AppColors.textLight,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
// ...
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryDark,
        surface: AppColors.backgroundDark,
        onSurface: AppColors.textDark,
      ),
    );
  }
}
