import 'package:flutter/material.dart';
import '../../domain/entities/task_filter.dart';
import '../../domain/entities/task_item.dart';
import '../../domain/repositories/task_repository.dart';

class InMemoryTaskRepository implements TaskRepository {
  final List<TaskItem> _tasks = [
    const TaskItem(
      id: 'task-1',
      title: 'Finalize UI Mockups',
      subtitle: 'Design System',
      timeLabel: '10:00 AM',
      hour: 10,
      icon: Icons.auto_awesome_rounded,
      iconColor: Color(0xFF7C6FEE),
      priority: TaskPriority.high,
      workflowStatus: TaskWorkflowStatus.inProgress,
    ),
    const TaskItem(
      id: 'task-2',
      title: 'Analytics Review',
      subtitle: 'Q3 Growth Strategy',
      timeLabel: '11:30 AM',
      hour: 11,
      icon: Icons.analytics_rounded,
      iconColor: Color(0xFF22D3A5),
      priority: TaskPriority.medium,
      workflowStatus: TaskWorkflowStatus.inProgress,
    ),
    const TaskItem(
      id: 'task-3',
      title: 'Core Engine Logic',
      subtitle: 'Backend Architecture',
      timeLabel: '01:15 PM',
      hour: 13,
      icon: Icons.code_rounded,
      iconColor: Color(0xFFFFB961),
      priority: TaskPriority.high,
      workflowStatus: TaskWorkflowStatus.inProgress,
    ),
    const TaskItem(
      id: 'task-4',
      title: 'Icon Set Refresh',
      subtitle: 'Visual Identity',
      timeLabel: '02:00 PM',
      hour: 14,
      icon: Icons.brush_rounded,
      iconColor: Color(0xFF7C6FEE),
      priority: TaskPriority.medium,
      workflowStatus: TaskWorkflowStatus.notStarted,
    ),
    const TaskItem(
      id: 'task-5',
      title: 'Sync with Engineers',
      subtitle: 'Handover Session',
      timeLabel: '04:30 PM',
      hour: 16,
      icon: Icons.groups_rounded,
      iconColor: Color(0xFF22D3A5),
      priority: TaskPriority.low,
      workflowStatus: TaskWorkflowStatus.inProgress,
    ),
    const TaskItem(
      id: 'task-6',
      title: 'Review Components',
      subtitle: 'Documentation',
      timeLabel: '06:10 PM',
      hour: 18,
      icon: Icons.check_circle_rounded,
      iconColor: Color(0xFFA8A7BE),
      priority: TaskPriority.medium,
      workflowStatus: TaskWorkflowStatus.inProgress,
      isCompleted: true,
    ),
  ];

  @override
  Future<List<TaskItem>> getTasks() async {
    // Simulate network delay
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return List.unmodifiable(_tasks);
  }

  @override
  Future<void> updateTask(TaskItem task) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _tasks.removeWhere((task) => task.id == id);
  }
}
