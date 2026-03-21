import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/theme/app_theme.dart';
import 'package:flutter_template/features/home/presentation/notifiers/task_feed_controller.dart';
import 'package:flutter_template/features/home/presentation/notifiers/task_filter_controller.dart';
import 'package:flutter_template/features/home/domain/entities/task_filter.dart';
import 'package:flutter_template/features/home/domain/entities/task_item.dart';
import 'package:flutter_template/features/home/presentation/screens/task_feed_screen.dart';
import 'package:flutter_test/flutter_test.dart';

const _firstTask = TaskItem(
  id: 'task-a',
  title: 'Write release notes',
  subtitle: 'Publishing',
  timeLabel: '09:00 AM',
  hour: 9,
  icon: Icons.edit_note_rounded,
  iconColor: Color(0xFF7C6FEE),
  priority: TaskPriority.high,
  workflowStatus: TaskWorkflowStatus.inProgress,
);

const _secondTask = TaskItem(
  id: 'task-b',
  title: 'Review analytics',
  subtitle: 'Operations',
  timeLabel: '02:30 PM',
  hour: 14,
  icon: Icons.analytics_rounded,
  iconColor: Color(0xFF22D3A5),
  priority: TaskPriority.medium,
  workflowStatus: TaskWorkflowStatus.notStarted,
);

void main() {
  Future<void> pumpScreen(
    WidgetTester tester, {
    required AsyncValue<List<TaskItem>> initialFeedState,
    TaskFilterState initialFilterState = const TaskFilterState(),
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taskFeedControllerProvider.overrideWith(
            () => _TestTaskFeedController(initialFeedState),
          ),
          taskFilterControllerProvider.overrideWith(
            () => _TestTaskFilterController(initialFilterState),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          home: const TaskFeedScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();
  }

  ProviderContainer containerOf(WidgetTester tester) {
    return ProviderScope.containerOf(
      tester.element(find.byType(TaskFeedScreen)),
    );
  }

  testWidgets('renders task list when tasks are present', (tester) async {
    await pumpScreen(
      tester,
      initialFeedState: const AsyncData([_firstTask, _secondTask]),
    );

    expect(find.text(_firstTask.title), findsOneWidget);
    expect(find.text(_secondTask.title), findsOneWidget);
  });

  testWidgets('shows empty state when no tasks match filter', (tester) async {
    await pumpScreen(
      tester,
      initialFeedState: const AsyncData([_firstTask, _secondTask]),
      initialFilterState: const TaskFilterState(quickFilter: TaskQuickFilter.completed),
    );

    expect(find.text('No tasks match these filters'), findsOneWidget);
    expect(find.text(_firstTask.title), findsNothing);
    expect(find.text(_secondTask.title), findsNothing);
  });

  testWidgets('toggles task completion on tap', (tester) async {
    await pumpScreen(
      tester,
      initialFeedState: const AsyncData([_firstTask, _secondTask]),
    );

    final container = containerOf(tester);

    expect(
      container.read(taskFeedControllerProvider).value!.first.isCompleted,
      isFalse,
    );

    await tester.tap(find.text(_firstTask.title));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(
      container.read(taskFeedControllerProvider).value!.first.isCompleted,
      isTrue,
    );
    expect(find.text('Done'), findsOneWidget);
  });

  testWidgets('filter badge appears when active filter is set', (tester) async {
    await pumpScreen(
      tester,
      initialFeedState: const AsyncData([_firstTask, _secondTask]),
    );

    expect(find.byIcon(Icons.filter_list_rounded), findsOneWidget);
    expect(find.byKey(const Key('task-filter-badge')), findsNothing);

    final container = containerOf(tester);
    container
        .read(taskFilterControllerProvider.notifier)
        .setFilter(const TaskFilterState(priority: TaskPriority.high));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('task-filter-badge')), findsOneWidget);
  });
}

class _TestTaskFeedController extends TaskFeedController {
  _TestTaskFeedController(this.initialFeedState);

  final AsyncValue<List<TaskItem>> initialFeedState;

  @override
  FutureOr<List<TaskItem>> build() => initialFeedState.value ?? [];

  @override
  Future<void> toggleComplete(String taskId) async {
    final currentTasks = state.value ?? [];
    final task = currentTasks.firstWhere((TaskItem t) => t.id == taskId);
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);

    state = AsyncData([
      for (final t in currentTasks)
        if (t.id == taskId) updatedTask else t,
    ]);
  }
}

class _TestTaskFilterController extends TaskFilterController {
  _TestTaskFilterController(this.initialFilterState);

  final TaskFilterState initialFilterState;

  @override
  TaskFilterState build() => initialFilterState;

  @override
  void setFilter(TaskFilterState nextFilters) {
    state = nextFilters;
  }
}
