import 'package:flutter/material.dart';

import 'app_color_tokens.dart';

class AppTypography {
  static TextTheme textTheme(Brightness brightness) {
    final baseTheme = ThemeData(
      brightness: brightness,
      useMaterial3: true,
    ).textTheme;
    final baseColor = brightness == Brightness.dark
        ? AppColorTokens.darkInk
        : AppColorTokens.ink;
    final secondaryColor = brightness == Brightness.dark
        ? AppColorTokens.darkInkMuted
        : AppColorTokens.inkMuted;

    return baseTheme.copyWith(
      displaySmall: baseTheme.displaySmall?.copyWith(
        fontSize: 56,
        fontWeight: FontWeight.w800,
        height: 0.90,
        letterSpacing: -3,
        color: baseColor,
      ),
      headlineLarge: baseTheme.headlineLarge?.copyWith(
        fontSize: 40,
        fontWeight: FontWeight.w800,
        height: 0.95,
        letterSpacing: -2.2,
        color: baseColor,
      ),
      headlineMedium: baseTheme.headlineMedium?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        height: 1,
        letterSpacing: -1.6,
        color: baseColor,
      ),
      headlineSmall: baseTheme.headlineSmall?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.05,
        letterSpacing: -1,
        color: baseColor,
      ),
      titleLarge: baseTheme.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.5,
        color: baseColor,
      ),
      titleMedium: baseTheme.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.28,
        letterSpacing: -0.2,
        color: baseColor,
      ),
      titleSmall: baseTheme.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: baseColor,
      ),
      bodyLarge: baseTheme.bodyLarge?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: baseColor,
      ),
      bodyMedium: baseTheme.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.55,
        color: secondaryColor,
      ),
      bodySmall: baseTheme.bodySmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.45,
        color: secondaryColor,
      ),
      labelLarge: baseTheme.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.1,
        letterSpacing: 0.2,
        color: baseColor,
      ),
    );
  }
}
