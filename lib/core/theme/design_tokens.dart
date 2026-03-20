import 'package:flutter/material.dart';

/// Semantic color tokens for the Starkon design system.
class StarkonColors extends ThemeExtension<StarkonColors> {
  const StarkonColors({
    required this.bgPrimary,
    required this.bgSecondary,
    required this.bgTertiary,
    required this.bgOverlay,
    required this.bgScrim,
    required this.surfaceDefault,
    required this.surfaceRaised,
    required this.surfaceSunken,
    required this.surfaceInverse,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textInverse,
    required this.textOnAccent,
    required this.accentPrimary,
    required this.accentPrimarySubtle,
    required this.accentPrimaryDim,
    required this.accentSecondary,
    required this.accentSecondarySubtle,
    required this.accentTertiary,
    required this.accentTertiarySubtle,
    required this.semanticSuccess,
    required this.semanticError,
    required this.semanticWarning,
    required this.semanticInfo,
    required this.semanticSuccessBg,
    required this.semanticErrorBg,
    required this.semanticWarningBg,
    required this.borderDefault,
    required this.borderStrong,
    required this.borderAccent,
    required this.taskSwipeArchiveBackground,
    required this.taskSwipeDeleteBackground,
    required this.taskSwipeActionBorder,
    required this.taskFilterSheetBackground,
    required this.taskFilterChipSelectedText,
    required this.taskFilterChipUnselectedText,
    required this.taskFilterChipSelectedBackground,
    required this.taskFilterChipUnselectedBackground,
    required this.taskFilterChipSelectedBorder,
    required this.taskFilterChipUnselectedBorder,
  });

  final Color bgPrimary;
  final Color bgSecondary;
  final Color bgTertiary;
  final Color bgOverlay;
  final Color bgScrim;
  final Color surfaceDefault;
  final Color surfaceRaised;
  final Color surfaceSunken;
  final Color surfaceInverse;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textInverse;
  final Color textOnAccent;
  final Color accentPrimary;
  final Color accentPrimarySubtle;
  final Color accentPrimaryDim;
  final Color accentSecondary;
  final Color accentSecondarySubtle;
  final Color accentTertiary;
  final Color accentTertiarySubtle;
  final Color semanticSuccess;
  final Color semanticError;
  final Color semanticWarning;
  final Color semanticInfo;
  final Color semanticSuccessBg;
  final Color semanticErrorBg;
  final Color semanticWarningBg;
  final Color borderDefault;
  final Color borderStrong;
  final Color borderAccent;
  final Color taskSwipeArchiveBackground;
  final Color taskSwipeDeleteBackground;
  final Color taskSwipeActionBorder;
  final Color taskFilterSheetBackground;
  final Color taskFilterChipSelectedText;
  final Color taskFilterChipUnselectedText;
  final Color taskFilterChipSelectedBackground;
  final Color taskFilterChipUnselectedBackground;
  final Color taskFilterChipSelectedBorder;
  final Color taskFilterChipUnselectedBorder;

