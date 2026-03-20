import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_text_styles.dart';

/// Uygulamanın light ve dark tema üretimini tek merkezde toplar.
///
/// Tüm semantic renkler, tipografi ve spacing extension'ları burada ThemeData'ya
/// bağlanır. Widget katmanı yalnızca `Theme.of(context)` üzerinden bu tokenlara
/// erişir.
abstract final class AppTheme {
  static ThemeData light() {
    final colors = AppColors.light;
    return _buildTheme(
      brightness: Brightness.light,
      colors: colors,
      spacing: AppSpacingTheme.standard,
    );
  }

  static ThemeData dark() {
    final colors = AppColors.dark;
    return _buildTheme(
      brightness: Brightness.dark,
      colors: colors,
      spacing: AppSpacingTheme.standard,
    );
  }

  static ThemeData _buildTheme({
    required Brightness brightness,
    required AppColors colors,
    required AppSpacingTheme spacing,
  }) {
    final textTheme = AppTextStyles.textTheme(colors);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.bgPrimary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.accentPrimary,
        brightness: brightness,
        surface: colors.bgSecondary,
        onSurface: colors.textPrimary,
        primary: colors.accentPrimary,
        onPrimary: colors.textOnAccent,
        secondary: colors.accentSecondary,
        onSecondary: Colors.white,
        tertiary: colors.accentTertiary,
        onTertiary: Colors.white,
        error: colors.semanticError,
        onError: Colors.white,
        outline: colors.borderDefault,
      ),
      textTheme: textTheme,
      extensions: <ThemeExtension<dynamic>>[colors, spacing],
      dividerColor: colors.divider,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.bgOverlay.withValues(alpha: 0.8),
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: colors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: colors.accentPrimary,
        unselectedItemColor: colors.textTertiary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceRaised,
        selectedColor: colors.accentPrimarySubtle,
        side: BorderSide(color: colors.borderDefault),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusFull),
        ),
        labelStyle: textTheme.labelLarge?.copyWith(
          color: colors.textSecondary,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.surfaceInverse,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textInverse,
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

/// Geçiş sürecinde eski API'yi kullanan test ve ekranları kırmamak için tutulur.
abstract final class StarkonTheme {
  static ThemeData light() => AppTheme.light();
  static ThemeData dark() => AppTheme.dark();
}
