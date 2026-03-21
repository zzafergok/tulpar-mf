import 'package:freezed_annotation/freezed_annotation.dart';

part 'priority_task.freezed.dart';

@freezed
sealed class PriorityTask with _$PriorityTask {
  const factory PriorityTask({
    required String id,
    required String title,
    required String project,
    required String scheduledTime,
    required bool isPriority,
  }) = _PriorityTask;
}
