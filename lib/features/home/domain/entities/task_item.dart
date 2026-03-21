import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'task_filter.dart';

part 'task_item.freezed.dart';

@freezed
abstract class TaskItem with _$TaskItem {
  const factory TaskItem({
    required String id,
    required String title,
    required String subtitle,
    required String timeLabel,
    required int hour,
    required IconData icon,
    required Color iconColor,
    required TaskPriority priority,
    required TaskWorkflowStatus workflowStatus,
    @Default(false) bool isCompleted,
  }) = _TaskItem;
}
