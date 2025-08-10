import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/local_storage_datasource.dart';
import '../../data/datasources/task_remote_datasource.dart';
import '../../data/datasources/user_remote_datasource.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/task_usecases.dart';
import '../../domain/usecases/user_usecases.dart';

// Providers de infraestructura
final sharedPreferencesProvider = FutureProvider<SharedPreferences>((
  ref,
) async {
  return await SharedPreferences.getInstance();
});

// Providers de DataSources
final localStorageDataSourceProvider = Provider<LocalStorageDataSource>((ref) {
  return LocalStorageDataSourceImpl();
});

final taskRemoteDataSourceProvider = Provider<TaskRemoteDataSource>((ref) {
  return TaskRemoteDataSourceImpl();
});

final userRemoteDataSourceProvider = Provider<UserRemoteDataSource>((ref) {
  return UserRemoteDataSourceImpl();
});

// Providers de Repositories
final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepositoryImpl(
    remoteDataSource: ref.read(taskRemoteDataSourceProvider),
    localDataSource: ref.read(localStorageDataSourceProvider),
  );
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepositoryImpl(
    remoteDataSource: ref.read(userRemoteDataSourceProvider),
    localDataSource: ref.read(localStorageDataSourceProvider),
  );
});

// Providers de UseCases - User
final getCurrentUserUseCaseProvider = Provider<GetCurrentUserUseCase>((ref) {
  return GetCurrentUserUseCase(ref.read(userRepositoryProvider));
});

final createUserUseCaseProvider = Provider<CreateUserUseCase>((ref) {
  return CreateUserUseCase(ref.read(userRepositoryProvider));
});

final isFirstLaunchUseCaseProvider = Provider<IsFirstLaunchUseCase>((ref) {
  return IsFirstLaunchUseCase(ref.read(userRepositoryProvider));
});

final setFirstLaunchCompletedUseCaseProvider =
    Provider<SetFirstLaunchCompletedUseCase>((ref) {
      return SetFirstLaunchCompletedUseCase(ref.read(userRepositoryProvider));
    });

final clearUserUseCaseProvider = Provider<ClearUserUseCase>((ref) {
  return ClearUserUseCase(ref.read(userRepositoryProvider));
});

// Providers de UseCases - Task
final getTasksUseCaseProvider = Provider<GetTasksUseCase>((ref) {
  return GetTasksUseCase(ref.read(taskRepositoryProvider));
});

final createTaskUseCaseProvider = Provider<CreateTaskUseCase>((ref) {
  return CreateTaskUseCase(ref.read(taskRepositoryProvider));
});

final updateTaskUseCaseProvider = Provider<UpdateTaskUseCase>((ref) {
  return UpdateTaskUseCase(ref.read(taskRepositoryProvider));
});

final toggleTaskCompletionUseCaseProvider =
    Provider<ToggleTaskCompletionUseCase>((ref) {
      return ToggleTaskCompletionUseCase(ref.read(taskRepositoryProvider));
    });

final deleteTaskUseCaseProvider = Provider<DeleteTaskUseCase>((ref) {
  return DeleteTaskUseCase(ref.read(taskRepositoryProvider));
});

final refreshTasksUseCaseProvider = Provider<RefreshTasksUseCase>((ref) {
  return RefreshTasksUseCase(ref.read(taskRepositoryProvider));
});


