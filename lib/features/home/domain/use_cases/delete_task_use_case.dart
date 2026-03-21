import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/result/result.dart';
import '../repositories/task_repository.dart';

class DeleteTaskUseCase {
  const DeleteTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<Result<void>> execute(String id) async {
    try {
      await _repository.deleteTask(id);
      return const Result.success(null);
    } catch (e) {
      return Result.failure(mapErrorToFailure(e));
    }
  }
}
