import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../../../core/auth/auth_providers.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/localization/locale_selection_sheet.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/theme_mode_controller.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final textTheme = theme.textTheme;
    final spacing = theme.spacing;
    final layout = theme.layout;
    final l10n = AppLocalizations.of(context)!;
    final authController = ref.watch(authControllerProvider);
    final activeAuthMethod = ref.watch(activeAuthMethodProvider);
    final currentLocale = ref.watch(localeControllerProvider);
    final currentLocaleOption = AppLocaleSupport.optionFor(currentLocale);
    final themeMode = ref.watch(themeModeControllerProvider);
    final isDarkTheme =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            Theme.of(context).brightness == Brightness.dark);

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: Stack(
        children: [
          Positioned(
            bottom: -50,
            right: -100,
            child: _GlowBlur(
              color: colors.accentPrimary.withValues(alpha: 0.1),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(layout.margin),
              child: Stack(
                children: [
                  Column(
                    children: [
                      const Spacer(flex: 2),
                      _GlassLogo(spacing: spacing, colors: colors),
                      Gap(spacing.s8),
                      Text(
                        l10n.appTitle.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: textTheme.displayLarge?.copyWith(
                          letterSpacing: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ).animate().fadeIn().slideY(begin: 0.2, end: 0),
                      Gap(spacing.s4),
                      Text(
                        l10n.authSubtitle,
                        textAlign: TextAlign.center,
                        style: textTheme.bodyLarge?.copyWith(
                          color: colors.textSecondary,
                          height: 1.5,
                          letterSpacing: 1,
                        ),
                      ).animate().fadeIn(delay: 200.ms),
                      const Spacer(flex: 3),
                      if (authController.hasError)
                        Padding(
                          padding: EdgeInsets.only(bottom: spacing.s4),
                          child: Text(
                            authController.error.toString(),
                            textAlign: TextAlign.center,
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.semanticError,
                            ),
                          ),
                        ).animate().shake(),
                      Column(
                            children: [
                              _SocialSignInButton(
                                isLoading:
                                    authController.isLoading &&
                                    activeAuthMethod == AuthMethod.apple,
                                onPressed: () => ref
                                    .read(authControllerProvider.notifier)
                                    .signInWithApple(),
                                label: l10n.authContinueWithApple,
                                icon: Icons.apple,
                              ),
                              Gap(spacing.s4),
                              _SocialSignInButton(
                                isLoading:
                                    authController.isLoading &&
                                    activeAuthMethod == AuthMethod.google,
                                onPressed: () => ref
                                    .read(authControllerProvider.notifier)
                                    .signInWithGoogle(),
                                label: l10n.authContinueWithGoogle,
                                icon: Icons.login_rounded,
                                isSecondary: true,
                              ),
                            ],
                          )
                          .animate()
                          .fadeIn(delay: 400.ms)
                          .slideY(begin: 0.1, end: 0),
                      Gap(spacing.s4),
                      Text(
                        l10n.authTermsNotice,
                        textAlign: TextAlign.center,
                        style: textTheme.labelSmall?.copyWith(
                          color: colors.textTertiary,
                          height: 1.4,
                        ),
                      ),
                      Gap(spacing.s10),
                    ],
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: _LoginQuickPreferences(
                      colors: colors,
                      spacing: spacing,
                      textTheme: textTheme,
                      localeFlag: currentLocaleOption.flagEmoji,
                      localeCode: currentLocale.languageCode.toUpperCase(),
                      isDarkTheme: isDarkTheme,
                      onLocalePressed: () => showLocaleSelectionSheet(
                        context: context,
                        ref: ref,
                        currentLocale: currentLocale,
                      ),
                      onThemeChanged: (value) => ref
                          .read(themeModeControllerProvider.notifier)
                          .update(value ? ThemeMode.dark : ThemeMode.light),
                    ),
                  ).animate().fadeIn(delay: 150.ms).slideY(begin: -0.2, end: 0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginQuickPreferences extends StatelessWidget {
  const _LoginQuickPreferences({
    required this.colors,
    required this.spacing,
    required this.textTheme,
    required this.localeFlag,
    required this.localeCode,
    required this.isDarkTheme,
    required this.onLocalePressed,
    required this.onThemeChanged,
  });

  final AppColors colors;
  final AppSpacingTheme spacing;
  final TextTheme textTheme;
  final String localeFlag;
  final String localeCode;
  final bool isDarkTheme;
  final VoidCallback onLocalePressed;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _LoginThemeToggle(value: isDarkTheme, onChanged: onThemeChanged),
        Gap(spacing.s4),
        _LoginPillButton(
          onPressed: onLocalePressed,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(localeFlag, style: const TextStyle(fontSize: 16)),
              Gap(spacing.s1),
              Text(
                localeCode,
                style: textTheme.labelLarge?.copyWith(
                  color: colors.textPrimary,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Gap(spacing.s1),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                color: colors.textSecondary,
                size: 18,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LoginThemeToggle extends StatelessWidget {
  const _LoginThemeToggle({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;
    final spacing = Theme.of(context).spacing;

    return Semantics(
      label: AppLocalizations.of(context)!.themeSectionTitle,
      button: true,
      toggled: value,
      onTap: () => onChanged(!value),
      child: GestureDetector(
        onTap: () => onChanged(!value),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(spacing.radiusFull),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: AnimatedContainer(
              duration: 220.ms,
              curve: Curves.easeOutCubic,
              width: 84,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                color: colors.bgOverlay.withValues(alpha: 0.42),
                borderRadius: BorderRadius.circular(spacing.radiusFull),
                border: Border.all(
                  color: colors.borderDefault.withValues(alpha: 0.28),
                ),
              ),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Icon(
                        Icons.light_mode_rounded,
                        size: 16,
                        color: value
                            ? colors.textTertiary
                            : colors.textSecondary,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Icon(
                        Icons.dark_mode_rounded,
                        size: 16,
                        color: value
                            ? colors.textSecondary
                            : colors.textTertiary,
                      ),
                    ),
                  ),
                  AnimatedAlign(
                    duration: 220.ms,
                    curve: Curves.easeOutCubic,
                    alignment: value
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      width: 34,
                      height: 32,
                      decoration: BoxDecoration(
                        color: value
                            ? colors.accentPrimary
                            : colors.textPrimary,
                        borderRadius: BorderRadius.circular(spacing.radiusFull),
                        boxShadow: [
                          BoxShadow(
                            color: colors.shadow.withValues(alpha: 0.18),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        value
                            ? Icons.dark_mode_rounded
                            : Icons.light_mode_rounded,
                        size: 16,
                        color: value ? colors.textOnAccent : colors.bgPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginPillButton extends StatelessWidget {
  const _LoginPillButton({required this.onPressed, required this.child});

  final VoidCallback onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;
    final spacing = Theme.of(context).spacing;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        onTap: onPressed,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(spacing.radiusFull),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              height: 40,
              padding: EdgeInsets.symmetric(horizontal: spacing.s3),
              decoration: BoxDecoration(
                color: colors.bgOverlay.withValues(alpha: 0.42),
                borderRadius: BorderRadius.circular(spacing.radiusFull),
                border: Border.all(
                  color: colors.borderDefault.withValues(alpha: 0.28),
                ),
              ),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassLogo extends StatelessWidget {
  const _GlassLogo({required this.spacing, required this.colors});

  final AppSpacingTheme spacing;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(spacing.radius2xl),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: colors.bgOverlay.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(spacing.radius2xl),
            border: Border.all(
              color: colors.borderDefault.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Center(
            child: Icon(
              Icons.account_balance_wallet_rounded,
              color: colors.accentPrimary,
              size: 32,
            ),
          ),
        ),
      ),
    ).animate().scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutBack);
  }
}

class _SocialSignInButton extends StatelessWidget {
  const _SocialSignInButton({
    required this.isLoading,
    required this.onPressed,
    required this.label,
    required this.icon,
    this.isSecondary = false,
  });

  final bool isLoading;
  final VoidCallback onPressed;
  final String label;
  final IconData icon;
  final bool isSecondary;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;
    final textTheme = Theme.of(context).textTheme;
    final spacing = Theme.of(context).spacing;

    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(spacing.radius2xl),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 64,
            width: double.infinity,
            decoration: BoxDecoration(
              color: isSecondary
                  ? colors.bgOverlay.withValues(alpha: 0.4)
                  : colors.textPrimary,
              borderRadius: BorderRadius.circular(spacing.radius2xl),
              border: Border.all(
                color: isSecondary
                    ? colors.borderDefault.withValues(alpha: 0.3)
                    : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: isLoading
                ? Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: isSecondary
                            ? colors.textPrimary
                            : colors.bgPrimary,
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icon,
                        color: isSecondary
                            ? colors.textPrimary
                            : colors.bgPrimary,
                        size: 20,
                      ),
                      Gap(spacing.s3),
                      Text(
                        label.toUpperCase(),
                        style: (textTheme.labelLarge ?? const TextStyle())
                            .copyWith(
                              color: isSecondary
                                  ? colors.textPrimary
                                  : colors.bgPrimary,
                              letterSpacing: 1.5,
                            ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _GlowBlur extends StatelessWidget {
  const _GlowBlur({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 400,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
      ),
    );
  }
}
