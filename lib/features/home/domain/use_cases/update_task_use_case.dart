import '../entities/task_item.dart';
import '../repositories/task_repository.dart';

class UpdateTaskUseCase {
  const UpdateTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<void> execute(TaskItem task) => _repository.updateTask(task);
}
