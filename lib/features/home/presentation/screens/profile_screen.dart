import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import '../../../../app/router/app_route_data.dart';
import '../../../../core/auth/auth_providers.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../widgets/home_placeholders.dart';

/// Showcase screen. Uses static/local data intentionally.
/// To connect to a real data source, follow the standard Clean Architecture pattern:
/// provider → use case → repository → data source.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(currentAuthUserProvider);
    final userLabel = user?.displayLabel ?? l10n.profilePlaceholderName;
    final userHandle = user?.email ?? user?.id ?? l10n.profilePlaceholderHandle;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Custom Header
          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Gradient Background
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        tokens.accentPrimary.withValues(alpha: 0.15),
                        tokens.bgPrimary,
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: spacing.s4 + MediaQuery.of(context).padding.top,
                  right: spacing.s4,
                  child: IconButton(
                    onPressed: () =>
                        const SettingsRouteData().push<void>(context),
                    icon: Container(
                      padding: EdgeInsets.all(spacing.s2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        LucideIcons.settings,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),

                // Avatar and Name Section
                Positioned(
                  bottom: -60,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      // Avatar with status
                      Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: tokens.accentPrimary,
                                width: 2.5,
                              ),
                              color: tokens.bgPrimary,
                            ),
                            child: HomePlaceholderAvatar(
                              label: userLabel,
                              size: 80,
                              showOnlineIndicator: true,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: spacing.s4),
                      Text(
                        userLabel,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                        ),
                      ),
                      Text(
                        userHandle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: spacing.s12 + spacing.s8)),

          // Stats Row
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.s6),
              child: Container(
                padding: EdgeInsets.all(spacing.s5),
                decoration: BoxDecoration(
                  color: tokens.bgSecondary,
                  borderRadius: BorderRadius.circular(spacing.radius2xl),
                  border: Border.all(
                    color: tokens.borderDefault.withValues(alpha: 0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: tokens.accentPrimary.withValues(alpha: 0.03),
                      blurRadius: 40,
                      offset: const Offset(0, 20),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    _buildStatItem(context, '42', l10n.profileStatProjects),
                    _buildStatDivider(tokens),
                    _buildStatItem(context, '1.2k', l10n.profileStatActivities),
                    _buildStatDivider(tokens),
                    _buildStatItem(context, '98', l10n.profileStatScore),
                  ],
                ),
              ),
            ),
          ),

          // Tab Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: spacing.s10, bottom: spacing.s4),
              child: AppTabBar(
                backgroundColor: tokens.bgPrimary,
                tabs: [
                  l10n.profileTabPosts,
                  l10n.profileTabCompleted,
                  l10n.profileTabSaved,
                ],
                selectedIndex: _selectedTabIndex,
                onSelected: (index) {
                  setState(() {
                    _selectedTabIndex = index;
                  });
                },
              ),
            ),
          ),

          // Task List (Asymmetric Layout)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              spacing.s6,
              spacing.s4,
              spacing.s6,
              120,
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildProfileTaskItem(
                  context,
                  title: l10n.profileActivityOneTitle,
                  time: l10n.profileActivityOneTime,
                  description: l10n.profileActivityOneDescription,
                ),
                _buildProfileTaskItem(
                  context,
                  title: l10n.profileActivityTwoTitle,
                  time: l10n.profileActivityTwoTime,
                  description: l10n.profileActivityTwoDescription,
                ),
                _buildProfileTaskItem(
                  context,
                  title: l10n.profileActivityThreeTitle,
                  time: l10n.profileActivityThreeTime,
                  description: l10n.profileActivityThreeDescription,
                ),
                _buildProfileTaskItem(
                  context,
                  title: l10n.profileActivityFourTitle,
                  time: l10n.profileActivityFourTime,
                  description: l10n.profileActivityFourDescription,
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String value, String label) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: theme.textTheme.numeric.copyWith(
              fontSize: 20,
              color: tokens.accentPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: spacing.s1),
          Text(
            label.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              color: tokens.textTertiary,
              letterSpacing: 2,
              fontSize: 9,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatDivider(AppColors tokens) {
    return Container(
      width: 1,
      height: 30,
      color: tokens.borderDefault.withValues(alpha: 0.3),
    );
  }

  Widget _buildProfileTaskItem(
    BuildContext context, {
    required String title,
    required String time,
    required String description,
  }) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Padding(
      padding: EdgeInsets.only(bottom: spacing.s8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: spacing.s1),
            child: Icon(
              LucideIcons.circleCheck,
              color: tokens.semanticSuccess,
              size: 24,
            ),
          ),
          SizedBox(width: spacing.s4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: theme.textTheme.numeric.copyWith(
                        color: tokens.textTertiary,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: spacing.s1),
                Text(
                  description,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.05, end: 0);
  }
}
