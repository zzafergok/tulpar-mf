import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/design_tokens.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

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
                      top: 16 + MediaQuery.of(context).padding.top,
                      right: 16,
                      child: IconButton(
                        onPressed: () => context.push(RoutePaths.settings),
                        icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.settings_outlined, color: Colors.white, size: 20),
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
                              border: Border.all(color: tokens.accentPrimary, width: 2.5),
                              color: tokens.bgPrimary,
                            ),
                            child: CircleAvatar(
                              radius: 40,
                              backgroundColor: tokens.bgSecondary,
                              backgroundImage: const NetworkImage(
                                'https://lh3.googleusercontent.com/aida-public/AB6AXuAHZV7mtCDCTqbkzXUNWXgWqA4lta-cCb-ElUKmK_gjBJL5EF0YfIzaMvmj0ZEpvL_U7KTcTmOet92wYBkmfouJivLQaepeQ-SddtoHpJgwgxQAQWFl6DnA_52TlwN8amOPmlGPV-TdGxK8tQnBjqpT_dAsvRkj_jPubDIe_rETupbVIVjnMF_6sGOsfUoMfwbbh1XOJoLou4KrN_KWx38k3MUoOKcuVKWZn1KTr8031xRsokMtqzX4nnmTefvey1bIOWkcQMTeo6g',
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 4,
                            right: 4,
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: const Color(0xFF41E4C0), // secondary from design
                                shape: BoxShape.circle,
                                border: Border.all(color: tokens.bgPrimary, width: 2),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF41E4C0).withValues(alpha: 0.4),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Alex Designer',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                        ),
                      ),
                      Text(
                        '@alex_ui',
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
          
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
          
          // Stats Row
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.s6),
              child: Container(
                padding: EdgeInsets.all(spacing.s5),
                decoration: BoxDecoration(
                  color: tokens.bgSecondary,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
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
                    _buildStatItem(context, '42', 'Projects'),
                    _buildStatDivider(tokens),
                    _buildStatItem(context, '1.2k', 'Tasks'),
                    _buildStatDivider(tokens),
                    _buildStatItem(context, '98', 'Score'),
                  ],
                ),
              ),
            ),
          ),
          
          // Tab Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: spacing.s10, bottom: spacing.s4),
              child: DefaultTabController(
                length: 3,
                child: TabBar(
                  isScrollable: false,
                  indicatorColor: tokens.accentPrimary,
                  indicatorSize: TabBarIndicatorSize.label,
                  labelColor: tokens.accentPrimary,
                  unselectedLabelColor: tokens.textSecondary,
                  dividerColor: Colors.transparent,
                  labelStyle: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                  tabs: const [
                    Tab(text: 'Posts'),
                    Tab(text: 'Completed'),
                    Tab(text: 'Saved'),
                  ],
                ),
              ),
            ),
          ),
          
          // Task List (Asymmetric Layout)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(spacing.s6, spacing.s4, spacing.s6, 120),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildProfileTaskItem(
                  context,
                  title: 'Dark Mode System Architecture',
                  time: '2H AGO',
                  description: 'Refined the obsidian surface hierarchy for Starkon v2.0',
                ),
                _buildProfileTaskItem(
                  context,
                  title: 'Bento Grid Optimization',
                  time: 'YESTERDAY',
                  description: 'Improved the aspect ratio responsiveness for mobile viewports.',
                ),
                _buildProfileTaskItem(
                  context,
                  title: 'Precision Typo Audit',
                  time: '3D AGO',
                  description: 'Verified contrast ratios for Geist Mono on all sunken surfaces.',
                ),
                _buildProfileTaskItem(
                  context,
                  title: 'Ambient Occlusion Refactor',
                  time: '1W AGO',
                  description: 'Replaced standard drop shadows with tinted indigo blurs.',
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
    
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: tokens.accentPrimary,
              fontWeight: FontWeight.w600,
              fontFamily: 'GeistMono', // Matches Mono from design
            ),
          ),
          const SizedBox(height: 4),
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

  Widget _buildStatDivider(StarkonColors tokens) {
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
            margin: const EdgeInsets.only(top: 4),
            child: Icon(
              Icons.check_circle,
              color: const Color(0xFF41E4C0),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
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
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: tokens.textTertiary,
                        fontFamily: 'GeistMono',
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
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
