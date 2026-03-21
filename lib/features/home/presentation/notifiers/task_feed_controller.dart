import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final taskFeedControllerProvider =
    NotifierProvider<TaskFeedController, TaskFeedState>(TaskFeedController.new);

enum TaskQuickFilter { allTasks, inProgress, completed, highPriority }

enum TaskPriority { all, high, medium, low }

enum TaskStatusFilter { all, notStarted, inProgress, completed }

enum TaskWorkflowStatus { notStarted, inProgress }

enum TaskTimeOfDayFilter { all, morning, afternoon, evening }

@immutable
class TaskFilterState {
  const TaskFilterState({
    this.quickFilter = TaskQuickFilter.allTasks,
    this.priority = TaskPriority.all,
    this.status = TaskStatusFilter.all,
    this.timeOfDay = TaskTimeOfDayFilter.all,
  });

  final TaskQuickFilter quickFilter;
  final TaskPriority priority;
  final TaskStatusFilter status;
  final TaskTimeOfDayFilter timeOfDay;

  TaskFilterState copyWith({
    TaskQuickFilter? quickFilter,
    TaskPriority? priority,
    TaskStatusFilter? status,
    TaskTimeOfDayFilter? timeOfDay,
  }) {
    return TaskFilterState(
      quickFilter: quickFilter ?? this.quickFilter,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      timeOfDay: timeOfDay ?? this.timeOfDay,
    );
  }

  bool get hasActiveFilters =>
      quickFilter != TaskQuickFilter.allTasks ||
      priority != TaskPriority.all ||
      status != TaskStatusFilter.all ||
      timeOfDay != TaskTimeOfDayFilter.all;

  String get animationKey =>
      '${quickFilter.name}-${priority.name}-${status.name}-${timeOfDay.name}';
}

@immutable
class TaskItemModel {
  const TaskItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.timeLabel,
    required this.hour,
    required this.icon,
    required this.iconColor,
    required this.priority,
    required this.workflowStatus,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final String timeLabel;
  final int hour;
  final IconData icon;
  final Color iconColor;
  final TaskPriority priority;
  final TaskWorkflowStatus workflowStatus;
  final bool isCompleted;

  TaskItemModel copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? timeLabel,
    int? hour,
    IconData? icon,
    Color? iconColor,
    TaskPriority? priority,
    TaskWorkflowStatus? workflowStatus,
    bool? isCompleted,
  }) {
    return TaskItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      timeLabel: timeLabel ?? this.timeLabel,
      hour: hour ?? this.hour,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      priority: priority ?? this.priority,
      workflowStatus: workflowStatus ?? this.workflowStatus,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

@immutable
class TaskFeedState {
  const TaskFeedState({
    required this.tasks,
    this.filters = const TaskFilterState(),
  });

  final List<TaskItemModel> tasks;
  final TaskFilterState filters;

  TaskFeedState copyWith({
    List<TaskItemModel>? tasks,
    TaskFilterState? filters,
  }) {
    return TaskFeedState(
      tasks: tasks ?? this.tasks,
      filters: filters ?? this.filters,
    );
  }

  bool get hasActiveFilters => filters.hasActiveFilters;

  List<TaskItemModel> get visibleTasks => tasks
      .where((task) => _matchesFilter(task, filters))
      .toList(growable: false);
}

class TaskFeedController extends Notifier<TaskFeedState> {
  @override
  TaskFeedState build() => const TaskFeedState(tasks: _seedTasks);

  void setFilter(TaskFilterState nextFilters) {
    state = state.copyWith(filters: nextFilters);
  }

  void setQuickFilter(TaskQuickFilter quickFilter) {
    state = state.copyWith(
      filters: state.filters.copyWith(quickFilter: quickFilter),
    );
  }

  void resetFilters() {
    state = state.copyWith(filters: const TaskFilterState());
  }

  void toggleComplete(String taskId) {
    state = state.copyWith(
      tasks: [
        for (final task in state.tasks)
          if (task.id == taskId)
            task.copyWith(isCompleted: !task.isCompleted)
          else
            task,
      ],
    );
  }

  void deleteTask(String taskId) {
    state = state.copyWith(
      tasks: state.tasks
          .where((task) => task.id != taskId)
          .toList(growable: false),
    );
  }

  void archiveTask(String taskId) {
    state = state.copyWith(
      tasks: state.tasks
          .where((task) => task.id != taskId)
          .toList(growable: false),
    );
  }
}

bool _matchesFilter(TaskItemModel task, TaskFilterState filters) {
  final matchesQuickFilter = switch (filters.quickFilter) {
    TaskQuickFilter.allTasks => true,
    TaskQuickFilter.inProgress =>
      !task.isCompleted && task.workflowStatus == TaskWorkflowStatus.inProgress,
    TaskQuickFilter.completed => task.isCompleted,
    TaskQuickFilter.highPriority => task.priority == TaskPriority.high,
  };

  final matchesPriority = switch (filters.priority) {
    TaskPriority.all => true,
    TaskPriority.high => task.priority == TaskPriority.high,
    TaskPriority.medium => task.priority == TaskPriority.medium,
    TaskPriority.low => task.priority == TaskPriority.low,
  };

  final matchesStatus = switch (filters.status) {
    TaskStatusFilter.all => true,
    TaskStatusFilter.completed => task.isCompleted,
    TaskStatusFilter.notStarted =>
      !task.isCompleted && task.workflowStatus == TaskWorkflowStatus.notStarted,
    TaskStatusFilter.inProgress =>
      !task.isCompleted && task.workflowStatus == TaskWorkflowStatus.inProgress,
  };

  final matchesTimeOfDay = switch (filters.timeOfDay) {
    TaskTimeOfDayFilter.all => true,
    TaskTimeOfDayFilter.morning => task.hour < 12,
    TaskTimeOfDayFilter.afternoon => task.hour >= 12 && task.hour < 17,
    TaskTimeOfDayFilter.evening => task.hour >= 17,
  };

  return matchesQuickFilter &&
      matchesPriority &&
      matchesStatus &&
      matchesTimeOfDay;
}

const _seedTasks = [
  TaskItemModel(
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
  TaskItemModel(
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
  TaskItemModel(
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
  TaskItemModel(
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
  TaskItemModel(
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
  TaskItemModel(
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
