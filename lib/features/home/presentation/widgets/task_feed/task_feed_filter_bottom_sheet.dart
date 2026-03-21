import 'package:flutter/material.dart';
import '../../../../../core/theme/design_tokens.dart';
import '../../../domain/entities/task_filter.dart';
import 'task_feed_filter_chip.dart';

class TaskFeedFilterBottomSheet extends StatefulWidget {
  const TaskFeedFilterBottomSheet({required this.initialFilters, super.key});

  final TaskFilterState initialFilters;

  @override
  State<TaskFeedFilterBottomSheet> createState() => _TaskFilterBottomSheetState();
}

class _TaskFilterBottomSheetState extends State<TaskFeedFilterBottomSheet> {
  late TaskFilterState _draftFilters;

  @override
  void initState() {
    super.initState();
    _draftFilters = widget.initialFilters;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BottomSheetSection(
            title: 'PRIORITY',
            isFirst: true,
            child: _FilterWrapGroup(
              children: [
                TaskFeedFilterChip(
                  label: 'All Priorities',
                  isSelected: _draftFilters.priority == TaskPriority.all,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        priority: TaskPriority.all,
                      );
                    });
                  },
                ),
                TaskFeedFilterChip(
                  label: 'High',
                  isSelected: _draftFilters.priority == TaskPriority.high,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        priority: TaskPriority.high,
                      );
                    });
                  },
                ),
                TaskFeedFilterChip(
                  label: 'Medium',
                  isSelected: _draftFilters.priority == TaskPriority.medium,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        priority: TaskPriority.medium,
                      );
                    });
                  },
                ),
                TaskFeedFilterChip(
                  label: 'Low',
                  isSelected: _draftFilters.priority == TaskPriority.low,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        priority: TaskPriority.low,
                      );
                    });
                  },
                ),
              ],
            ),
          ),
          _BottomSheetSection(
            title: 'STATUS',
            child: _FilterWrapGroup(
              children: [
                TaskFeedFilterChip(
                  label: 'All',
                  isSelected: _draftFilters.status == TaskStatusFilter.all,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        status: TaskStatusFilter.all,
                      );
                    });
                  },
                ),
                TaskFeedFilterChip(
                  label: 'Not Started',
                  isSelected:
                      _draftFilters.status == TaskStatusFilter.notStarted,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        status: TaskStatusFilter.notStarted,
                      );
                    });
                  },
                ),
                TaskFeedFilterChip(
                  label: 'In Progress',
                  isSelected:
                      _draftFilters.status == TaskStatusFilter.inProgress,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        status: TaskStatusFilter.inProgress,
                      );
                    });
                  },
                ),
                TaskFeedFilterChip(
                  label: 'Completed',
                  isSelected:
                      _draftFilters.status == TaskStatusFilter.completed,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        status: TaskStatusFilter.completed,
                      );
                    });
                  },
                ),
              ],
            ),
          ),
          _BottomSheetSection(
            title: 'TIME OF DAY',
            child: _FilterWrapGroup(
              children: [
                TaskFeedFilterChip(
                  label: 'Morning',
                  isSelected:
                      _draftFilters.timeOfDay == TaskTimeOfDayFilter.morning,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        timeOfDay: TaskTimeOfDayFilter.morning,
                      );
                    });
                  },
                ),
                TaskFeedFilterChip(
                  label: 'Afternoon',
                  isSelected:
                      _draftFilters.timeOfDay == TaskTimeOfDayFilter.afternoon,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        timeOfDay: TaskTimeOfDayFilter.afternoon,
                      );
                    });
                  },
                ),
                TaskFeedFilterChip(
                  label: 'Evening',
                  isSelected:
                      _draftFilters.timeOfDay == TaskTimeOfDayFilter.evening,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        timeOfDay: TaskTimeOfDayFilter.evening,
                      );
                    });
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: spacing.s5),
          Row(
            children: [
              Flexible(
                flex: 3,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).pop(const TaskFilterState());
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(
                      color: tokens.taskFilterChipUnselectedBorder,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    'Reset',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: tokens.taskFilterChipUnselectedText,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 7,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop(_draftFilters);
                  },
                  iconAlignment: IconAlignment.end,
                  style: FilledButton.styleFrom(
                    backgroundColor: tokens.borderAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    shadowColor: tokens.borderAccent.withValues(alpha: 0.38),
                    elevation: 0,
                  ),
                  icon: const Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                  label: Text(
                    'Apply Filters',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilterWrapGroup extends StatelessWidget {
  const _FilterWrapGroup({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Wrap(spacing: 8, runSpacing: 8, children: children);
  }
}

class _BottomSheetSection extends StatelessWidget {
  const _BottomSheetSection({
    required this.title,
    required this.child,
    this.isFirst = false,
  });

  final String title;
  final Widget child;
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: isFirst ? 0 : 20),
        Text(
          title,
          style: theme.textTheme.labelSmall?.copyWith(
            color: tokens.textTertiary,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}
