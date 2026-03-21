import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/index.dart';
import '../../data/repositories/in_memory_activity_repository.dart';
import '../../data/repositories/in_memory_priority_tasks_repository.dart';
import '../../domain/entities/activity_item.dart';
import '../../domain/entities/priority_task.dart';
import '../../domain/repositories/activity_repository.dart';
import '../../domain/repositories/priority_tasks_repository.dart';
import '../../domain/use_cases/get_priority_tasks_use_case.dart';
import '../../domain/use_cases/get_recent_activity_use_case.dart';
import '../notifiers/priority_tasks_controller.dart';
import '../notifiers/recent_activity_controller.dart';

// ─── Repository providers ────────────────────────────────────────────────────

final activityRepositoryProvider = Provider<ActivityRepository>((ref) {
  return const InMemoryActivityRepository();
});

final priorityTasksRepositoryProvider = Provider<PriorityTasksRepository>((ref) {
  return const InMemoryPriorityTasksRepository();
});

// ─── Use case providers ───────────────────────────────────────────────────────

final getRecentActivityUseCaseProvider = Provider<GetRecentActivityUseCase>((ref) {
  return GetRecentActivityUseCase(ref.watch(activityRepositoryProvider));
});

final getPriorityTasksUseCaseProvider = Provider<GetPriorityTasksUseCase>((ref) {
  return GetPriorityTasksUseCase(ref.watch(priorityTasksRepositoryProvider));
});

// ─── Derived AsyncViewState providers ─────────────────────────────────────────

final recentActivityViewStateProvider =
    Provider<AsyncViewState<List<ActivityItem>>>((ref) {
  return ref.watch(recentActivityControllerProvider).toViewState();
});

final priorityTasksViewStateProvider =
    Provider<AsyncViewState<List<PriorityTask>>>((ref) {
  return ref.watch(priorityTasksControllerProvider).toViewState();
});
