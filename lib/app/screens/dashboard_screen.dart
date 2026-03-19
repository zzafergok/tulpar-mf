import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_badge.dart';
import '../../shared/widgets/bento_card.dart';
import '../../shared/widgets/bento_grid.dart';
import '../router/app_routes.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BentoGrid(
      children: [
        // Hero Section
        BentoCard(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBadge(label: 'Production - v1.2.0'),
              const SizedBox(height: AppSpacing.lg),
              Text(
                localizations.dashboardHeroTitle,
                style: theme.textTheme.displaySmall,
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                localizations.dashboardHeroBody,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.xl),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  FilledButton(
                    onPressed: () => const SampleItemsRoute().go(context),
                    child: Text(localizations.overviewPrimaryCta),
                  ),
                  OutlinedButton(
                    onPressed: () => const SettingsRoute().go(context),
                    child: Text(localizations.overviewSecondaryCta),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Architecture & Features
        BentoGrid.rowTwoThirdsOneThird(
          height: 320,
          left: const _ArchitectureShowcaseCard(),
          right: const _RiverpodShowcaseCard(),
        ),

        // Utility Grid
        BentoGrid.rowHalfHalf(
          height: 180,
          left: const _InfoShowcaseCard(
            icon: Icons.extension_rounded,
            titleKey: _InfoShowcaseTitle.module,
          ),
          right: const _InfoShowcaseCard(
            icon: Icons.auto_awesome_rounded,
            titleKey: _InfoShowcaseTitle.tooling,
          ),
        ),

        const _InfoShowcaseCard(
          icon: Icons.security_rounded,
          titleKey: _InfoShowcaseTitle.security,
        ),
      ],
    );
  }
}

class _ArchitectureShowcaseCard extends StatelessWidget {
  const _ArchitectureShowcaseCard();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return BentoCard(
      title: 'Clean Architecture',
      subtitle: localizations.dashboardArchitectureSectionTitle,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.dashboardCoreLayerBody,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: Image.asset(
                'assets/design/dashboard_architecture.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Center(child: Icon(Icons.layers_rounded, size: 40)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RiverpodShowcaseCard extends StatelessWidget {
  const _RiverpodShowcaseCard();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return BentoCard(
      backgroundColor: Theme.of(context).colorScheme.primary,
      showBorder: false,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.waves_rounded, color: Colors.white, size: 28),
          const SizedBox(height: AppSpacing.xl),
          Text(
            localizations.dashboardFeatureCardTitle,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: Text(
              localizations.dashboardFeatureCardBody,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 4,
            ),
          ),
        ],
      ),
    );
  }
}

enum _InfoShowcaseTitle { module, tooling, security }

class _InfoShowcaseCard extends StatelessWidget {
  const _InfoShowcaseCard({required this.icon, required this.titleKey});

  final IconData icon;
  final _InfoShowcaseTitle titleKey;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final title = switch (titleKey) {
      _InfoShowcaseTitle.module => localizations.dashboardModuleTitle,
      _InfoShowcaseTitle.tooling => localizations.dashboardToolingTitle,
      _InfoShowcaseTitle.security => localizations.dashboardSecurityTitle,
    };
    final body = switch (titleKey) {
      _InfoShowcaseTitle.module => localizations.dashboardModuleBody,
      _InfoShowcaseTitle.tooling => localizations.dashboardToolingBody,
      _InfoShowcaseTitle.security => localizations.dashboardSecurityBody,
    };

    return BentoCard(
      title: title,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20),
          const SizedBox(height: 8),
          Text(
            body,
            style: Theme.of(context).textTheme.bodySmall,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
