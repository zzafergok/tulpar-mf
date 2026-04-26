import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../../../core/app_state/app_startup_controller.dart';
import '../../../../core/theme/design_tokens.dart';

typedef _OnboardingSlide = ({String title, String subtitle, IconData icon});

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final textTheme = theme.textTheme;
    final spacing = theme.spacing;
    final layout = theme.layout;
    final l10n = AppLocalizations.of(context)!;

    final onboardingData = <_OnboardingSlide>[
      (
        title: l10n.onboardingSlideOneTitle,
        subtitle: l10n.onboardingSlideOneDescription,
        icon: LucideIcons.wallet,
      ),
      (
        title: l10n.onboardingSlideTwoTitle,
        subtitle: l10n.onboardingSlideTwoDescription,
        icon: LucideIcons.chartPie,
      ),
      (
        title: l10n.onboardingSlideThreeTitle,
        subtitle: l10n.onboardingSlideThreeDescription,
        icon: LucideIcons.shieldCheck,
      ),
    ];

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: Stack(
        children: [
          Positioned(
            top: 200,
            left: -150,
            child: _GlowBlur(
              color: colors.accentPrimary.withValues(alpha: 0.1),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: layout.margin),
                    child: TextButton(
                      onPressed: _complete,
                      child: Text(
                        l10n.onboardingSkip.toUpperCase(),
                        style: (textTheme.labelLarge ?? const TextStyle())
                            .copyWith(
                              letterSpacing: 2,
                              color: colors.textSecondary,
                            ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: onboardingData.length,
                    onPageChanged: (index) =>
                        setState(() => _currentPage = index),
                    itemBuilder: (context, index) {
                      final data = onboardingData[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: layout.margin,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                spacing.radius2xl,
                              ),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(
                                  sigmaX: 10,
                                  sigmaY: 10,
                                ),
                                child: Container(
                                  width: 200,
                                  height: 200,
                                  decoration: BoxDecoration(
                                    color: colors.bgOverlay.withValues(
                                      alpha: 0.4,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      spacing.radius2xl,
                                    ),
                                    border: Border.all(
                                      color: colors.borderDefault.withValues(
                                        alpha: 0.3,
                                      ),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Center(
                                    child:
                                        Icon(
                                              data.icon,
                                              size: 80,
                                              color: colors.accentPrimary,
                                            )
                                            .animate(
                                              onPlay: (controller) =>
                                                  controller.repeat(),
                                            )
                                            .shimmer(
                                              duration: 2000.ms,
                                              color: colors.accentPrimarySubtle,
                                            ),
                                  ),
                                ),
                              ),
                            ).animate().scale(delay: 200.ms).fadeIn(),
                            Gap(spacing.s10),
                            Text(
                              data.title.toUpperCase(),
                              textAlign: TextAlign.center,
                              style: textTheme.headlineLarge?.copyWith(
                                letterSpacing: 2,
                                fontWeight: FontWeight.w900,
                              ),
                            ).animate().slideY(begin: 0.2, end: 0).fadeIn(),
                            Gap(spacing.s4),
                            Text(
                              data.subtitle,
                              textAlign: TextAlign.center,
                              style: textTheme.bodyLarge?.copyWith(
                                color: colors.textSecondary,
                                height: 1.6,
                              ),
                            ).animate().fadeIn(delay: 300.ms),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(layout.margin),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: List.generate(
                          onboardingData.length,
                          (index) => AnimatedContainer(
                            duration: 300.ms,
                            margin: const EdgeInsets.only(right: 8),
                            width: _currentPage == index ? 32 : 12,
                            height: 6,
                            decoration: BoxDecoration(
                              color: _currentPage == index
                                  ? colors.accentPrimary
                                  : colors.borderDefault.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(
                                spacing.radiusFull,
                              ),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (_currentPage == onboardingData.length - 1) {
                            _complete();
                          } else {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeOutCubic,
                            );
                          }
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            spacing.radius2xl,
                          ),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                            child: Container(
                              height: 64,
                              width: 64,
                              decoration: BoxDecoration(
                                color: colors.textPrimary,
                                borderRadius: BorderRadius.circular(
                                  spacing.radius2xl,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: colors.accentPrimary.withValues(
                                      alpha: 0.3,
                                    ),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Icon(
                                  _currentPage == onboardingData.length - 1
                                      ? LucideIcons.check
                                      : LucideIcons.arrowRight,
                                  color: colors.bgPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _complete() async {
    await ref.read(onboardingCompletionControllerProvider.notifier).complete();
  }
}

class _GlowBlur extends StatelessWidget {
  const _GlowBlur({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 450,
      height: 450,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
      ),
    );
  }
}
