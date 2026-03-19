import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color_tokens.dart';

class AppTypography {
  static TextTheme textTheme(Brightness brightness) {
    final baseColor = brightness == Brightness.dark
        ? AppColorTokens.darkInk
        : AppColorTokens.ink;
    final secondaryColor = brightness == Brightness.dark
        ? AppColorTokens.darkInkMuted
        : AppColorTokens.inkMuted;
    final bodyTheme = GoogleFonts.interTextTheme();

    return bodyTheme.copyWith(
      displaySmall: GoogleFonts.plusJakartaSans(
        fontSize: 56,
        fontWeight: FontWeight.w800,
        height: 0.95,
        letterSpacing: -2.4,
        color: baseColor,
      ),
      headlineLarge: GoogleFonts.plusJakartaSans(
        fontSize: 40,
        fontWeight: FontWeight.w800,
        height: 0.98,
        letterSpacing: -1.8,
        color: baseColor,
      ),
      headlineMedium: GoogleFonts.plusJakartaSans(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        height: 1.02,
        letterSpacing: -1.2,
        color: baseColor,
      ),
      headlineSmall: GoogleFonts.plusJakartaSans(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.08,
        letterSpacing: -0.6,
        color: baseColor,
      ),
      titleLarge: bodyTheme.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: baseColor,
      ),
      titleMedium: bodyTheme.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.28,
        color: baseColor,
      ),
      titleSmall: bodyTheme.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: baseColor,
      ),
      bodyLarge: bodyTheme.bodyLarge?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: baseColor,
      ),
      bodyMedium: bodyTheme.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.55,
        color: secondaryColor,
      ),
      bodySmall: bodyTheme.bodySmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.45,
        color: secondaryColor,
      ),
      labelLarge: bodyTheme.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.1,
        letterSpacing: 0.1,
        color: baseColor,
      ),
    );
  }
}
