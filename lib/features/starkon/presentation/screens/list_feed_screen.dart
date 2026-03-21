import 'package:flutter/material.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';

class ListFeedScreen extends StatelessWidget {
  const ListFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Scaffold(
      appBar: StarkonAppBar(
        title: const Text('Activity Feed'),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list, color: tokens.textPrimary),
            onPressed: () {},
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: _FilterChipsRow(),
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(spacing.s6),
        itemCount: 10,
        separatorBuilder: (context, index) => SizedBox(height: spacing.s4),
        itemBuilder: (context, index) {
          return Dismissible(
            key: Key('item_$index'),
            background: _SwipeActionBackground(
              color: tokens.accentSecondary,
              icon: Icons.archive_outlined,
              alignment: Alignment.centerLeft,
            ),
            secondaryBackground: _SwipeActionBackground(
              color: tokens.semanticError,
              icon: Icons.delete_outline,
              alignment: Alignment.centerRight,
            ),
            onDismissed: (direction) {
              // Handle dismiss
            },
            child: AppCard(
              padding: EdgeInsets.zero,
              child: Padding(
                padding: EdgeInsets.all(spacing.s4),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: tokens.bgTertiary,
                        borderRadius: BorderRadius.circular(spacing.radiusMd),
                        image: DecorationImage(
                          image: NetworkImage(
                            'https://picsum.photos/seed/${index + 200}/200/200',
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
                            'Item Update #${index + 1}',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'A short description of the update that occurred in this specific item feed.',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: tokens.textSecondary,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: spacing.s2),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '12:45',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: tokens.textTertiary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Icon(
                          Icons.more_vert,
                          color: tokens.textTertiary,
                          size: 20,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FilterChipsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;
    return SizedBox(
      height: 60,
      child: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: spacing.s6,
          vertical: spacing.s2,
        ),
        scrollDirection: Axis.horizontal,
        children: [
          _FilterChip(label: 'All', isSelected: true),
          SizedBox(width: spacing.s2),
          _FilterChip(label: 'Unread', isSelected: false),
          SizedBox(width: spacing.s2),
          _FilterChip(label: 'Archived', isSelected: false),
          SizedBox(width: spacing.s2),
          _FilterChip(label: 'Flagged', isSelected: false),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.isSelected});
  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? tokens.accentPrimarySubtle : tokens.surfaceDefault,
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        border: Border.all(
          color: isSelected ? tokens.accentPrimary : tokens.borderDefault,
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: isSelected ? tokens.accentPrimary : tokens.textSecondary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.color,
    required this.icon,
    required this.alignment,
  });
  final Color color;
  final IconData icon;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacing.s6),
      alignment: alignment,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(spacing.radiusXl),
      ),
      child: Icon(icon, color: Colors.white, size: 28),
    );
  }
}
