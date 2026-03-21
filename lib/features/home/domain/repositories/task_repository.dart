import '../entities/task_item.dart';

abstract interface class TaskRepository {
  Future<List<TaskItem>> getTasks();
  Future<void> updateTask(TaskItem task);
  Future<void> deleteTask(String id);
}
