import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'design_tokens.dart';

class StarkonTheme {
  static ThemeData dark() {
    final colors = StarkonColors.dark;
    final spacing = StarkonSpacing.standard;

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: colors.bgPrimary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.accentPrimary,
        brightness: Brightness.dark,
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
      textTheme: _buildTextTheme(colors),
      extensions: [colors, spacing],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.bgOverlay.withValues(alpha: 0.8),
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        titleTextStyle: _buildTextTheme(colors).titleLarge?.copyWith(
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
    );
  }

  static ThemeData light() {
    final colors = StarkonColors.light;
    final spacing = StarkonSpacing.standard;

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: colors.bgPrimary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.accentPrimary,
        brightness: Brightness.light,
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
      textTheme: _buildTextTheme(colors),
      extensions: [colors, spacing],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.bgOverlay.withValues(alpha: 0.8),
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        titleTextStyle: _buildTextTheme(colors).titleLarge?.copyWith(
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
    );
  }

  static TextTheme _buildTextTheme(StarkonColors colors) {
    final base = GoogleFonts.interTextTheme();
    final display = GoogleFonts.plusJakartaSansTextTheme();

    return base.copyWith(
      displayLarge: display.displayLarge?.copyWith(
        fontSize: 36,
        fontWeight: FontWeight.w800,
        height: 1.1,
        letterSpacing: -1,
        color: colors.textPrimary,
      ),
      headlineLarge: display.headlineLarge?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.5,
        color: colors.textPrimary,
      ),
      headlineMedium: display.headlineMedium?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.25,
        letterSpacing: -0.3,
        color: colors.textPrimary,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: colors.textPrimary,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: colors.textPrimary,
      ),
      bodyLarge: base.bodyLarge?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: colors.textPrimary,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: colors.textPrimary,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 1.4,
        letterSpacing: 0.2,
        color: colors.textSecondary,
      ),
      labelSmall: base.labelSmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
        letterSpacing: 0.3,
        color: colors.textTertiary,
      ),
    );
  }
}

extension StarkonTextThemeX on TextTheme {
  TextStyle get overline => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        height: 1.3,
        letterSpacing: 1.5,
      ).copyWith(textBaseline: TextBaseline.alphabetic);

  TextStyle get numeric => GoogleFonts.robotoMono();
}
