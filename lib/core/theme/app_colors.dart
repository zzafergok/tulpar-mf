import 'package:flutter/material.dart';

/// Uygulamanın tüm semantic renk token'larını tek merkezde toplar.
///
/// Bu yapı primitive, compound, navigation ve feedback widget'larının
/// tamamında kullanılır. Light/dark tema farkı widget içinde koşul ile değil,
/// bu extension'ın ilgili tema örneği üzerinden çözülür.
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    // --- Backgrounds ---
    required this.bgPrimary,
    required this.bgSecondary,
    required this.bgTertiary,
    required this.bgOverlay,
    required this.bgScrim,

    // --- Surfaces ---
    required this.surfaceDefault,
    required this.surfaceRaised,
    required this.surfaceSunken,
    required this.surfaceInverse,

    // --- Text ---
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textInverse,
    required this.textOnAccent,

    // --- Accent ---
    required this.accentPrimary,
    required this.accentPrimarySubtle,
    required this.accentPrimaryDim,
    required this.accentSecondary,
    required this.accentSecondarySubtle,
    required this.accentTertiary,
    required this.accentTertiarySubtle,

    // --- Semantic ---
    required this.semanticSuccess,
    required this.semanticError,
    required this.semanticWarning,
    required this.semanticInfo,
    required this.semanticSuccessBg,
    required this.semanticErrorBg,
    required this.semanticWarningBg,

    // --- Borders & Dividers ---
    required this.borderDefault,
    required this.borderStrong,
    required this.borderAccent,
    required this.divider,

    // --- Badges & Shadows ---
    required this.badgeNeutral,
    required this.badgeNeutralBackground,
    required this.shadow,

    // --- Action and Selection UI ---
    required this.actionSwipeArchiveBackground,
    required this.actionSwipeDeleteBackground,
    required this.actionSwipeActionBorder,
    required this.selectionSheetBackground,
    required this.selectionChipSelectedText,
    required this.selectionChipUnselectedText,
    required this.selectionChipSelectedBackground,
    required this.selectionChipUnselectedBackground,
    required this.selectionChipSelectedBorder,
    required this.selectionChipUnselectedBorder,
  });

  // --- Backgrounds ---
  final Color bgPrimary;
  final Color bgSecondary;
  final Color bgTertiary;
  final Color bgOverlay;
  final Color bgScrim;

  // --- Surfaces ---
  final Color surfaceDefault;
  final Color surfaceRaised;
  final Color surfaceSunken;
  final Color surfaceInverse;

  // --- Text ---
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textInverse;
  final Color textOnAccent;

  // --- Accent ---
  final Color accentPrimary;
  final Color accentPrimarySubtle;
  final Color accentPrimaryDim;
  final Color accentSecondary;
  final Color accentSecondarySubtle;
  final Color accentTertiary;
  final Color accentTertiarySubtle;

  // --- Semantic ---
  final Color semanticSuccess;
  final Color semanticError;
  final Color semanticWarning;
  final Color semanticInfo;
  final Color semanticSuccessBg;
  final Color semanticErrorBg;
  final Color semanticWarningBg;

  // --- Borders & Dividers ---
  final Color borderDefault;
  final Color borderStrong;
  final Color borderAccent;
  final Color divider;

  // --- Badges & Shadows ---
  final Color badgeNeutral;
  final Color badgeNeutralBackground;
  final Color shadow;

  // --- Action and Selection UI ---
  final Color actionSwipeArchiveBackground;
  final Color actionSwipeDeleteBackground;
  final Color actionSwipeActionBorder;
  final Color selectionSheetBackground;
  final Color selectionChipSelectedText;
  final Color selectionChipUnselectedText;
  final Color selectionChipSelectedBackground;
  final Color selectionChipUnselectedBackground;
  final Color selectionChipSelectedBorder;
  final Color selectionChipUnselectedBorder;

  static final AppColors light = AppColors(
    // --- Backgrounds ---
    bgPrimary: const Color(0xFFF6F5F2),
    bgSecondary: Colors.white,
    bgTertiary: const Color(0xFFECEAE6),
    bgOverlay: Colors.white,
    bgScrim: Colors.black.withValues(alpha: 0.30),

    // --- Surfaces ---
    surfaceDefault: Colors.white,
    surfaceRaised: const Color(0xFFF0F0F0),
    surfaceSunken: const Color(0xFFECEAE6),
    surfaceInverse: const Color(0xFF1A1A2E),

    // --- Text ---
    textPrimary: const Color(0xFF1A1A2E),
    textSecondary: const Color(0xFF6B6A80),
    textTertiary: const Color(0xFFA8A7BE),
    textInverse: const Color(0xFFEEEDF6),
    textOnAccent: Colors.white,

    // --- Accent ---
    accentPrimary: const Color(0xFF5B52D4),
    accentPrimarySubtle: const Color(0xFF5B52D4).withValues(alpha: 0.10),
    accentPrimaryDim: const Color(0xFF4A3FA8),
    accentSecondary: const Color(0xFF00A88D),
    accentSecondarySubtle: const Color(0xFF00A88D).withValues(alpha: 0.08),
    accentTertiary: const Color(0xFFC88118),
    accentTertiarySubtle: const Color(0xFFC88118).withValues(alpha: 0.08),

    // --- Semantic ---
    semanticSuccess: const Color(0xFF00A88D),
    semanticError: const Color(0xFFFF5E7D),
    semanticWarning: const Color(0xFFFFAA3B),
    semanticInfo: const Color(0xFF5EA5F0),
    semanticSuccessBg: const Color(0xFF00A88D).withValues(alpha: 0.10),
    semanticErrorBg: const Color(0xFFFF5E7D).withValues(alpha: 0.10),
    semanticWarningBg: const Color(0xFFFFAA3B).withValues(alpha: 0.10),

    // --- Borders & Dividers ---
    borderDefault: Colors.black.withValues(alpha: 0.07),
    borderStrong: Colors.black.withValues(alpha: 0.14),
    borderAccent: const Color(0xFF5B52D4),
    divider: Colors.black.withValues(alpha: 0.08),

    // --- Badges & Shadows ---
    badgeNeutral: const Color(0xFF6B6A80),
    badgeNeutralBackground: const Color(0xFFEDEAE7),
    shadow: Colors.black.withValues(alpha: 0.12),

    // --- Action and Selection UI ---
    actionSwipeArchiveBackground: const Color(0xFFD6840B),
    actionSwipeDeleteBackground: const Color(0xFFB94A61),
    actionSwipeActionBorder: Colors.black.withValues(alpha: 0.08),
    selectionSheetBackground: const Color(0xFFF3F1EC),
    selectionChipSelectedText: const Color(0xFF5B52D4),
    selectionChipUnselectedText: const Color(0xFF6B6A80),
    selectionChipSelectedBackground: const Color(0x1F5B52D4),
    selectionChipUnselectedBackground: const Color(0xFFEBEBEB),
    selectionChipSelectedBorder: const Color(0xFF5B52D4),
    selectionChipUnselectedBorder: Colors.black.withValues(alpha: 0.08),
  );

  static final AppColors dark = AppColors(
    // --- Backgrounds ---
    bgPrimary: const Color(0xFF0D0D12),
    bgSecondary: const Color(0xFF15151E),
    bgTertiary: const Color(0xFF1E1E2C),
    bgOverlay: const Color(0xFF1A1A28),
    bgScrim: Colors.black.withValues(alpha: 0.60),

    // --- Surfaces ---
    surfaceDefault: const Color(0xFF1C1C27),
    surfaceRaised: const Color(0xFF242434),
    surfaceSunken: const Color(0xFF0A0A0F),
    surfaceInverse: const Color(0xFFF0EFF8),

    // --- Text ---
    textPrimary: const Color(0xFFEEEDF6),
    textSecondary: const Color(0xFF9B9AB0),
    textTertiary: const Color(0xFF6B6A80),
    textInverse: const Color(0xFF1A1A2E),
    textOnAccent: Colors.white,

    // --- Accent ---
    accentPrimary: const Color(0xFFC6BFFF),
    accentPrimarySubtle: const Color(0xFFC6BFFF).withValues(alpha: 0.15),
    accentPrimaryDim: const Color(0xFF412FB0),
    accentSecondary: const Color(0xFF41E4C0),
    accentSecondarySubtle: const Color(0xFF41E4C0).withValues(alpha: 0.12),
    accentTertiary: const Color(0xFFFFB961),
    accentTertiarySubtle: const Color(0xFFFFB961).withValues(alpha: 0.12),

    // --- Semantic ---
    semanticSuccess: const Color(0xFF41E4C0),
    semanticError: const Color(0xFFFF5E7D),
    semanticWarning: const Color(0xFFFFAA3B),
    semanticInfo: const Color(0xFF5EA5F0),
    semanticSuccessBg: const Color(0xFF22D3A5).withValues(alpha: 0.12),
    semanticErrorBg: const Color(0xFFFF5E7D).withValues(alpha: 0.12),
    semanticWarningBg: const Color(0xFFFFAA3B).withValues(alpha: 0.12),

    // --- Borders & Dividers ---
    borderDefault: Colors.white.withValues(alpha: 0.07),
    borderStrong: Colors.white.withValues(alpha: 0.14),
    borderAccent: const Color(0xFF7C6FEE),
    divider: Colors.white.withValues(alpha: 0.08),

    // --- Badges & Shadows ---
    badgeNeutral: const Color(0xFF9B9AB0),
    badgeNeutralBackground: const Color(0xFF242434),
    shadow: Colors.black.withValues(alpha: 0.30),

    // --- Action and Selection UI ---
    actionSwipeArchiveBackground: const Color(0xFFE8900A),
    actionSwipeDeleteBackground: const Color(0xFFC0324F),
    actionSwipeActionBorder: Colors.white.withValues(alpha: 0.08),
    selectionSheetBackground: const Color(0xFF1C1B26),
    selectionChipSelectedText: const Color(0xFFA89EF0),
    selectionChipUnselectedText: const Color(0xFF8F8EA8),
    selectionChipSelectedBackground: const Color(0x337C6FEE),
    selectionChipUnselectedBackground: const Color(0xFF252434),
    selectionChipSelectedBorder: const Color(0xFF7C6FEE),
    selectionChipUnselectedBorder: Colors.white.withValues(alpha: 0.08),
  );

  @override
  AppColors copyWith({
    // --- Backgrounds ---
    Color? bgPrimary,
    Color? bgSecondary,
    Color? bgTertiary,
    Color? bgOverlay,
    Color? bgScrim,

    // --- Surfaces ---
    Color? surfaceDefault,
    Color? surfaceRaised,
    Color? surfaceSunken,
    Color? surfaceInverse,

    // --- Text ---
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textInverse,
    Color? textOnAccent,

    // --- Accent ---
    Color? accentPrimary,
    Color? accentPrimarySubtle,
    Color? accentPrimaryDim,
    Color? accentSecondary,
    Color? accentSecondarySubtle,
    Color? accentTertiary,
    Color? accentTertiarySubtle,

    // --- Semantic ---
    Color? semanticSuccess,
    Color? semanticError,
    Color? semanticWarning,
    Color? semanticInfo,
    Color? semanticSuccessBg,
    Color? semanticErrorBg,
    Color? semanticWarningBg,

    // --- Borders & Dividers ---
    Color? borderDefault,
    Color? borderStrong,
    Color? borderAccent,
    Color? divider,

    // --- Badges & Shadows ---
    Color? badgeNeutral,
    Color? badgeNeutralBackground,
    Color? shadow,

    // --- Action and Selection UI ---
    Color? actionSwipeArchiveBackground,
    Color? actionSwipeDeleteBackground,
    Color? actionSwipeActionBorder,
    Color? selectionSheetBackground,
    Color? selectionChipSelectedText,
    Color? selectionChipUnselectedText,
    Color? selectionChipSelectedBackground,
    Color? selectionChipUnselectedBackground,
    Color? selectionChipSelectedBorder,
    Color? selectionChipUnselectedBorder,
  }) {
    return AppColors(
      // --- Backgrounds ---
      bgPrimary: bgPrimary ?? this.bgPrimary,
      bgSecondary: bgSecondary ?? this.bgSecondary,
      bgTertiary: bgTertiary ?? this.bgTertiary,
      bgOverlay: bgOverlay ?? this.bgOverlay,
      bgScrim: bgScrim ?? this.bgScrim,

      // --- Surfaces ---
      surfaceDefault: surfaceDefault ?? this.surfaceDefault,
      surfaceRaised: surfaceRaised ?? this.surfaceRaised,
      surfaceSunken: surfaceSunken ?? this.surfaceSunken,
      surfaceInverse: surfaceInverse ?? this.surfaceInverse,

      // --- Text ---
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textInverse: textInverse ?? this.textInverse,
      textOnAccent: textOnAccent ?? this.textOnAccent,

      // --- Accent ---
      accentPrimary: accentPrimary ?? this.accentPrimary,
      accentPrimarySubtle: accentPrimarySubtle ?? this.accentPrimarySubtle,
      accentPrimaryDim: accentPrimaryDim ?? this.accentPrimaryDim,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      accentSecondarySubtle:
          accentSecondarySubtle ?? this.accentSecondarySubtle,
      accentTertiary: accentTertiary ?? this.accentTertiary,
      accentTertiarySubtle: accentTertiarySubtle ?? this.accentTertiarySubtle,

      // --- Semantic ---
      semanticSuccess: semanticSuccess ?? this.semanticSuccess,
      semanticError: semanticError ?? this.semanticError,
      semanticWarning: semanticWarning ?? this.semanticWarning,
      semanticInfo: semanticInfo ?? this.semanticInfo,
      semanticSuccessBg: semanticSuccessBg ?? this.semanticSuccessBg,
      semanticErrorBg: semanticErrorBg ?? this.semanticErrorBg,
      semanticWarningBg: semanticWarningBg ?? this.semanticWarningBg,

      // --- Borders & Dividers ---
      borderDefault: borderDefault ?? this.borderDefault,
      borderStrong: borderStrong ?? this.borderStrong,
      borderAccent: borderAccent ?? this.borderAccent,
      divider: divider ?? this.divider,

      // --- Badges & Shadows ---
      badgeNeutral: badgeNeutral ?? this.badgeNeutral,
      badgeNeutralBackground:
          badgeNeutralBackground ?? this.badgeNeutralBackground,
      shadow: shadow ?? this.shadow,

      // --- Action and Selection UI ---
      actionSwipeArchiveBackground:
          actionSwipeArchiveBackground ?? this.actionSwipeArchiveBackground,
      actionSwipeDeleteBackground:
          actionSwipeDeleteBackground ?? this.actionSwipeDeleteBackground,
      actionSwipeActionBorder:
          actionSwipeActionBorder ?? this.actionSwipeActionBorder,
      selectionSheetBackground:
          selectionSheetBackground ?? this.selectionSheetBackground,
      selectionChipSelectedText:
          selectionChipSelectedText ?? this.selectionChipSelectedText,
      selectionChipUnselectedText:
          selectionChipUnselectedText ?? this.selectionChipUnselectedText,
      selectionChipSelectedBackground:
          selectionChipSelectedBackground ??
          this.selectionChipSelectedBackground,
      selectionChipUnselectedBackground:
          selectionChipUnselectedBackground ??
          this.selectionChipUnselectedBackground,
      selectionChipSelectedBorder:
          selectionChipSelectedBorder ?? this.selectionChipSelectedBorder,
      selectionChipUnselectedBorder:
          selectionChipUnselectedBorder ?? this.selectionChipUnselectedBorder,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;

    return AppColors(
      // --- Backgrounds ---
      bgPrimary: Color.lerp(bgPrimary, other.bgPrimary, t)!,
      bgSecondary: Color.lerp(bgSecondary, other.bgSecondary, t)!,
      bgTertiary: Color.lerp(bgTertiary, other.bgTertiary, t)!,
      bgOverlay: Color.lerp(bgOverlay, other.bgOverlay, t)!,
      bgScrim: Color.lerp(bgScrim, other.bgScrim, t)!,

      // --- Surfaces ---
      surfaceDefault: Color.lerp(surfaceDefault, other.surfaceDefault, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      surfaceSunken: Color.lerp(surfaceSunken, other.surfaceSunken, t)!,
      surfaceInverse: Color.lerp(surfaceInverse, other.surfaceInverse, t)!,

      // --- Text ---
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      textInverse: Color.lerp(textInverse, other.textInverse, t)!,
      textOnAccent: Color.lerp(textOnAccent, other.textOnAccent, t)!,

      // --- Accent ---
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

      // --- Semantic ---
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

      // --- Borders & Dividers ---
      borderDefault: Color.lerp(borderDefault, other.borderDefault, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      borderAccent: Color.lerp(borderAccent, other.borderAccent, t)!,
      divider: Color.lerp(divider, other.divider, t)!,

      // --- Badges & Shadows ---
      badgeNeutral: Color.lerp(badgeNeutral, other.badgeNeutral, t)!,
      badgeNeutralBackground: Color.lerp(
        badgeNeutralBackground,
        other.badgeNeutralBackground,
        t,
      )!,
      shadow: Color.lerp(shadow, other.shadow, t)!,

      // --- Action and Selection UI ---
      actionSwipeArchiveBackground: Color.lerp(
        actionSwipeArchiveBackground,
        other.actionSwipeArchiveBackground,
        t,
      )!,
      actionSwipeDeleteBackground: Color.lerp(
        actionSwipeDeleteBackground,
        other.actionSwipeDeleteBackground,
        t,
      )!,
      actionSwipeActionBorder: Color.lerp(
        actionSwipeActionBorder,
        other.actionSwipeActionBorder,
        t,
      )!,
      selectionSheetBackground: Color.lerp(
        selectionSheetBackground,
        other.selectionSheetBackground,
        t,
      )!,
      selectionChipSelectedText: Color.lerp(
        selectionChipSelectedText,
        other.selectionChipSelectedText,
        t,
      )!,
      selectionChipUnselectedText: Color.lerp(
        selectionChipUnselectedText,
        other.selectionChipUnselectedText,
        t,
      )!,
      selectionChipSelectedBackground: Color.lerp(
        selectionChipSelectedBackground,
        other.selectionChipSelectedBackground,
        t,
      )!,
      selectionChipUnselectedBackground: Color.lerp(
        selectionChipUnselectedBackground,
        other.selectionChipUnselectedBackground,
        t,
      )!,
      selectionChipSelectedBorder: Color.lerp(
        selectionChipSelectedBorder,
        other.selectionChipSelectedBorder,
        t,
      )!,
      selectionChipUnselectedBorder: Color.lerp(
        selectionChipUnselectedBorder,
        other.selectionChipUnselectedBorder,
        t,
      )!,
    );
  }
}

extension AppThemeColorX on ThemeData {
  AppColors get colors =>
      extension<AppColors>() ??
      (brightness == Brightness.dark ? AppColors.dark : AppColors.light);

  AppColors get tokens => colors;
}
