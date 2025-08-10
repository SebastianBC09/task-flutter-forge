import '../../core/errors/failures.dart';
import '../../core/utils/result.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/local_storage_datasource.dart';
import '../datasources/task_remote_datasource.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl({
    required TaskRemoteDataSource remoteDataSource,
    required LocalStorageDataSource localDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource;

  final TaskRemoteDataSource _remoteDataSource;
  final LocalStorageDataSource _localDataSource;

  @override
  Future<Result<List<Task>>> getTasks(String userId) async {
    try {
      final cachedTasks = await _localDataSource.getTasks();
      return Success(cachedTasks.map((task) => task.toEntity()).toList());
    } catch (e) {
      if (e is Failure) {
        return ResultFailure(e);
      }
      return const ResultFailure(
        CacheFailure('Error al cargar tareas del caché'),
      );
    }
  }

  @override
  Future<Result<Task>> createTask(
    String userId,
    String title,
    String? description,
  ) async {
    try {
      final createdTask = await _remoteDataSource.createTask(
        userId,
        title,
        description,
      );

      await _updateLocalCache(userId);

      return Success(createdTask.toEntity());
    } catch (e) {
      if (e is Failure) {
        return ResultFailure(e);
      }
      return const ResultFailure(ServerFailure('Error inesperado'));
    }
  }

  @override
  Future<Result<Task>> updateTask(
    String userId,
    String taskId,
    String? title,
    String? description,
  ) async {
    try {
      final updatedTask = await _remoteDataSource.updateTask(
        userId,
        taskId,
        title,
        description,
      );

      await _updateLocalCache(userId);

      return Success(updatedTask.toEntity());
    } catch (e) {
      if (e is Failure) {
        return ResultFailure(e);
      }
      return const ResultFailure(ServerFailure('Error inesperado'));
    }
  }

  @override
  Future<Result<void>> toggleTaskStatus(
    String userId,
    String taskId,
    bool isCompleted,
  ) async {
    try {
      await _remoteDataSource.toggleTaskStatus(userId, taskId, isCompleted);

      await _updateLocalCache(userId);

      return const Success(null);
    } catch (e) {
      if (e is Failure) {
        return ResultFailure(e);
      }
      return const ResultFailure(ServerFailure('Error inesperado'));
    }
  }

  @override
  Future<Result<void>> deleteTask(String userId, String taskId) async {
    try {
      await _remoteDataSource.deleteTask(userId, taskId);

      await _updateLocalCache(userId);

      return const Success(null);
    } catch (e) {
      if (e is Failure) {
        return ResultFailure(e);
      }
      return const ResultFailure(ServerFailure('Error inesperado'));
    }
  }

  @override
  Future<Result<void>> refreshTasks(String userId) async {
    try {
      final remoteTasks = await _remoteDataSource.getTasks(userId);
      await _localDataSource.saveTasks(remoteTasks);
      return const Success(null);
    } catch (e) {
      if (e is Failure) {
        return ResultFailure(e);
      }
      return const ResultFailure(ServerFailure('Error inesperado'));
    }
  }

  Future<void> _updateLocalCache(String userId) async {
    try {
      final remoteTasks = await _remoteDataSource.getTasks(userId);
      await _localDataSource.saveTasks(remoteTasks);
    } catch (e) {
      // Silently fail cache update - not critical for app functionality
    }
  }
}
