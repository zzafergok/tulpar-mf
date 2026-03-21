import '../../../../core/result/result.dart';
import '../entities/priority_task.dart';
import '../repositories/priority_tasks_repository.dart';

class GetPriorityTasksUseCase {
  const GetPriorityTasksUseCase(this._repository);

  final PriorityTasksRepository _repository;

  Future<Result<List<PriorityTask>>> call() {
    return _repository.getPriorityTasks();
  }
}
