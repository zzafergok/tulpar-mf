import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/priority_task.dart';
import './priority_task_item.dart';
import './section_header.dart';

/// A section displaying priority tasks.
class PriorityTasksSection extends StatelessWidget {
  const PriorityTasksSection({
    required this.tasksState,
    required this.accentForIndex,
    super.key,
  });

  final AsyncViewState<List<PriorityTask>> tasksState;
  final Color Function(int) accentForIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: l10n.homePriorityTasksTitle),
        SizedBox(height: spacing.s4),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.s6),
          child: AsyncViewStateBuilder<List<PriorityTask>>(
            state: tasksState,
            loadingBuilder: (_) => const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              ),
            ),
            emptyBuilder: (_) => const SizedBox.shrink(),
            errorBuilder: (_, __) => const SizedBox.shrink(),
            dataBuilder: (tasks) => Column(
              children: tasks.asMap().entries.map((entry) {
                final index = entry.key;
                final task = entry.value;
                final color = task.isPriority
                    ? accentForIndex(index)
                    : tokens.textTertiary.withValues(alpha: 0.3);

                return PriorityTaskItem(
                  title: task.title,
                  project: task.project,
                  time: task.scheduledTime,
                  color: color,
                  isFirst: index == 0,
                  isLast: index == tasks.length - 1,
                  isDimmed: !task.isPriority,
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
