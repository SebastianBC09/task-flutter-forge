import '../../core/utils/result.dart';
import '../entities/task.dart';

/// Interface del repositorio de tareas
abstract class TaskRepository {
  Future<Result<List<Task>>> getTasks(String userId);
  Future<Result<Task>> createTask(
    String userId,
    String title,
    String? description,
  );
  Future<Result<Task>> updateTask(
    String userId,
    String taskId,
    String? title,
    String? description,
  );
  Future<Result<void>> toggleTaskStatus(
    String userId,
    String taskId,
    bool isCompleted,
  );
  Future<Result<void>> deleteTask(String userId, String taskId);
  Future<Result<void>> refreshTasks(String userId);
}
