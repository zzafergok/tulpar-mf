import 'package:flutter_template/core/result/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/failure_exception.dart';
import '../../domain/entities/priority_task.dart';
import '../providers/home_providers.dart';

part 'priority_tasks_controller.g.dart';

@riverpod
class PriorityTasksController extends _$PriorityTasksController {
  @override
  Future<List<PriorityTask>> build() async {
    return _load();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }

  Future<List<PriorityTask>> _load() async {
    final result = await ref
        .read(getPriorityTasksUseCaseProvider)
        .call();

    return switch (result) {
      ResultSuccess<List<PriorityTask>>(:final data) => data,
      ResultFailure<List<PriorityTask>>(:final failure) =>
        throw FailureException(failure),
    };
  }
}
