import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/result/result.dart';
import '../entities/task_item.dart';
import '../repositories/task_repository.dart';

class GetTasksUseCase {
  const GetTasksUseCase(this._repository);

  final TaskRepository _repository;

  Future<Result<List<TaskItem>>> execute() async {
    try {
      final tasks = await _repository.getTasks();
      return Result.success(tasks);
    } catch (e) {
      return Result.failure(mapErrorToFailure(e));
    }
  }
}
