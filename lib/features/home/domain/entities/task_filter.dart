import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_filter.freezed.dart';

enum TaskQuickFilter { allTasks, inProgress, completed, highPriority }

enum TaskPriority { all, high, medium, low }

enum TaskStatusFilter { all, notStarted, inProgress, completed }

enum TaskWorkflowStatus { notStarted, inProgress }

enum TaskTimeOfDayFilter { all, morning, afternoon, evening }

@freezed
abstract class TaskFilterState with _$TaskFilterState {
  const factory TaskFilterState({
    @Default(TaskQuickFilter.allTasks) TaskQuickFilter quickFilter,
    @Default(TaskPriority.all) TaskPriority priority,
    @Default(TaskStatusFilter.all) TaskStatusFilter status,
    @Default(TaskTimeOfDayFilter.all) TaskTimeOfDayFilter timeOfDay,
  }) = _TaskFilterState;

  const TaskFilterState._();

  bool get hasActiveFilters =>
      quickFilter != TaskQuickFilter.allTasks ||
      priority != TaskPriority.all ||
      status != TaskStatusFilter.all ||
      timeOfDay != TaskTimeOfDayFilter.all;

  String get animationKey =>
      '${quickFilter.name}-${priority.name}-${status.name}-${timeOfDay.name}';
}
