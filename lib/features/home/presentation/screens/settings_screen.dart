import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../../../core/auth/auth_providers.dart';
import '../../../../core/app_state/app_startup_controller.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/localization/locale_selection_sheet.dart';
import '../../../../core/providers/update_provider.dart';
import '../../../../core/services/local_app_reset_service.dart';
import '../../../../core/storage/notifications_preference_controller.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/system_ui_style.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../../../../core/widgets/index.dart';
import '../widgets/home_placeholders.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(currentAuthUserProvider);
    final currentThemeMode = ref.watch(themeModeControllerProvider);
    final currentLocale = ref.watch(localeControllerProvider);
    final appVersionLabel = ref
        .watch(appVersionLabelProvider)
        .when(
          data: (value) => value,
          loading: () => null,
          error: (_, __) => null,
        );
    final notificationsEnabled = ref.watch(
      notificationsPreferenceControllerProvider,
    );

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: appSystemUiOverlayStyle(theme),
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
            _buildProfileCard(context, user),

            SizedBox(height: spacing.s10),

            // Preferences Section
            _buildSectionHeader(context, l10n.settingsPreferencesSectionTitle),
            _buildSettingsGroup(
              context,
              children: [
                _buildSettingsRow(
                  context,
                  icon: Icons.dark_mode_outlined,
                  label: l10n.themeSectionTitle,
                  valueWidget: _buildBadge(
                    context,
                    tokens,
                    _themeModeLabel(l10n, currentThemeMode).toUpperCase(),
                  ),
                  onTap: () async {
                    final selected = await AppBottomSheet.show<ThemeMode>(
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
                        SelectionOption(
                          label: l10n.themeSystem,
                          value: ThemeMode.system,
                          icon: Icons.settings_suggest_outlined,
                        ),
                      ],
                      currentSelection: currentThemeMode,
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
                  value: AppLocaleSupport.optionFor(currentLocale).label(l10n),
                  onTap: () async {
                    await showLocaleSelectionSheet(
                      context: context,
                      ref: ref,
                      currentLocale: currentLocale,
                    );
                  },
                ),
              ],
            ),

            SizedBox(height: spacing.s8),

            // Support Section
            _buildSectionHeader(context, l10n.settingsSupportSectionTitle),
            _buildSettingsGroup(
              context,
              children: [
                _buildSettingsRow(
                  context,
                  icon: Icons.help_outline,
                  label: l10n.settingsHelpCenterTitle,
                  isExternal: true,
                ),
                _buildSettingsRow(
                  context,
                  icon: Icons.star_outline,
                  label: l10n.settingsRateAppTitle,
                ),
                _buildSettingsRow(
                  context,
                  icon: Icons.info_outline,
                  label: l10n.settingsAboutTitle,
                  valueWidget: _buildBadge(
                    context,
                    tokens,
                    'v${appVersionLabel ?? '...'}',
                    isPrimary: true,
                  ),
                ),
                _buildSettingsRow(
                  context,
                  icon: Icons.logout_rounded,
                  label: l10n.authSignOut,
                  labelColor: tokens.semanticError,
                  showChevron: false,
                  onTap: () async {
                    await ref.read(authControllerProvider.notifier).signOut();
                  },
                ),
                _buildSettingsRow(
                  context,
                  icon: Icons.restart_alt,
                  label: l10n.settingsResetAppStateTitle,
                  value: l10n.settingsClearPreferencesValue.toUpperCase(),
                  labelColor: tokens.semanticWarning,
                  valueColor: tokens.semanticWarning,
                  showChevron: false,
                  onTap: () async {
                    await ref
                        .read(localAppResetServiceProvider)
                        .resetToDefaults();
                    ref
                      ..invalidate(themeModeControllerProvider)
                      ..invalidate(localeControllerProvider)
                      ..invalidate(notificationsPreferenceControllerProvider)
                      ..invalidate(onboardingCompletionControllerProvider);
                  },
                ),
              ],
            ),

            SizedBox(height: spacing.s10),

            SizedBox(height: spacing.s12),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, AuthUser? user) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final label = user?.displayLabel ?? l10n.homeRoleLabel;
    final subtitle = user?.email ?? user?.id ?? l10n.authGuestUser;

    return Container(
      padding: EdgeInsets.all(spacing.s5),
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          HomePlaceholderAvatar(label: label, size: 64),
          SizedBox(width: spacing.s4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  subtitle,
                  style: theme.textTheme.numeric.copyWith(
                    color: tokens.textTertiary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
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
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: labelColor ?? tokens.textPrimary,
                ),
              ),
            ),
            if (valueWidget != null) ...[
              const SizedBox(width: 12),
              valueWidget,
            ],
            if (value != null) ...[
              const SizedBox(width: 8),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * 0.28,
                ),
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.numeric.copyWith(
                    color: valueColor ?? tokens.textTertiary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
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
    BuildContext context,
    AppColors tokens,
    String text, {
    bool isPrimary = false,
  }) {
    final theme = Theme.of(context);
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
        style: theme.textTheme.numeric.copyWith(
          color: isPrimary ? tokens.accentPrimary : tokens.textSecondary,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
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
}
