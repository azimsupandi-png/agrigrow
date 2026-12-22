import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color primary = Color(0xFF1F6A36);
  static const Color primaryDark = Color(0xFF154E27);
  static const Color primaryLight = Color(0xFF4C9A47);
  static const Color primarySoft = Color(0xFFEAF4EC);
  static const Color primaryTint = Color(0xFFF3F8F4);

  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF7F9F7);
  static const Color cardBorder = Color(0xFFE6ECE7);
  static const Color divider = Color(0xFFEEF2EE);

  static const Color textPrimary = Color(0xFF141B16);
  static const Color textSecondary = Color(0xFF5D6A61);
  static const Color textMuted = Color(0xFF8B978E);

  static const Color success = Color(0xFF1F7A3E);
  static const Color successSoft = Color(0xFFE6F4EA);
  static const Color danger = Color(0xFFD93025);
  static const Color dangerSoft = Color(0xFFFCE8E6);
  static const Color warning = Color(0xFFE58A00);
  static const Color warningSoft = Color(0xFFFFF4E0);
  static const Color info = Color(0xFF1E7898);
  static const Color infoSoft = Color(0xFFE6F3F7);
  static const Color neutralSoft = Color(0xFFF0F2F0);
}

class AppTheme {
  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        onPrimary: Colors.white,
        surface: AppColors.background,
        onSurface: AppColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.background,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.cardBorder, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.background,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
      dividerColor: AppColors.divider,
    );
  }
}
