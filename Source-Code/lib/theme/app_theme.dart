import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  // Core Safety Palette
  static const Color safetyNavy = Color(0xFF0F2942);
  static const Color safetyNavyDark = Color(0xFF081828);
  static const Color safetyNavyLight = Color(0xFF1D4063);
  static const Color safetyOrange = Color(0xFFF57C00);
  static const Color safetyOrangeLight = Color(0xFFFFB74D);
  static const Color safetyRed = Color(0xFFD32F2F);
  static const Color safetyRedLight = Color(0xFFEF5350);
  static const Color safetyGreen = Color(0xFF2E7D32);
  static const Color safetyGreenLight = Color(0xFF66BB6A);

  // Neutral Surface Colors
  static const Color backgroundLight = Color(0xFFF4F6F9);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color borderGrey = Color(0xFFD8E0E8);
  static const Color textPrimary = Color(0xFF0F2942);
  static const Color textSecondary = Color(0xFF546E7A);

  // Semantic Status Colors
  static const Color statusSafe = safetyGreen;
  static const Color statusSafeBg = Color(0xFFE8F5E9);
  static const Color statusWarning = safetyOrange;
  static const Color statusWarningBg = Color(0xFFFFF3E0);
  static const Color statusDanger = safetyRed;
  static const Color statusDangerBg = Color(0xFFFFEBEE);
  static const Color statusInfo = safetyNavyLight;
  static const Color statusInfoBg = Color(0xFFE3F2FD);
  static const Color statusInactive = Color(0xFF78909C);
  static const Color statusInactiveBg = Color(0xFFECEFF1);

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: safetyNavy,
      primary: safetyNavy,
      onPrimary: Colors.white,
      secondary: safetyOrange,
      onSecondary: Colors.white,
      error: safetyRed,
      onError: Colors.white,
      surface: surfaceWhite,
      onSurface: textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: backgroundLight,
      appBarTheme: const AppBarTheme(
        backgroundColor: safetyNavy,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: surfaceWhite,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: borderGrey),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: safetyNavy,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: safetyOrange,
        foregroundColor: Colors.white,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: borderGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: borderGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: safetyNavy, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: statusInfoBg,
        labelStyle: const TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
