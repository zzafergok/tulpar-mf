import '../../../../core/result/result.dart';
import '../entities/activity_item.dart';
import '../repositories/activity_repository.dart';

class GetRecentActivityUseCase {
  const GetRecentActivityUseCase(this._repository);

  final ActivityRepository _repository;

  Future<Result<List<ActivityItem>>> call() {
    return _repository.getRecentActivity();
  }
}
