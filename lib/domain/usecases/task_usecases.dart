import '../../core/errors/failures.dart';
import '../../core/utils/result.dart';
import '../../core/utils/validators.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

/// Caso de uso para obtener todas las tareas del usuario
class GetTasksUseCase {
  GetTasksUseCase(this._repository);

  final TaskRepository _repository;

  Future<Result<List<Task>>> call(String userId) async {
    return await _repository.getTasks(userId);
  }
}

/// Caso de uso para crear una nueva tarea
class CreateTaskUseCase {
  CreateTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<Result<Task>> call({
    required String title,
    required String userId,
    String? description,
  }) async {
    // Validamos los datos antes de crear la tarea
    final titleValidation = Validators.validateTaskTitle(title);
    if (titleValidation != null) {
      return ResultFailure(ValidationFailure(titleValidation));
    }

    final descriptionValidation = Validators.validateTaskDescription(
      description,
    );
    if (descriptionValidation != null) {
      return ResultFailure(ValidationFailure(descriptionValidation));
    }

    return await _repository.createTask(
      userId,
      title.trim(),
      description?.trim(),
    );
  }
}

/// Caso de uso para actualizar una tarea existente
class UpdateTaskUseCase {
  UpdateTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<Result<Task>> call({
    required String userId,
    required String taskId,
    String? title,
    String? description,
  }) async {
    // Si se está actualizando el título, lo validamos
    if (title != null) {
      final titleValidation = Validators.validateTaskTitle(title);
      if (titleValidation != null) {
        return ResultFailure(ValidationFailure(titleValidation));
      }
    }

    // Si se está actualizando la descripción, la validamos
    if (description != null) {
      final descriptionValidation = Validators.validateTaskDescription(
        description,
      );
      if (descriptionValidation != null) {
        return ResultFailure(ValidationFailure(descriptionValidation));
      }
    }

    return await _repository.updateTask(
      userId,
      taskId,
      title?.trim(),
      description?.trim(),
    );
  }
}

/// Caso de uso para marcar una tarea como completada/no completada
class ToggleTaskCompletionUseCase {
  ToggleTaskCompletionUseCase(this._repository);

  final TaskRepository _repository;

  Future<Result<void>> call(
    String userId,
    String taskId,
    bool isCompleted,
  ) async {
    return await _repository.toggleTaskStatus(userId, taskId, isCompleted);
  }
}

/// Caso de uso para eliminar una tarea
class DeleteTaskUseCase {
  DeleteTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<Result<void>> call(String userId, String taskId) async {
    return await _repository.deleteTask(userId, taskId);
  }
}

/// Caso de uso para refrescar las tareas desde el servidor
class RefreshTasksUseCase {
  RefreshTasksUseCase(this._repository);

  final TaskRepository _repository;

  Future<Result<void>> call(String userId) async {
    return await _repository.refreshTasks(userId);
  }
}
