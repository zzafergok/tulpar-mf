import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<OnboardingData> _slides = [
    const OnboardingData(
      title: 'Precision in Every Detail',
      description:
          'Experience a world-class interface designed for the speed of 2026.',
      icon: Icons.auto_awesome_outlined,
    ),
    const OnboardingData(
      title: 'Warmth Meets Technology',
      description:
          'A human-centric design language that breathes freely on your screen.',
      icon: Icons.wb_sunny_outlined,
    ),
    const OnboardingData(
      title: 'Ready to Begin?',
      description:
          'Join thousands of users who redefined their mobile experience.',
      icon: Icons.rocket_launch_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                itemBuilder: (context, index) {
                  final slide = _slides[index];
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
                    children: List.generate(_slides.length, (index) {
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
                      if (_currentIndex < _slides.length - 1)
                        Expanded(
                          child: AppButton.ghost(
                            onPressed: () {
                              _pageController.animateToPage(
                                _slides.length - 1,
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: const Text('Skip'),
                          ),
                        ),

                      Expanded(
                        flex: _currentIndex == _slides.length - 1 ? 1 : 2,
                        child: AppButton.primary(
                          onPressed: () {
                            if (_currentIndex < _slides.length - 1) {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              context.go(RoutePaths.auth);
                            }
                          },
                          child: Text(
                            _currentIndex == _slides.length - 1
                                ? 'Get Started'
                                : 'Next',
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
