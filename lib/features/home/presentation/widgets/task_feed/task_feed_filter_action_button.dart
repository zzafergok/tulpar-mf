import 'package:flutter/material.dart';
import '../../../../../core/theme/design_tokens.dart';

class TaskFeedFilterActionButton extends StatelessWidget {
  const TaskFeedFilterActionButton({
    required this.hasActiveFilters,
    required this.onTap,
    super.key,
  });

  final bool hasActiveFilters;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).tokens;

    return IconButton(
      onPressed: onTap,
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(Icons.filter_list_rounded, color: tokens.accentPrimary),
          if (hasActiveFilters)
            Positioned(
              top: 2,
              right: -1,
              child: Container(
                key: const Key('task-filter-badge'),
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: tokens.borderAccent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
