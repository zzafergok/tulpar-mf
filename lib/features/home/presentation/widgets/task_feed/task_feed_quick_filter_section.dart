import 'package:flutter/material.dart';
import '../../../../../core/theme/design_tokens.dart';
import '../../../domain/entities/task_filter.dart';
import 'task_feed_filter_chip.dart';

class TaskFeedQuickFilterSection extends StatelessWidget {
  const TaskFeedQuickFilterSection({
    required this.selectedFilter,
    required this.onSelected,
    super.key,
  });

  final TaskQuickFilter selectedFilter;
  final ValueChanged<TaskQuickFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return SizedBox(
      height: 64,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: spacing.s6,
          vertical: spacing.s3,
        ),
        children: [
          TaskFeedFilterChip(
            label: 'All Tasks',
            isSelected: selectedFilter == TaskQuickFilter.allTasks,
            onTap: () => onSelected(TaskQuickFilter.allTasks),
          ),
          SizedBox(width: spacing.s2),
          TaskFeedFilterChip(
            label: 'In Progress',
            isSelected: selectedFilter == TaskQuickFilter.inProgress,
            onTap: () => onSelected(TaskQuickFilter.inProgress),
          ),
          SizedBox(width: spacing.s2),
          TaskFeedFilterChip(
            label: 'Completed',
            isSelected: selectedFilter == TaskQuickFilter.completed,
            onTap: () => onSelected(TaskQuickFilter.completed),
          ),
          SizedBox(width: spacing.s2),
          TaskFeedFilterChip(
            label: 'High Priority',
            isSelected: selectedFilter == TaskQuickFilter.highPriority,
            onTap: () => onSelected(TaskQuickFilter.highPriority),
          ),
        ],
      ),
    );
  }
}
