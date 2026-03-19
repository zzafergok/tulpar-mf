import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../core/config/app_config.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_section_card.dart';
import '../router/app_routes.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = AppLocalizations.of(context)!;
    final config = ref.watch(appConfigProvider);
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
      children: [
        const SizedBox(height: AppSpacing.md),
        const Align(
          alignment: Alignment.centerLeft,
          child: AppBadge(label: 'Production - v1.2.0'),
        ),
        const SizedBox(height: AppSpacing.lg),
        LayoutBuilder(
          builder: (context, constraints) {
            final twoColumnHero = constraints.maxWidth >= 960;

            final heroCopy = Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localizations.dashboardHeroTitle,
                    style: theme.textTheme.displaySmall,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Text(
                      localizations.dashboardHeroBody,
                      style: theme.textTheme.bodyLarge,
                    ),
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
            );

            final heroStat = SizedBox(
              width: twoColumnHero ? 220 : double.infinity,
              child: AppSectionCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '99.9%',
                      style: theme.textTheme.headlineLarge?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      localizations.dashboardHeroStatLabel,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            );

            if (twoColumnHero) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  heroCopy,
                  const SizedBox(width: AppSpacing.xl),
                  heroStat,
                ],
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                heroCopy,
                const SizedBox(height: AppSpacing.lg),
                heroStat,
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.xxl),
        LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < 900;

            if (compact) {
              return Column(
                children: const [
                  _ArchitectureShowcaseCard(),
                  SizedBox(height: AppSpacing.md),
                  _RiverpodShowcaseCard(),
                  SizedBox(height: AppSpacing.md),
                  _InfoShowcaseCard(
                    icon: Icons.extension_rounded,
                    titleKey: _InfoShowcaseTitle.module,
                  ),
                  SizedBox(height: AppSpacing.md),
                  _InfoShowcaseCard(
                    icon: Icons.auto_awesome_rounded,
                    titleKey: _InfoShowcaseTitle.tooling,
                  ),
                  SizedBox(height: AppSpacing.md),
                  _InfoShowcaseCard(
                    icon: Icons.security_rounded,
                    titleKey: _InfoShowcaseTitle.security,
                  ),
                ],
              );
            }

            return Column(
              children: const [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 8, child: _ArchitectureShowcaseCard()),
                    SizedBox(width: AppSpacing.md),
                    Expanded(flex: 4, child: _RiverpodShowcaseCard()),
                  ],
                ),
                SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: _InfoShowcaseCard(
                        icon: Icons.extension_rounded,
                        titleKey: _InfoShowcaseTitle.module,
                      ),
                    ),
                    SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: _InfoShowcaseCard(
                        icon: Icons.auto_awesome_rounded,
                        titleKey: _InfoShowcaseTitle.tooling,
                      ),
                    ),
                    SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: _InfoShowcaseCard(
                        icon: Icons.security_rounded,
                        titleKey: _InfoShowcaseTitle.security,
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.xxl),
        LayoutBuilder(
          builder: (context, constraints) {
            final reverse = constraints.maxWidth >= 920;

            final imageCard = Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Image.asset(
                    'assets/design/dashboard_performance.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            );

            final textCard = Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localizations.dashboardPerformanceTitle,
                    style: theme.textTheme.headlineLarge,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    localizations.dashboardPerformanceBody,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _ChecklistItem(
                    label: localizations.dashboardPerformancePointOne,
                  ),
                  _ChecklistItem(
                    label: localizations.dashboardPerformancePointTwo,
                  ),
                  _ChecklistItem(
                    label: localizations.dashboardPerformancePointThree,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppBadge(
                    label:
                        '${localizations.flavorLabel}: ${config.flavor.name}',
                    icon: Icons.verified_outlined,
                    tone: AppBadgeTone.primary,
                  ),
                ],
              ),
            );

            if (reverse) {
              return Row(
                children: [
                  imageCard,
                  const SizedBox(width: AppSpacing.xl),
                  textCard,
                ],
              );
            }

            return Column(
              children: [
                imageCard,
                const SizedBox(height: AppSpacing.xl),
                textCard,
              ],
            );
          },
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

    return AppSectionCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppBadge(
                label: 'Core Pattern',
                icon: Icons.layers_rounded,
                tone: AppBadgeTone.primary,
              ),
              const Spacer(),
              Text(
                localizations.dashboardArchitectureSectionTitle,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Clean Architecture',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            localizations.dashboardCoreLayerBody,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.lg),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                'assets/design/dashboard_architecture.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          const Wrap(
            spacing: AppSpacing.xs,
            children: [
              AppBadge(label: 'Domain'),
              AppBadge(label: 'Data'),
              AppBadge(label: 'UI'),
            ],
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

    return AppSectionCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      color: Theme.of(context).colorScheme.primary,
      borderColor: Theme.of(context).colorScheme.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.waves_rounded, color: Colors.white, size: 28),
          const SizedBox(height: AppSpacing.xl),
          Text(
            localizations.dashboardFeatureCardTitle,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            localizations.dashboardFeatureCardBody,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.84),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          TextButton(
            onPressed: () => const SampleItemsRoute().go(context),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              padding: EdgeInsets.zero,
            ),
            child: Text(localizations.dashboardTestsChipLabel),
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

    return AppSectionCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).textTheme.bodyMedium?.color),
          const SizedBox(height: AppSpacing.lg),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(body, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _ChecklistItem extends StatelessWidget {
  const _ChecklistItem({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          AppSectionCard(
            padding: EdgeInsets.zero,
            color: Theme.of(context).colorScheme.primary,
            borderColor: Theme.of(context).colorScheme.primary,
            boxShadow: const [],
            child: const SizedBox(
              width: 18,
              height: 18,
              child: Icon(Icons.check_rounded, size: 12, color: Colors.white),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.titleSmall),
          ),
        ],
      ),
    );
  }
}
