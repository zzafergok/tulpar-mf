import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/failure_exception.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/task_item.dart';
import '../providers/task_providers.dart';

part 'task_feed_controller.g.dart';

@riverpod
class TaskFeedController extends _$TaskFeedController {
  @override
  FutureOr<List<TaskItem>> build() async {
    final result = await ref.watch(getTasksUseCaseProvider).execute();
    return switch (result) {
      ResultSuccess<List<TaskItem>>(:final data) => data,
      ResultFailure<List<TaskItem>>(:final failure) =>
        throw FailureException(failure),
    };
  }

  Future<void> toggleComplete(String taskId) async {
    final prev = state;
    final currentTasks = state.value ?? [];
    try {
      final task = currentTasks.firstWhere((TaskItem t) => t.id == taskId);
      final updatedTask = task.copyWith(isCompleted: !task.isCompleted);

      state = AsyncData([
        for (final TaskItem t in currentTasks)
          if (t.id == taskId) updatedTask else t,
      ]);

      final result =
          await ref.read(updateTaskUseCaseProvider).execute(updatedTask);

      if (result is ResultFailure<void>) {
        state = prev;
      }
    } catch (e) {
      state = prev; // rollback
    }
  }

  Future<void> archiveTask(String taskId) async {
    return deleteTask(taskId);
  }

  Future<void> deleteTask(String taskId) async {
    final prev = state;
    final currentTasks = state.value ?? [];
    try {
      state = AsyncData(
        currentTasks
            .where((TaskItem t) => t.id != taskId)
            .toList(growable: false),
      );
      final result = await ref.read(deleteTaskUseCaseProvider).execute(taskId);

      if (result is ResultFailure<void>) {
        state = prev;
      }
    } catch (e) {
      state = prev; // rollback
    }
  }
}

