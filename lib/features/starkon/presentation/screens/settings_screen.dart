import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../../../core/localization/locale_controller.dart';
import '../../../../core/storage/notifications_preference_controller.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/system_ui_style.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../../../../core/widgets/index.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final currentThemeMode = ref.watch(themeModeControllerProvider);
    final currentLocale = ref.watch(localeControllerProvider);
    final notificationsEnabled = ref.watch(
      notificationsPreferenceControllerProvider,
    );
    final modalThemeSelection = _themeModalSelection(
      currentThemeMode,
      theme.brightness,
    );

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: starkonSystemUiOverlayStyle(theme),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, color: tokens.textSecondary),
        ),
        title: Text(
          l10n.settingsTitle,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: tokens.accentPrimary,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: tokens.textSecondary),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(spacing.s6, spacing.s4, spacing.s6, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Quick Card
            _buildProfileCard(context),

            SizedBox(height: spacing.s10),

            // Preferences Section
            _buildSectionHeader(context, 'PREFERENCES'),
            _buildSettingsGroup(
              context,
              children: [
                _buildSettingsRow(
                  context,
                  icon: Icons.dark_mode_outlined,
                  label: l10n.themeSectionTitle,
                  valueWidget: _buildBadge(
                    tokens,
                    _themeModeLabel(l10n, currentThemeMode).toUpperCase(),
                  ),
                  onTap: () async {
                    // ✓ Nav bar kapsama doğrulandı — 2026-03-20
                    final selected =
                        await ThemeAwareBottomSheet.show<ThemeMode>(
                          context,
                          title: l10n.settingsThemeVisionSectionTitle,
                          options: [
                            SelectionOption(
                              label: l10n.themeLight,
                              value: ThemeMode.light,
                              icon: Icons.light_mode_outlined,
                            ),
                            SelectionOption(
                              label: l10n.themeDark,
                              value: ThemeMode.dark,
                              icon: Icons.dark_mode_outlined,
                            ),
                          ],
                          currentSelection: modalThemeSelection,
                        );
                    if (selected != null) {
                      await ref
                          .read(themeModeControllerProvider.notifier)
                          .update(selected);
                    }
                  },
                ),
                _buildSettingsRow(
                  context,
                  icon: Icons.notifications_outlined,
                  label: l10n.settingsNotificationsSectionTitle,
                  valueWidget: AppSwitch(
                    value: notificationsEnabled,
                    onChanged: (value) {
                      ref
                          .read(
                            notificationsPreferenceControllerProvider.notifier,
                          )
                          .update(value);
                    },
                  ),
                  showChevron: false,
                  onTap: () {
                    ref
                        .read(
                          notificationsPreferenceControllerProvider.notifier,
                        )
                        .toggle();
                  },
                ),
                _buildSettingsRow(
                  context,
                  icon: Icons.language_outlined,
                  label: l10n.localeSectionTitle,
                  value: _localeLabel(currentLocale),
                  onTap: () async {
                    // ✓ Nav bar kapsama doğrulandı — 2026-03-20
                    final selected = await ThemeAwareBottomSheet.show<Locale>(
                      context,
                      title: l10n.localeSectionTitle,
                      options: [
                        const SelectionOption(
                          label: 'English',
                          value: Locale('en'),
                          icon: Icons.language,
                        ),
                        const SelectionOption(
                          label: 'Türkçe',
                          value: Locale('tr'),
                          icon: Icons.language,
                        ),
                      ],
                      currentSelection: currentLocale,
                    );
                    if (selected != null) {
                      await ref
                          .read(localeControllerProvider.notifier)
                          .update(selected);
                    }
                  },
                ),
              ],
            ),

            SizedBox(height: spacing.s8),

            // Support Section
            _buildSectionHeader(context, 'SUPPORT'),
            _buildSettingsGroup(
              context,
              children: [
                _buildSettingsRow(
                  context,
                  icon: Icons.help_outline,
                  label: 'Help Center',
                  isExternal: true,
                ),
                _buildSettingsRow(
                  context,
                  icon: Icons.star_outline,
                  label: 'Rate App',
                ),
                _buildSettingsRow(
                  context,
                  icon: Icons.info_outline,
                  label: 'About',
                  valueWidget: _buildBadge(tokens, 'v2.4.0', isPrimary: true),
                ),
              ],
            ),

            SizedBox(height: spacing.s10),

            Container(
              decoration: BoxDecoration(
                color: tokens.bgSecondary.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.red.withValues(alpha: 0.1)),
              ),
              child: _buildSettingsRow(
                context,
                icon: Icons.logout,
                label: 'Sign Out',
                labelColor: Colors.redAccent,
                value: 'EXIT SESSION',
                valueColor: Colors.red.withValues(alpha: 0.4),
                showChevron: false,
              ),
            ),

            SizedBox(height: spacing.s12),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Container(
      padding: EdgeInsets.all(spacing.s5),
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: const DecorationImage(
                image: NetworkImage(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuBOS1QcNDGmX3C8TLPKjdfev-YZjX4L6FltsHvp9zl3frztZJ-JeYsh3eWV1IV_mzpNuOHQy7RwEtSHqK8s62sj4ZA2hT7zNuO9g6rvEHwoMDfeNaLBQkKxygAL3BEpdS2DjkKQ8_ce0LkkSj6dM6j8RQY3oGWMTWf8gzmNKpKTTRwdTYSxUG1Rwfo_KVMRS_BvAZNheVX-sJiPLcjzHxFQBoz6ywQojz5F4zlaierBLH-5eFaU_2MNgWCIc5UmgzglORqolldqE8E',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: spacing.s4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Alex Sterling',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'alex@starkon.io',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: tokens.textTertiary,
                    fontFamily: 'GeistMono',
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title, {
    bool isError = false,
  }) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: theme.textTheme.labelSmall?.copyWith(
          color: isError
              ? Colors.red.withValues(alpha: 0.6)
              : tokens.textTertiary,
          fontWeight: FontWeight.w800,
          letterSpacing: 2,
          fontSize: 10,
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(
    BuildContext context, {
    required List<Widget> children,
  }) {
    final tokens = Theme.of(context).tokens;
    final separatedChildren = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      separatedChildren.add(children[i]);
      if (i < children.length - 1) {
        separatedChildren.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color: tokens.borderDefault.withValues(alpha: 0.3),
              height: 1,
            ),
          ),
        );
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
      ),
      child: Column(children: separatedChildren),
    );
  }

  Widget _buildSettingsRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    String? value,
    Widget? valueWidget,
    bool isExternal = false,
    bool showChevron = true,
    Color? labelColor,
    Color? valueColor,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(icon, size: 22, color: labelColor ?? tokens.textSecondary),
            const SizedBox(width: 16),
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: labelColor ?? tokens.textPrimary,
              ),
            ),
            const Spacer(),
            if (valueWidget != null) valueWidget,
            if (value != null) ...[
              const SizedBox(width: 8),
              Text(
                value,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: valueColor ?? tokens.textTertiary,
                  fontFamily: 'GeistMono',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
            if (showChevron) ...[
              const SizedBox(width: 8),
              Icon(
                isExternal ? Icons.open_in_new : Icons.chevron_right,
                size: 18,
                color: tokens.textTertiary,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(
    StarkonColors tokens,
    String text, {
    bool isPrimary = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isPrimary
            ? tokens.accentPrimary.withValues(alpha: 0.1)
            : tokens.bgPrimary,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isPrimary ? tokens.accentPrimary : tokens.textSecondary,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
          fontFamily: 'GeistMono',
        ),
      ),
    );
  }

  String _themeModeLabel(AppLocalizations l10n, ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => l10n.themeSystem,
      ThemeMode.light => l10n.themeLight,
      ThemeMode.dark => l10n.themeDark,
    };
  }

  ThemeMode _themeModalSelection(ThemeMode mode, Brightness brightness) {
    if (mode != ThemeMode.system) return mode;

    return brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light;
  }

  String _localeLabel(Locale locale) {
    return switch (locale.languageCode) {
      'tr' => 'Türkçe',
      _ => 'English',
    };
  }
}
