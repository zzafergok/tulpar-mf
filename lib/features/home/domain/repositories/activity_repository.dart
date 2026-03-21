import '../../../../core/result/result.dart';
import '../entities/activity_item.dart';

abstract interface class ActivityRepository {
  Future<Result<List<ActivityItem>>> getRecentActivity();
}
