import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/task_filter.dart';

part 'task_filter_controller.g.dart';

@riverpod
class TaskFilterController extends _$TaskFilterController {
  @override
  TaskFilterState build() => const TaskFilterState();

  void setFilter(TaskFilterState nextFilters) {
    state = nextFilters;
  }

  void setQuickFilter(TaskQuickFilter quickFilter) {
    state = state.copyWith(quickFilter: quickFilter);
  }

  void resetFilters() {
    state = const TaskFilterState();
  }
}
