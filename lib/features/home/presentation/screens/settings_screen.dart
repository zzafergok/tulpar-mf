import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../../../core/app_state/app_startup_controller.dart';
import '../../../../core/auth/auth_providers.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/localization/locale_selection_sheet.dart';
import '../../../../core/providers/update_provider.dart';
import '../../../../core/services/local_app_reset_service.dart';
import '../../../../core/storage/notifications_preference_controller.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/system_ui_style.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../../../../core/widgets/index.dart';
import '../widgets/settings_list_widgets.dart';
import '../widgets/settings_profile_card.dart';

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
          icon: Icon(LucideIcons.arrowLeft, color: tokens.textSecondary),
        ),
        title: Text(
          l10n.settingsTitle,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: tokens.accentPrimary,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          spacing.s6,
          spacing.s4,
          spacing.s6,
          spacing.s10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SettingsProfileCard(user: user),
            SizedBox(height: spacing.s10),
            SettingsSectionHeader(title: l10n.settingsPreferencesSectionTitle),
            SettingsGroup(
              children: [
                SettingsRowItem(
                  icon: LucideIcons.moon,
                  label: l10n.themeSectionTitle,
                  valueWidget: SettingsBadge(
                    text: themeModeLabel(l10n, currentThemeMode).toUpperCase(),
                  ),
                  onTap: () => showThemeModeSelectionSheet(
                    context: context,
                    ref: ref,
                    currentMode: currentThemeMode,
                  ),
                ),
                SettingsRowItem(
                  icon: LucideIcons.bell,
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
                SettingsRowItem(
                  icon: LucideIcons.languages,
                  label: l10n.localeSectionTitle,
                  value: AppLocaleSupport.optionFor(currentLocale).label(l10n),
                  onTap: () => showLocaleSelectionSheet(
                    context: context,
                    ref: ref,
                    currentLocale: currentLocale,
                  ),
                ),
              ],
            ),
            SizedBox(height: spacing.s8),
            SettingsSectionHeader(title: l10n.settingsSupportSectionTitle),
            SettingsGroup(
              children: [
                SettingsRowItem(
                  icon: LucideIcons.info,
                  label: l10n.settingsAboutTitle,
                  valueWidget: SettingsBadge(
                    text: 'v${appVersionLabel ?? '...'}',
                    isPrimary: true,
                  ),
                ),
                SettingsRowItem(
                  icon: LucideIcons.fileText,
                  label: l10n.settingsTermsTitle,
                  onTap: () {},
                ),
                SettingsRowItem(
                  icon: LucideIcons.shieldCheck,
                  label: l10n.settingsPrivacyPolicyTitle,
                  onTap: () {},
                ),
                SettingsRowItem(
                  icon: LucideIcons.logOut,
                  label: l10n.authSignOut,
                  labelColor: tokens.semanticError,
                  showChevron: false,
                  onTap: () =>
                      ref.read(authControllerProvider.notifier).signOut(),
                ),
                SettingsRowItem(
                  icon: LucideIcons.userX,
                  label: l10n.settingsDeleteAccountTitle,
                  labelColor: tokens.semanticError,
                  showChevron: false,
                  onTap: () async {
                    await AppModal.show<void>(
                      context,
                      icon: Icon(
                        LucideIcons.triangleAlert,
                        color: tokens.semanticError,
                        size: 32,
                      ),
                      title: l10n.settingsDeleteAccountConfirmTitle,
                      content: Text(l10n.settingsDeleteAccountConfirmMessage),
                      actions: [
                        AppModalAction(
                          label: l10n.settingsCancel,
                          onTap: () => Navigator.of(context).pop(),
                        ),
                        AppModalAction(
                          label: l10n.settingsDeleteAccountConfirmAction,
                          isDestructive: true,
                          onTap: () async {
                            Navigator.of(context).pop();
                            await ref
                                .read(authControllerProvider.notifier)
                                .deleteAccount();
                          },
                        ),
                      ],
                    );
                  },
                ),
                SettingsRowItem(
                  icon: LucideIcons.rotateCcw,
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
            SizedBox(height: spacing.s12),
          ],
        ),
      ),
    );
  }
}
