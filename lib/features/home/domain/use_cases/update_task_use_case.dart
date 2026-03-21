import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/result/result.dart';
import '../entities/task_item.dart';
import '../repositories/task_repository.dart';

class UpdateTaskUseCase {
  const UpdateTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<Result<void>> execute(TaskItem task) async {
    try {
      await _repository.updateTask(task);
      return const Result.success(null);
    } catch (e) {
      return Result.failure(mapErrorToFailure(e));
    }
  }
}