  @override
  StarkonColors copyWith({
    Color? bgPrimary,
    Color? bgSecondary,
    Color? bgTertiary,
    Color? bgOverlay,
    Color? bgScrim,
    Color? surfaceDefault,
    Color? surfaceRaised,
    Color? surfaceSunken,
    Color? surfaceInverse,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textInverse,
    Color? textOnAccent,
    Color? accentPrimary,
    Color? accentPrimarySubtle,
    Color? accentPrimaryDim,
    Color? accentSecondary,
    Color? accentSecondarySubtle,
    Color? accentTertiary,
    Color? accentTertiarySubtle,
    Color? semanticSuccess,
    Color? semanticError,
    Color? semanticWarning,
    Color? semanticInfo,
    Color? semanticSuccessBg,
    Color? semanticErrorBg,
    Color? semanticWarningBg,
    Color? borderDefault,
    Color? borderStrong,
    Color? borderAccent,
    Color? taskSwipeArchiveBackground,
    Color? taskSwipeDeleteBackground,
    Color? taskSwipeActionBorder,
    Color? taskFilterSheetBackground,
    Color? taskFilterChipSelectedText,
    Color? taskFilterChipUnselectedText,
    Color? taskFilterChipSelectedBackground,
    Color? taskFilterChipUnselectedBackground,
    Color? taskFilterChipSelectedBorder,
    Color? taskFilterChipUnselectedBorder,
  }) {
    return StarkonColors(
      bgPrimary: bgPrimary ?? this.bgPrimary,
      bgSecondary: bgSecondary ?? this.bgSecondary,
      bgTertiary: bgTertiary ?? this.bgTertiary,
      bgOverlay: bgOverlay ?? this.bgOverlay,
      bgScrim: bgScrim ?? this.bgScrim,
      surfaceDefault: surfaceDefault ?? this.surfaceDefault,
      surfaceRaised: surfaceRaised ?? this.surfaceRaised,
      surfaceSunken: surfaceSunken ?? this.surfaceSunken,
      surfaceInverse: surfaceInverse ?? this.surfaceInverse,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textInverse: textInverse ?? this.textInverse,
      textOnAccent: textOnAccent ?? this.textOnAccent,
      accentPrimary: accentPrimary ?? this.accentPrimary,
      accentPrimarySubtle: accentPrimarySubtle ?? this.accentPrimarySubtle,
      accentPrimaryDim: accentPrimaryDim ?? this.accentPrimaryDim,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      accentSecondarySubtle:
          accentSecondarySubtle ?? this.accentSecondarySubtle,
      accentTertiary: accentTertiary ?? this.accentTertiary,
      accentTertiarySubtle: accentTertiarySubtle ?? this.accentTertiarySubtle,
      semanticSuccess: semanticSuccess ?? this.semanticSuccess,
      semanticError: semanticError ?? this.semanticError,
      semanticWarning: semanticWarning ?? this.semanticWarning,
      semanticInfo: semanticInfo ?? this.semanticInfo,
      semanticSuccessBg: semanticSuccessBg ?? this.semanticSuccessBg,
      semanticErrorBg: semanticErrorBg ?? this.semanticErrorBg,
      semanticWarningBg: semanticWarningBg ?? this.semanticWarningBg,
      borderDefault: borderDefault ?? this.borderDefault,
      borderStrong: borderStrong ?? this.borderStrong,
      borderAccent: borderAccent ?? this.borderAccent,
      taskSwipeArchiveBackground:
          taskSwipeArchiveBackground ?? this.taskSwipeArchiveBackground,
      taskSwipeDeleteBackground:
          taskSwipeDeleteBackground ?? this.taskSwipeDeleteBackground,
      taskSwipeActionBorder:
          taskSwipeActionBorder ?? this.taskSwipeActionBorder,
      taskFilterSheetBackground:
          taskFilterSheetBackground ?? this.taskFilterSheetBackground,
      taskFilterChipSelectedText:
          taskFilterChipSelectedText ?? this.taskFilterChipSelectedText,
      taskFilterChipUnselectedText:
          taskFilterChipUnselectedText ?? this.taskFilterChipUnselectedText,
      taskFilterChipSelectedBackground:
          taskFilterChipSelectedBackground ??
          this.taskFilterChipSelectedBackground,
      taskFilterChipUnselectedBackground:
          taskFilterChipUnselectedBackground ??
          this.taskFilterChipUnselectedBackground,
      taskFilterChipSelectedBorder:
          taskFilterChipSelectedBorder ?? this.taskFilterChipSelectedBorder,
      taskFilterChipUnselectedBorder:
          taskFilterChipUnselectedBorder ?? this.taskFilterChipUnselectedBorder,
    );
  }

