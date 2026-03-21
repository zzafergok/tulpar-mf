import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.s8),
          child: Column(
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
                child: const Icon(
                  Icons.layers_outlined,
                  color: Colors.white,
                  size: 36,
                ),
              ),

              SizedBox(height: spacing.s10),

              Text(
                l10n.authTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: spacing.s2),
              Text(
                l10n.authSubtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: tokens.textSecondary,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              const Spacer(flex: 3),

              // Social Buttons (Vertical Stack for more prominence)
              AppButton.secondary(
                onPressed: () => context.go(RoutePaths.home),
                isFullWidth: true,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.g_mobiledata, size: 32),
                    SizedBox(width: spacing.s3),
                    Text(l10n.authContinueWithGoogle),
                  ],
                ),
              ),
              SizedBox(height: spacing.s4),
              AppButton.secondary(
                onPressed: () => context.go(RoutePaths.home),
                isFullWidth: true,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.apple, size: 24),
                    SizedBox(width: spacing.s3),
                    Text(l10n.authContinueWithApple),
                  ],
                ),
              ),

              SizedBox(height: spacing.s12),

              // Privacy Info
              Text(
                l10n.authTermsNotice,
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
