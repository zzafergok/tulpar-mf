import '../entities/task_item.dart';
import '../repositories/task_repository.dart';

class GetTasksUseCase {
  const GetTasksUseCase(this._repository);

  final TaskRepository _repository;

  Future<List<TaskItem>> execute() => _repository.getTasks();
}
