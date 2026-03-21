import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../../../../../core/theme/design_tokens.dart';
import '../../../../../core/widgets/index.dart';
import '../../../domain/entities/task_item.dart';
import 'task_feed_task_card.dart';

class TaskFeedTaskList extends StatelessWidget {
  const TaskFeedTaskList({
    required this.tasks,
    required this.bottomPadding,
    required this.onToggleComplete,
    required this.onArchiveTask,
    required this.onDeleteTask,
    super.key,
  });

  final List<TaskItem> tasks;
  final double bottomPadding;
  final ValueChanged<String> onToggleComplete;
  final ValueChanged<String> onArchiveTask;
  final ValueChanged<String> onDeleteTask;

  @override
  Widget build(BuildContext context) {
    return SlidableAutoCloseBehavior(
      child: ListView.separated(
        padding: EdgeInsets.fromLTRB(16, 12, 16, bottomPadding),
        itemCount: tasks.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final task = tasks[index];
          return AppSlidableItem(
            key: ValueKey(task.id),
            groupTag: 'daily-goals-list',
            startActions: [
              AppSlidableActionSpec(
                backgroundColor: task.isCompleted
                    ? Theme.of(context).tokens.borderAccent
                    : Theme.of(context).tokens.semanticSuccess,
                icon: task.isCompleted
                    ? Icons.undo_rounded
                    : Icons.check_rounded,
                label: task.isCompleted ? 'Undo' : 'Done',
                onPressed: () => onToggleComplete(task.id),
              ),
            ],
            endActions: [
              AppSlidableActionSpec(
                backgroundColor: Theme.of(
                  context,
                ).tokens.taskSwipeArchiveBackground,
                icon: Icons.archive_outlined,
                label: 'Archive',
                removeOnPress: true,
                onPressed: () => onArchiveTask(task.id),
              ),
              AppSlidableActionSpec(
                backgroundColor: Theme.of(
                  context,
                ).tokens.taskSwipeDeleteBackground,
                icon: Icons.delete_outline_rounded,
                label: 'Delete',
                removeOnPress: true,
                onPressed: () => onDeleteTask(task.id),
              ),
            ],
            child: TaskFeedTaskCard(
              task: task,
              onTap: () => onToggleComplete(task.id),
            ),
          );
        },
      ),
    );
  }
}
