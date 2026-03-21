import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_template/features/home/domain/entities/task_filter.dart';
import 'package:flutter_template/features/home/domain/entities/task_item.dart';
import 'package:flutter_template/features/home/domain/services/task_filter_service.dart';

void main() {
  final tasks = [
    const TaskItem(
      id: '1',
      title: 'Task 1',
      subtitle: 'Subtitle 1',
      timeLabel: '09:00',
      hour: 9,
      iconKey: 'icon',
      iconColorHex: '#000000',
      priority: TaskPriority.high,
      workflowStatus: TaskWorkflowStatus.inProgress,
      isCompleted: false,
    ),
    const TaskItem(
      id: '2',
      title: 'Task 2',
      subtitle: 'Subtitle 2',
      timeLabel: '13:00',
      hour: 13,
      iconKey: 'icon',
      iconColorHex: '#000000',
      priority: TaskPriority.medium,
      workflowStatus: TaskWorkflowStatus.inProgress,
      isCompleted: true,
    ),
    const TaskItem(
      id: '3',
      title: 'Task 3',
      subtitle: 'Subtitle 3',
      timeLabel: '10:00',
      hour: 10,
      iconKey: 'icon',
      iconColorHex: '#000000',
      priority: TaskPriority.low,
      workflowStatus: TaskWorkflowStatus.notStarted,
      isCompleted: false,
    ),
    const TaskItem(
      id: '4',
      title: 'Task 4',
      subtitle: 'Subtitle 4',
      timeLabel: '17:00',
      hour: 17,
      iconKey: 'icon',
      iconColorHex: '#000000',
      priority: TaskPriority.high,
      workflowStatus: TaskWorkflowStatus.inProgress,
      isCompleted: false,
    ),
  ];

  group('TaskFilterService', () {
    test('allTasks quick filter returns all tasks', () {
      const filters = TaskFilterState(quickFilter: TaskQuickFilter.allTasks);
      final result = TaskFilterService.apply(tasks, filters);
      expect(result.length, 4);
    });

    test('inProgress filter excludes completed tasks', () {
      const filters = TaskFilterState(quickFilter: TaskQuickFilter.inProgress);
      final result = TaskFilterService.apply(tasks, filters);
      // Task 1 and 4 are inProgress and not completed.
      // Task 2 is inProgress but completed.
      // Task 3 is notStarted.
      expect(result.length, 2);
      expect(result.every((t) => t.id == '1' || t.id == '4'), isTrue);
    });

    test('highPriority filter returns only TaskPriority.high tasks', () {
      const filters = TaskFilterState(quickFilter: TaskQuickFilter.highPriority);
      final result = TaskFilterService.apply(tasks, filters);
      expect(result.length, 2);
      expect(result.every((t) => t.priority == TaskPriority.high), isTrue);
    });

    test('morning time filter returns only tasks with hour < 12', () {
      const filters = TaskFilterState(timeOfDay: TaskTimeOfDayFilter.morning);
      final result = TaskFilterService.apply(tasks, filters);
      // Task 1 (9) and Task 3 (10)
      expect(result.length, 2);
      expect(result.every((t) => t.hour < 12), isTrue);
    });

    test('combined priority + status filter behaves correctly', () {
      const filters = TaskFilterState(
        priority: TaskPriority.high,
        status: TaskStatusFilter.inProgress,
      );
      final result = TaskFilterService.apply(tasks, filters);
      // Task 1 and 4 are high priority and inProgress (not completed).
      expect(result.length, 2);
      expect(result.every((t) => t.id == '1' || t.id == '4'), isTrue);
    });
  });
}
