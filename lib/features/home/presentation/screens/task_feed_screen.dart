import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/router/app_route_data.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../../domain/entities/task_filter.dart';
import '../../domain/services/task_filter_service.dart';
import '../../../../shared/widgets/modals/add_task_modal.dart';
import '../notifiers/task_feed_controller.dart';
import '../notifiers/task_filter_controller.dart';
import '../widgets/task_feed/task_feed_add_fab.dart';
import '../widgets/task_feed/task_feed_empty_state.dart';
import '../widgets/task_feed/task_feed_filter_action_button.dart';
import '../widgets/task_feed/task_feed_filter_bottom_sheet.dart';
import '../widgets/task_feed/task_feed_quick_filter_section.dart';
import '../widgets/task_feed/task_feed_task_list.dart';

class TaskFeedScreen extends ConsumerWidget {
  const TaskFeedScreen({super.key});

  Future<void> _openFilters(
    BuildContext context,
    WidgetRef ref,
    TaskFilterState filters,
  ) async {
    final nextFilters = await ThemeAwareBottomSheet.showCustom<TaskFilterState>(
      context,
      showHeader: false,
      title: 'Filters',
      contentPadding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      maxHeightFactor: 0.8,
      builder: (context) => TaskFeedFilterBottomSheet(initialFilters: filters),
    );

    if (nextFilters != null) {
      ref.read(taskFilterControllerProvider.notifier).setFilter(nextFilters);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskFeedAsync = ref.watch(taskFeedControllerProvider);
    final taskFeedController = ref.read(taskFeedControllerProvider.notifier);
    final taskFilterState = ref.watch(taskFilterControllerProvider);
    final taskFilterController = ref.read(taskFilterControllerProvider.notifier);
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final mediaPadding = MediaQuery.of(context).padding.bottom;
    final bottomNavInset = mediaPadding > 0 ? mediaPadding * 0.8 : spacing.s4;
    const bottomNavHeight = 64.0;
    const fabSize = 50.0;
    final fabBottomOffset = bottomNavInset + bottomNavHeight + spacing.s2;
    final visibleTasks = TaskFilterService.apply(
      taskFeedAsync.value ?? [],
      taskFilterState,
    );

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: AppAppBar(
        title: Text(
          'Daily Goals',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          TaskFeedFilterActionButton(
            hasActiveFilters: taskFilterState.hasActiveFilters,
            onTap: () => _openFilters(context, ref, taskFilterState),
          ),
          IconButton(
            icon: Icon(
              Icons.notifications_none_rounded,
              color: tokens.accentPrimary,
            ),
            onPressed: () => const NotificationsRouteData().push<void>(context),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              TaskFeedQuickFilterSection(
                selectedFilter: taskFilterState.quickFilter,
                onSelected: taskFilterController.setQuickFilter,
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  switchInCurve: Curves.easeInOut,
                  switchOutCurve: Curves.easeInOut,
                  child: visibleTasks.isEmpty
                      ? TaskFeedEmptyState(
                          key: ValueKey(taskFilterState.animationKey),
                        )
                      : TaskFeedTaskList(
                          key: ValueKey(taskFilterState.animationKey),
                          tasks: visibleTasks,
                          bottomPadding:
                              bottomNavInset +
                              bottomNavHeight +
                              fabSize +
                              spacing.s8,
                          onToggleComplete: taskFeedController.toggleComplete,
                          onArchiveTask: taskFeedController.archiveTask,
                          onDeleteTask: taskFeedController.deleteTask,
                        ),
                ),
              ),
            ],
          ),
          Positioned(
            right: spacing.s6,
            bottom: fabBottomOffset,
            child: TaskFeedAddFab(onTap: () => AddTaskModal.show(context)),
          ),
        ],
      ),
    );
  }
}
