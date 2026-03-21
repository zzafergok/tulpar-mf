import '../../../../core/result/result.dart';
import '../../domain/entities/activity_item.dart';
import '../../domain/repositories/activity_repository.dart';

class InMemoryActivityRepository implements ActivityRepository {
  const InMemoryActivityRepository();

  static const List<ActivityItem> _items = [
    ActivityItem(
      id: 'activity-001',
      title: 'AI Model Deployed',
      subtitle: 'Gemini 2.0 Flash endpoint is now live.',
      timeAgo: '2h ago',
      iconKey: 'auto_awesome',
    ),
    ActivityItem(
      id: 'activity-002',
      title: 'Feature Layer Added',
      subtitle: 'Separated data, domain, and presentation.',
      timeAgo: '5h ago',
      iconKey: 'layers',
    ),
    ActivityItem(
      id: 'activity-003',
      title: 'CI Tests Passed',
      subtitle: 'Unit, widget & integration smoke tests green.',
      timeAgo: '1d ago',
      iconKey: 'storage',
    ),
  ];

  @override
  Future<Result<List<ActivityItem>>> getRecentActivity() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return const Result.success(_items);
  }
}
