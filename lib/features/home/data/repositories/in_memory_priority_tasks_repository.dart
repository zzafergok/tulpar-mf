import '../../../../core/result/result.dart';
import '../../domain/entities/priority_task.dart';
import '../../domain/repositories/priority_tasks_repository.dart';

class InMemoryPriorityTasksRepository implements PriorityTasksRepository {
  const InMemoryPriorityTasksRepository();

  static const List<PriorityTask> _tasks = [
    PriorityTask(
      id: 'task-001',
      title: 'Finalize design system tokens',
      project: 'Design System',
      scheduledTime: '09:00 AM',
      isPriority: true,
    ),
    PriorityTask(
      id: 'task-002',
      title: 'Connect profile screen to API',
      project: 'Backend Integration',
      scheduledTime: '11:30 AM',
      isPriority: true,
    ),
    PriorityTask(
      id: 'task-003',
      title: 'Write integration smoke tests',
      project: 'QA',
      scheduledTime: '02:00 PM',
      isPriority: true,
    ),
    PriorityTask(
      id: 'task-004',
      title: 'Update platform metadata',
      project: 'Release Prep',
      scheduledTime: '04:30 PM',
      isPriority: false,
    ),
  ];

  @override
  Future<Result<List<PriorityTask>>> getPriorityTasks() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return const Result.success(_tasks);
  }
}
