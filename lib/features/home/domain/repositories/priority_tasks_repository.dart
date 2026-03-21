import '../../../../core/result/result.dart';
import '../entities/priority_task.dart';

abstract interface class PriorityTasksRepository {
  Future<Result<List<PriorityTask>>> getPriorityTasks();
}
