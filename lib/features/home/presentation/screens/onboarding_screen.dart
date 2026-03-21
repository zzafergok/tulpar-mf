import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import '../../../../core/auth/auth_state_provider.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final slides = [
      OnboardingData(
        title: l10n.onboardingSlideOneTitle,
        description: l10n.onboardingSlideOneDescription,
        icon: Icons.auto_awesome_outlined,
      ),
      OnboardingData(
        title: l10n.onboardingSlideTwoTitle,
        description: l10n.onboardingSlideTwoDescription,
        icon: Icons.wb_sunny_outlined,
      ),
      OnboardingData(
        title: l10n.onboardingSlideThreeTitle,
        description: l10n.onboardingSlideThreeDescription,
        icon: Icons.rocket_launch_outlined,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: slides.length,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: spacing.s6),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Illustration Area (60% height placeholder)
                        Container(
                          height: MediaQuery.of(context).size.height * 0.45,
                          decoration: BoxDecoration(
                            color: tokens.accentPrimarySubtle,
                            borderRadius: BorderRadius.circular(
                              spacing.radius2xl,
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              slide.icon,
                              size: 120,
                              color: tokens.accentPrimary,
                            ),
                          ),
                        ),
                        SizedBox(height: spacing.s10),
                        Text(
                          slide.title,
                          style: theme.textTheme.headlineLarge,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: spacing.s4),
                        Text(
                          slide.description,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: tokens.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom Controls
            Padding(
              padding: EdgeInsets.all(spacing.s6),
              child: Column(
                children: [
                  // Dot Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(slides.length, (index) {
                      final isSelected = _currentIndex == index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: isSelected ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? tokens.accentPrimary
                              : tokens.borderStrong,
                          borderRadius: BorderRadius.circular(
                            spacing.radiusFull,
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: spacing.s8),

                  // Primary Action
                  Row(
                    children: [
                      if (_currentIndex < slides.length - 1)
                        Expanded(
                          child: AppButton.ghost(
                            onPressed: () {
                              _pageController.animateToPage(
                                slides.length - 1,
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Text(l10n.onboardingSkip),
                          ),
                        ),

                      Expanded(
                        flex: _currentIndex == slides.length - 1 ? 1 : 2,
                        child: AppButton.primary(
                          onPressed: () {
                            if (_currentIndex < slides.length - 1) {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              // Auth durumunu 'authenticated' yapıyoruz.
                              // GoRouter refreshListenable sayesinde otomatik Home'a yönlendirecek.
                              ref.read(authStateProvider.notifier).login();
                            }
                          },
                          child: Text(
                            _currentIndex == slides.length - 1
                                ? l10n.onboardingGetStarted
                                : l10n.onboardingNext,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingData {
  const OnboardingData({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}