  @override
  StarkonColors lerp(ThemeExtension<StarkonColors>? other, double t) {
    if (other is! StarkonColors) return this;
    return StarkonColors(
      bgPrimary: Color.lerp(bgPrimary, other.bgPrimary, t)!,
      bgSecondary: Color.lerp(bgSecondary, other.bgSecondary, t)!,
      bgTertiary: Color.lerp(bgTertiary, other.bgTertiary, t)!,
      bgOverlay: Color.lerp(bgOverlay, other.bgOverlay, t)!,
      bgScrim: Color.lerp(bgScrim, other.bgScrim, t)!,
      surfaceDefault: Color.lerp(surfaceDefault, other.surfaceDefault, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      surfaceSunken: Color.lerp(surfaceSunken, other.surfaceSunken, t)!,
      surfaceInverse: Color.lerp(surfaceInverse, other.surfaceInverse, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      textInverse: Color.lerp(textInverse, other.textInverse, t)!,
      textOnAccent: Color.lerp(textOnAccent, other.textOnAccent, t)!,
      accentPrimary: Color.lerp(accentPrimary, other.accentPrimary, t)!,
      accentPrimarySubtle: Color.lerp(
        accentPrimarySubtle,
        other.accentPrimarySubtle,
        t,
      )!,
      accentPrimaryDim: Color.lerp(
        accentPrimaryDim,
        other.accentPrimaryDim,
        t,
      )!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      accentSecondarySubtle: Color.lerp(
        accentSecondarySubtle,
        other.accentSecondarySubtle,
        t,
      )!,
      accentTertiary: Color.lerp(accentTertiary, other.accentTertiary, t)!,
      accentTertiarySubtle: Color.lerp(
        accentTertiarySubtle,
        other.accentTertiarySubtle,
        t,
      )!,
      semanticSuccess: Color.lerp(semanticSuccess, other.semanticSuccess, t)!,
      semanticError: Color.lerp(semanticError, other.semanticError, t)!,
      semanticWarning: Color.lerp(semanticWarning, other.semanticWarning, t)!,
      semanticInfo: Color.lerp(semanticInfo, other.semanticInfo, t)!,
      semanticSuccessBg: Color.lerp(
        semanticSuccessBg,
        other.semanticSuccessBg,
        t,
      )!,
      semanticErrorBg: Color.lerp(semanticErrorBg, other.semanticErrorBg, t)!,
      semanticWarningBg: Color.lerp(
        semanticWarningBg,
        other.semanticWarningBg,
        t,
      )!,
      borderDefault: Color.lerp(borderDefault, other.borderDefault, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      borderAccent: Color.lerp(borderAccent, other.borderAccent, t)!,
      taskSwipeArchiveBackground: Color.lerp(
        taskSwipeArchiveBackground,
        other.taskSwipeArchiveBackground,
        t,
      )!,
      taskSwipeDeleteBackground: Color.lerp(
        taskSwipeDeleteBackground,
        other.taskSwipeDeleteBackground,
        t,
      )!,
      taskSwipeActionBorder: Color.lerp(
        taskSwipeActionBorder,
        other.taskSwipeActionBorder,
        t,
      )!,
      taskFilterSheetBackground: Color.lerp(
        taskFilterSheetBackground,
        other.taskFilterSheetBackground,
        t,
      )!,
      taskFilterChipSelectedText: Color.lerp(
        taskFilterChipSelectedText,
        other.taskFilterChipSelectedText,
        t,
      )!,
      taskFilterChipUnselectedText: Color.lerp(
        taskFilterChipUnselectedText,
        other.taskFilterChipUnselectedText,
        t,
      )!,
      taskFilterChipSelectedBackground: Color.lerp(
        taskFilterChipSelectedBackground,
        other.taskFilterChipSelectedBackground,
        t,
      )!,
      taskFilterChipUnselectedBackground: Color.lerp(
        taskFilterChipUnselectedBackground,
        other.taskFilterChipUnselectedBackground,
        t,
      )!,
      taskFilterChipSelectedBorder: Color.lerp(
        taskFilterChipSelectedBorder,
        other.taskFilterChipSelectedBorder,
        t,
      )!,
      taskFilterChipUnselectedBorder: Color.lerp(
        taskFilterChipUnselectedBorder,
        other.taskFilterChipUnselectedBorder,
        t,
      )!,
    );
  }

  static StarkonColors dark = StarkonColors(
    bgPrimary: const Color(0xFF0D0D12),
    bgSecondary: const Color(0xFF15151E),
    bgTertiary: const Color(0xFF1E1E2C),
    bgOverlay: const Color(0xFF1A1A28),
    bgScrim: Colors.black.withValues(alpha: 0.6),
    surfaceDefault: const Color(0xFF1C1C27),
    surfaceRaised: const Color(0xFF242434),
    surfaceSunken: const Color(0xFF0A0A0F),
    surfaceInverse: const Color(0xFFF0EFF8),
    textPrimary: const Color(0xFFEEEDF6),
    textSecondary: const Color(0xFF9B9AB0),
    textTertiary: const Color(0xFF6B6A80),
    textInverse: const Color(0xFF1A1A2E),
    textOnAccent: Colors.white,
    accentPrimary: const Color(0xFFC6BFFF),
    accentPrimarySubtle: const Color(0xFFC6BFFF).withValues(alpha: 0.15),
    accentPrimaryDim: const Color(0xFF412FB0),
    accentSecondary: const Color(0xFF41E4C0),
    accentSecondarySubtle: const Color(0xFF41E4C0).withValues(alpha: 0.12),
    accentTertiary: const Color(0xFFFFB961),
    accentTertiarySubtle: const Color(0xFFFFB961).withValues(alpha: 0.12),
    semanticSuccess: const Color(0xFF41E4C0),
    semanticError: const Color(0xFFFF5E7D),
    semanticWarning: const Color(0xFFFFAA3B),
    semanticInfo: const Color(0xFF5EA5F0),
    semanticSuccessBg: const Color(0xFF22D3A5).withValues(alpha: 0.12),
    semanticErrorBg: const Color(0xFFFF5E7D).withValues(alpha: 0.12),
    semanticWarningBg: const Color(0xFFFFAA3B).withValues(alpha: 0.12),
    borderDefault: Colors.white.withValues(alpha: 0.07),
    borderStrong: Colors.white.withValues(alpha: 0.14),
    borderAccent: const Color(0xFF7C6FEE),
    taskSwipeArchiveBackground: const Color(0xFFE8900A),
    taskSwipeDeleteBackground: const Color(0xFFC0324F),
    taskSwipeActionBorder: Colors.white.withValues(alpha: 0.08),
    taskFilterSheetBackground: const Color(0xFF1C1B26),
    taskFilterChipSelectedText: const Color(0xFFA89EF0),
    taskFilterChipUnselectedText: const Color(0xFF8F8EA8),
    taskFilterChipSelectedBackground: const Color(0x337C6FEE),
    taskFilterChipUnselectedBackground: const Color(0xFF252434),
    taskFilterChipSelectedBorder: const Color(0xFF7C6FEE),
    taskFilterChipUnselectedBorder: Colors.white.withValues(alpha: 0.08),
  );

  static StarkonColors light = StarkonColors(
    bgPrimary: const Color(0xFFF6F5F2),
    bgSecondary: Colors.white,
    bgTertiary: const Color(0xFFECEAE6),
    bgOverlay: Colors.white,
    bgScrim: Colors.black.withValues(alpha: 0.3),
    surfaceDefault: Colors.white,
    surfaceRaised: const Color(0xFFF0F0F0),
    surfaceSunken: const Color(0xFFECEAE6),
    surfaceInverse: const Color(0xFF1A1A2E),
    textPrimary: const Color(0xFF1A1A2E),
    textSecondary: const Color(0xFF6B6A80),
    textTertiary: const Color(0xFFA8A7BE),
    textInverse: const Color(0xFFEEEDF6),
    textOnAccent: Colors.white,
    accentPrimary: const Color(0xFF5B52D4),
    accentPrimarySubtle: const Color(0xFF5B52D4).withValues(alpha: 0.10),
    accentPrimaryDim: const Color(0xFF4A3FA8),
    accentSecondary: const Color(0xFF00A88D),
    accentSecondarySubtle: const Color(0xFF00A88D).withValues(alpha: 0.08),
    accentTertiary: const Color(0xFFC88118),
    accentTertiarySubtle: const Color(0xFFC88118).withValues(alpha: 0.08),
    semanticSuccess: const Color(0xFF00A88D),
    semanticError: const Color(0xFFFF5E7D),
    semanticWarning: const Color(0xFFFFAA3B),
    semanticInfo: const Color(0xFF5EA5F0),
    semanticSuccessBg: const Color(0xFF00A88D).withValues(alpha: 0.10),
    semanticErrorBg: const Color(0xFFFF5E7D).withValues(alpha: 0.10),
    semanticWarningBg: const Color(0xFFFFAA3B).withValues(alpha: 0.10),
    borderDefault: Colors.black.withValues(alpha: 0.07),
    borderStrong: Colors.black.withValues(alpha: 0.14),
    borderAccent: const Color(0xFF5B52D4),
    taskSwipeArchiveBackground: const Color(0xFFD6840B),
    taskSwipeDeleteBackground: const Color(0xFFB94A61),
    taskSwipeActionBorder: Colors.black.withValues(alpha: 0.08),
    taskFilterSheetBackground: const Color(0xFFF3F1EC),
    taskFilterChipSelectedText: const Color(0xFF5B52D4),
    taskFilterChipUnselectedText: const Color(0xFF6B6A80),
    taskFilterChipSelectedBackground: const Color(0x1F5B52D4),
    taskFilterChipUnselectedBackground: const Color(0xFFEBEBEB),
    taskFilterChipSelectedBorder: const Color(0xFF5B52D4),
    taskFilterChipUnselectedBorder: Colors.black.withValues(alpha: 0.08),
  );
}

/// Spacing and radius tokens for the Starkon design system.
class StarkonSpacing extends ThemeExtension<StarkonSpacing> {
  const StarkonSpacing({
    required this.s1,
    required this.s2,
    required this.s3,
    required this.s4,
    required this.s5,
    required this.s6,
    required this.s8,
    required this.s10,
    required this.s12,
    required this.radiusXs,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusXl,
    required this.radius2xl,
    required this.radiusFull,
  });

  final double s1;
  final double s2;
  final double s3;
  final double s4;
  final double s5;
  final double s6;
  final double s8;
  final double s10;
  final double s12;

  final double radiusXs;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double radiusXl;
  final double radius2xl;
  final double radiusFull;

  @override
  StarkonSpacing copyWith({
    double? s1,
    double? s2,
    double? s3,
    double? s4,
    double? s5,
    double? s6,
    double? s8,
    double? s10,
    double? s12,
    double? radiusXs,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusXl,
    double? radius2xl,
    double? radiusFull,
  }) {
    return StarkonSpacing(
      s1: s1 ?? this.s1,
      s2: s2 ?? this.s2,
      s3: s3 ?? this.s3,
      s4: s4 ?? this.s4,
      s5: s5 ?? this.s5,
      s6: s6 ?? this.s6,
      s8: s8 ?? this.s8,
      s10: s10 ?? this.s10,
      s12: s12 ?? this.s12,
      radiusXs: radiusXs ?? this.radiusXs,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusXl: radiusXl ?? this.radiusXl,
      radius2xl: radius2xl ?? this.radius2xl,
      radiusFull: radiusFull ?? this.radiusFull,
    );
  }

  @override
  StarkonSpacing lerp(ThemeExtension<StarkonSpacing>? other, double t) {
    if (other is! StarkonSpacing) return this;
    return StarkonSpacing(
      s1: lerpDouble(s1, other.s1, t)!,
      s2: lerpDouble(s2, other.s2, t)!,
      s3: lerpDouble(s3, other.s3, t)!,
      s4: lerpDouble(s4, other.s4, t)!,
      s5: lerpDouble(s5, other.s5, t)!,
      s6: lerpDouble(s6, other.s6, t)!,
      s8: lerpDouble(s8, other.s8, t)!,
      s10: lerpDouble(s10, other.s10, t)!,
      s12: lerpDouble(s12, other.s12, t)!,
      radiusXs: lerpDouble(radiusXs, other.radiusXs, t)!,
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t)!,
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t)!,
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t)!,
      radiusXl: lerpDouble(radiusXl, other.radiusXl, t)!,
      radius2xl: lerpDouble(radius2xl, other.radius2xl, t)!,
      radiusFull: lerpDouble(radiusFull, other.radiusFull, t)!,
    );
  }

  double? lerpDouble(num? a, num? b, double t) {
    if (a == null && b == null) return null;
    final safeA = a ?? 0.0;
    final safeB = b ?? 0.0;
    return safeA + (safeB - safeA) * t;
  }

  static const StarkonSpacing standard = StarkonSpacing(
    s1: 4,
    s2: 8,
    s3: 12,
    s4: 16,
    s5: 20,
    s6: 24,
    s8: 32,
    s10: 40,
    s12: 48,
    radiusXs: 4,
    radiusSm: 8,
    radiusMd: 12,
    radiusLg: 16,
    radiusXl: 20,
    radius2xl: 28,
    radiusFull: 9999,
  );
}

extension StarkonThemeX on ThemeData {
  StarkonColors get tokens => extension<StarkonColors>()!;
  StarkonSpacing get spacing => extension<StarkonSpacing>()!;
}
