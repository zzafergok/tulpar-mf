import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../core/config/app_config.dart';
import '../../core/localization/locale_controller.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/theme_mode_controller.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_section_card.dart';
import '../../shared/widgets/glass_container.dart';
import '../../shared/widgets/glow_effect.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final themeMode = ref.watch(themeModeControllerProvider);
    final locale = ref.watch(localeControllerProvider);
    final config = ref.watch(appConfigProvider);
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
      children: [
        const SizedBox(height: AppSpacing.md),
        Text(localizations.settingsTitle, style: theme.textTheme.headlineLarge),
        const SizedBox(height: AppSpacing.sm),
        Text(localizations.settingsHeroBody, style: theme.textTheme.bodyLarge),
        const SizedBox(height: AppSpacing.xl),
        _SectionLabel(title: localizations.settingsAccountSectionTitle),
        AppSectionCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _SettingsRow(
                title: localizations.settingsProfileName,
                subtitle: localizations.settingsProfileSubtitle,
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: kDebugMode &&
                          Platform.environment.containsKey('FLUTTER_TEST')
                      ? const Center(
                          child: SizedBox(
                            width: 48,
                            height: 48,
                            child: Icon(Icons.person_rounded),
                          ),
                        )
                      : Image.asset(
                          'assets/design/profile_avatar.jpg',
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Center(
                            child: SizedBox(
                              width: 48,
                              height: 48,
                              child: Icon(Icons.person_rounded),
                            ),
                          ),
                        ),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
              Divider(
                color: theme.dividerColor.withValues(alpha: 0.10),
                height: 1,
              ),
              _SettingsRow(
                title: localizations.settingsSecurityTitle,
                subtitle: localizations.settingsSecuritySubtitle,
                leading: const _IconContainer(
                  icon: Icons.verified_user_outlined,
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        _SectionLabel(title: localizations.settingsThemeVisionSectionTitle),
        AppSectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                localizations.themeSectionTitle,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                localizations.settingsThemeHint,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              _SegmentedControl<ThemeMode>(
                values: const [ThemeMode.light, ThemeMode.dark],
                selected: themeMode == ThemeMode.dark
                    ? ThemeMode.dark
                    : ThemeMode.light,
                labelBuilder: (value) => switch (value) {
                  ThemeMode.light => localizations.themeLight,
                  ThemeMode.dark => localizations.themeDark,
                  ThemeMode.system => localizations.themeSystem,
                },
                iconBuilder: (value) => switch (value) {
                  ThemeMode.light => Icons.light_mode_outlined,
                  ThemeMode.dark => Icons.dark_mode_outlined,
                  ThemeMode.system => Icons.auto_mode_outlined,
                },
                onChanged: (value) {
                  ref.read(themeModeControllerProvider.notifier).update(value);
                },
              ),
              const SizedBox(height: AppSpacing.xl),
              Divider(color: theme.dividerColor.withValues(alpha: 0.10)),
              const SizedBox(height: AppSpacing.xl),
              Text(
                localizations.localeSectionTitle,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                localizations.settingsLocaleHint,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              _SegmentedControl<Locale>(
                values: const [Locale('en'), Locale('tr')],
                selected: locale,
                labelBuilder: (value) => value.languageCode.toUpperCase(),
                onChanged: (value) {
                  ref.read(localeControllerProvider.notifier).update(value);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        _SectionLabel(title: localizations.settingsNotificationsSectionTitle),
        AppSectionCard(
          padding: EdgeInsets.zero,
          child: _SettingsRow(
            title: localizations.settingsNotificationsTitle,
            subtitle: localizations.settingsNotificationsSubtitle,
            leading: const _IconContainer(
              icon: Icons.notifications_active_outlined,
            ),
            trailing: Switch.adaptive(
              value: notificationsEnabled,
              onChanged: (value) {
                setState(() {
                  notificationsEnabled = value;
                });
              },
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        _SectionLabel(title: localizations.settingsInformationSectionTitle),
        AppSectionCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _SettingsRow(
                title: localizations.settingsTermsTitle,
                leading: const SizedBox.shrink(),
                trailing: const Icon(Icons.open_in_new_rounded),
              ),
              Divider(
                color: theme.dividerColor.withValues(alpha: 0.10),
                height: 1,
              ),
              _SettingsRow(
                title: localizations.settingsVersionTitle,
                subtitle: 'v1.0.0',
                leading: const SizedBox.shrink(),
                trailing: AppBadge(
                  label: localizations.settingsLatestLabel,
                  tone: AppBadgeTone.primary,
                ),
              ),
              Divider(
                color: theme.dividerColor.withValues(alpha: 0.10),
                height: 1,
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    AppBadge(
                      label:
                          '${localizations.flavorLabel}: ${config.flavor.name}',
                      icon: Icons.bolt_outlined,
                      tone: AppBadgeTone.primary,
                    ),
                    AppBadge(
                      label:
                          '${localizations.loggingLabel}: ${config.enableLogging ? localizations.yesLabel : localizations.noLabel}',
                      icon: Icons.data_usage_outlined,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        const SizedBox(height: AppSpacing.xl),
        GlowEffect(
          color: theme.colorScheme.error,
          opacity: 0.1,
          child: OutlinedButton(
            onPressed: () async {
              await ref
                  .read(themeModeControllerProvider.notifier)
                  .update(ThemeMode.system);
              await ref
                  .read(localeControllerProvider.notifier)
                  .update(const Locale('en'));
              setState(() {
                notificationsEnabled = true;
              });
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
              side: BorderSide(
                color: theme.colorScheme.error.withValues(alpha: 0.2),
              ),
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
            ),
            child: Text(localizations.settingsResetLabel),
          ),
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.xs,
        bottom: AppSpacing.md,
      ),
      child: Text(title, style: Theme.of(context).textTheme.bodySmall),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.title,
    required this.leading,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        children: [
          if (leading is! SizedBox) ...[
            leading,
            const SizedBox(width: AppSpacing.md),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                if (subtitle != null) ...[
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    subtitle!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class _IconContainer extends StatelessWidget {
  const _IconContainer({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Theme.of(context).canvasColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Theme.of(context).textTheme.bodyMedium?.color),
    );
  }
}

class _SegmentedControl<T> extends StatelessWidget {
  const _SegmentedControl({
    required this.values,
    required this.selected,
    required this.labelBuilder,
    required this.onChanged,
    this.iconBuilder,
  });

  final List<T> values;
  final T selected;
  final String Function(T value) labelBuilder;
  final IconData Function(T value)? iconBuilder;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(4),
      blur: 8,
      borderRadius: 14,
      child: Row(
        children: [
          for (final value in values)
            Expanded(
              child: _SegmentItem<T>(
                value: value,
                selected: value == selected,
                label: labelBuilder(value),
                icon: iconBuilder?.call(value),
                onTap: () => onChanged(value),
              ),
            ),
        ],
      ),
    );
  }
}

class _SegmentItem<T> extends StatelessWidget {
  const _SegmentItem({
    required this.value,
    required this.selected,
    required this.label,
    required this.onTap,
    this.icon,
  });

  final T value;
  final bool selected;
  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? theme.colorScheme.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 18,
                color: selected
                    ? theme.colorScheme.primary
                    : theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected
                    ? theme.colorScheme.primary
                    : theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
