import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../../../../shared/widgets/modals/selection_modal.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final currentThemeMode = ref.watch(themeModeControllerProvider);
    final currentLocale = ref.watch(localeControllerProvider);

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, color: tokens.textSecondary),
        ),
        title: Text(
          'Settings',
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
                  label: 'Theme', 
                  valueWidget: _buildBadge(tokens, currentThemeMode.name.toUpperCase()),
                  onTap: () async {
                    final selected = await SelectionModal.show<ThemeMode>(
                      context,
                      title: 'Appearance',
                      options: [
                        const SelectionOption(label: 'System Default', value: ThemeMode.system, icon: Icons.settings_brightness),
                        const SelectionOption(label: 'Light Mode', value: ThemeMode.light, icon: Icons.light_mode_outlined),
                        const SelectionOption(label: 'Dark Mode', value: ThemeMode.dark, icon: Icons.dark_mode_outlined),
                      ],
                      currentSelection: currentThemeMode,
                    );
                    if (selected != null) {
                      ref.read(themeModeControllerProvider.notifier).update(selected);
                    }
                  },
                ),
                _buildSettingsRow(
                  context, 
                  icon: Icons.notifications_outlined, 
                  label: 'Notifications',
                ),
                _buildSettingsRow(
                  context, 
                  icon: Icons.language_outlined, 
                  label: 'Language', 
                  value: currentLocale.languageCode == 'en' ? 'English' : 'Türkçe',
                  onTap: () async {
                    final selected = await SelectionModal.show<Locale>(
                      context,
                      title: 'Language',
                      options: [
                        const SelectionOption(label: 'English', value: Locale('en'), icon: Icons.language),
                        const SelectionOption(label: 'Türkçe', value: Locale('tr'), icon: Icons.language),
                      ],
                      currentSelection: currentLocale,
                    );
                    if (selected != null) {
                      ref.read(localeControllerProvider.notifier).update(selected);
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
                _buildSettingsRow(context, icon: Icons.help_outline, label: 'Help Center', isExternal: true),
                _buildSettingsRow(context, icon: Icons.star_outline, label: 'Rate App'),
                _buildSettingsRow(context, icon: Icons.info_outline, label: 'About', valueWidget: _buildBadge(tokens, 'v2.4.0', isPrimary: true)),
              ],
            ),
            
            SizedBox(height: spacing.s10),
            
            // Danger Zone
            _buildSectionHeader(context, 'DANGER ZONE', isError: true),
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
            
            // Footer
            Center(
              child: Text(
                'DESIGNED BY STARKON LABS © 2024',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: tokens.textTertiary.withValues(alpha: 0.4),
                  letterSpacing: 4,
                  fontSize: 8,
                ),
              ),
            ),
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
                image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuBOS1QcNDGmX3C8TLPKjdfev-YZjX4L6FltsHvp9zl3frztZJ-JeYsh3eWV1IV_mzpNuOHQy7RwEtSHqK8s62sj4ZA2hT7zNuO9g6rvEHwoMDfeNaLBQkKxygAL3BEpdS2DjkKQ8_ce0LkkSj6dM6j8RQY3oGWMTWf8gzmNKpKTTRwdTYSxUG1Rwfo_KVMRS_BvAZNheVX-sJiPLcjzHxFQBoz6ywQojz5F4zlaierBLH-5eFaU_2MNgWCIc5UmgzglORqolldqE8E'),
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
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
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

  Widget _buildSectionHeader(BuildContext context, String title, {bool isError = false}) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: theme.textTheme.labelSmall?.copyWith(
          color: isError ? Colors.red.withValues(alpha: 0.6) : tokens.textTertiary,
          fontWeight: FontWeight.w800,
          letterSpacing: 2,
          fontSize: 10,
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(BuildContext context, {required List<Widget> children}) {
    final tokens = Theme.of(context).tokens;
    List<Widget> separatedChildren = [];
    for (var i = 0; i < children.length; i++) {
      separatedChildren.add(children[i]);
      if (i < children.length - 1) {
        separatedChildren.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(color: tokens.borderDefault.withValues(alpha: 0.3), height: 1),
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
      onTap: onTap ?? () {},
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

  Widget _buildBadge(StarkonColors tokens, String text, {bool isPrimary = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isPrimary ? tokens.accentPrimary.withValues(alpha: 0.1) : tokens.bgPrimary,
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
}
