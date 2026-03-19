import 'package:flutter/material.dart';
import 'dart:ui';
import '../../../../core/theme/design_tokens.dart';

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      body: Stack(
        children: [
          // Hero Section
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Stack(
                  children: [
                    Container(
                      height: 240,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        image: const DecorationImage(
                          image: NetworkImage('https://picsum.photos/seed/detail/800/400'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              tokens.bgPrimary.withValues(alpha: 0.8),
                              tokens.bgPrimary,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Content Area
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: spacing.s6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      Text(
                        'Design System Overhaul',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1,
                          fontSize: 32,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Meta Row
                      Wrap(
                        spacing: spacing.s2,
                        runSpacing: spacing.s2,
                        children: [
                          _DetailChip(
                            label: 'Design',
                            color: tokens.accentPrimary,
                            bgColor: tokens.accentPrimary.withValues(alpha: 0.1),
                          ),
                          _DetailChip(
                            label: 'Urgent',
                            color: tokens.semanticError,
                            bgColor: tokens.semanticError.withValues(alpha: 0.1),
                          ),
                          _DetailChip(
                            label: 'High Priority',
                            color: tokens.accentSecondary,
                            bgColor: tokens.accentSecondary.withValues(alpha: 0.1),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Body Text
                      Text(
                        'The current design system requires a comprehensive architectural audit to ensure scalability across the new Obsidian-inspired interface. This sprint focuses on refining the "Warm Precision" philosophy, specifically targeting typography weights and the transition from traditional borders to tonal shifts.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: tokens.textSecondary,
                          height: 1.6,
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      TextButton.icon(
                        onPressed: () {},
                        icon: Text(
                          'Read more',
                          style: TextStyle(color: tokens.accentPrimary, fontWeight: FontWeight.bold),
                        ),
                        label: Icon(Icons.expand_more_rounded, color: tokens.accentPrimary, size: 20),
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      ),
                      
                      const SizedBox(height: 40),
                      
                      // Related Tasks Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Related Tasks',
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '04 Items',
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontFamily: 'Geist Mono',
                              color: tokens.textTertiary,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Related Tasks Horizontal List
                      SizedBox(
                        height: 140,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          clipBehavior: Clip.none,
                          children: [
                            _RelatedTaskCard(
                              icon: Icons.token_rounded,
                              label: 'Typography Tokens',
                              status: 'LIVE',
                              accentColor: tokens.accentPrimary,
                            ),
                            SizedBox(width: spacing.s4),
                            _RelatedTaskCard(
                              icon: Icons.palette_rounded,
                              label: 'Color Contrast',
                              status: 'QUEUED',
                              accentColor: tokens.accentTertiary,
                            ),
                            SizedBox(width: spacing.s4),
                            _RelatedTaskCard(
                              icon: Icons.auto_fix_high_rounded,
                              label: 'Icon Fill Logic',
                              status: 'LIVE',
                              accentColor: tokens.semanticError,
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 120), // Spacer for bottom bar
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Floating Back Button
          Positioned(
            top: 50,
            left: 20,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: tokens.bgPrimary.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                      border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.3)),
                    ),
                    child: Icon(Icons.arrow_back_rounded, color: tokens.textPrimary, size: 24),
                  ),
                ),
              ),
            ),
          ),

          // Sticky Bottom Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(spacing.s6, spacing.s4, spacing.s6, 40),
              decoration: BoxDecoration(
                color: tokens.bgPrimary.withValues(alpha: 0.85),
                border: Border(top: BorderSide(color: tokens.borderDefault.withValues(alpha: 0.3))),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: Row(
                  children: [
                    _ActionButton(icon: Icons.share_rounded),
                    SizedBox(width: spacing.s2),
                    _ActionButton(icon: Icons.bookmark_outline_rounded),
                    SizedBox(width: spacing.s4),
                    Expanded(
                      child: Container(
                        height: 52,
                        decoration: BoxDecoration(
                          color: tokens.accentPrimary,
                          borderRadius: BorderRadius.circular(spacing.radiusXl),
                          boxShadow: [
                            BoxShadow(
                              color: tokens.accentPrimary.withValues(alpha: 0.2),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Mark as Done',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  color: tokens.bgPrimary,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(Icons.check_circle_rounded, color: tokens.bgPrimary, size: 20),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailChip extends StatelessWidget {
  const _DetailChip({required this.label, required this.color, required this.bgColor});
  final String label;
  final Color color;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Text(
        label.toUpperCase(),
        style: theme.textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w800,
          fontFamily: 'Geist Mono',
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _RelatedTaskCard extends StatelessWidget {
  const _RelatedTaskCard({
    required this.icon,
    required this.label,
    required this.status,
    required this.accentColor,
  });

  final IconData icon;
  final String label;
  final String status;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Container(
      width: 180,
      padding: EdgeInsets.all(spacing.s4),
      decoration: BoxDecoration(
        color: tokens.surfaceDefault,
        borderRadius: BorderRadius.circular(spacing.radiusXl),
        border: Border(top: BorderSide(color: tokens.borderDefault.withValues(alpha: 0.5))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accentColor, size: 24),
          const SizedBox(height: 12),
          Text(
            label,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: status == 'LIVE' ? tokens.accentSecondary : tokens.textTertiary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                status,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontFamily: 'Geist Mono',
                  color: tokens.textTertiary,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: tokens.surfaceDefault,
        borderRadius: BorderRadius.circular(spacing.radiusXl),
        border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
      ),
      child: Icon(icon, color: tokens.textPrimary, size: 20),
    );
  }
}
