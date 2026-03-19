import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../shared/widgets/atomic_components/starkon_button.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.s8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              
              // Logo
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: tokens.accentPrimary,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: tokens.accentPrimary.withValues(alpha: 0.3),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(Icons.layers_outlined, color: Colors.white, size: 36),
              ),
              
              SizedBox(height: spacing.s10),
              
              Text(
                'Welcome to Starkon',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: spacing.s2),
              Text(
                'Sign in to sync your progress across\nall your devices seamlessly.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: tokens.textSecondary,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              
              const Spacer(flex: 3),
              
              // Social Buttons (Vertical Stack for more prominence)
              StarkonButton.secondary(
                onPressed: () => context.go(RoutePaths.home),
                isFullWidth: true,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.g_mobiledata, size: 32),
                    SizedBox(width: spacing.s3),
                    const Text('Continue with Google'),
                  ],
                ),
              ),
              SizedBox(height: spacing.s4),
              StarkonButton.secondary(
                onPressed: () => context.go(RoutePaths.home),
                isFullWidth: true,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.apple, size: 24),
                    SizedBox(width: spacing.s3),
                    const Text('Continue with Apple'),
                  ],
                ),
              ),
              
              SizedBox(height: spacing.s12),
              
              // Privacy Info
              Text(
                'By continuing, you agree to our\nTerms of Service and Privacy Policy',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: tokens.textTertiary,
                  fontSize: 10,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
