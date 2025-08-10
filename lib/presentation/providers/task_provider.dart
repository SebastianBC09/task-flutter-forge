import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/task.dart';
import 'user_provider.dart';
import 'providers.dart';

class TaskState {
  final List<Task> tasks;
  final bool isLoading;
  final bool isRefreshing;
  final String? error;

  const TaskState({
    this.tasks = const [],
    this.isLoading = false,
    this.isRefreshing = false,
    this.error,
  });

  List<Task> get pendingTasks =>
      tasks.where((task) => !task.isCompleted).toList();
  List<Task> get completedTasks =>
      tasks.where((task) => task.isCompleted).toList();

  TaskState copyWith({
    List<Task>? tasks,
    bool? isLoading,
    bool? isRefreshing,
    String? error,
  }) {
    return TaskState(
      tasks: tasks ?? this.tasks,
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: error,
    );
  }
}

class TaskNotifier extends StateNotifier<TaskState> {
  TaskNotifier(this._ref) : super(const TaskState());

  final Ref _ref;

  Future<void> loadTasks() async {
    final user = _ref.read(userNotifierProvider).user;
    if (user == null) return;

    state = state.copyWith(isLoading: true, error: null);

    final getTasksUseCase = _ref.read(getTasksUseCaseProvider);
    final result = await getTasksUseCase(user.id);

    result.when(
      success: (tasks) {
        state = state.copyWith(tasks: tasks, isLoading: false);
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message ?? 'Error al cargar tareas',
        );
      },
    );
  }

  Future<void> refreshTasks() async {
    final user = _ref.read(userNotifierProvider).user;
    if (user == null) return;

    state = state.copyWith(isRefreshing: true, error: null);

    final refreshTasksUseCase = _ref.read(refreshTasksUseCaseProvider);
    final result = await refreshTasksUseCase(user.id);

    await result.when(
      success: (_) async {
        await _loadTasksWithoutLoading();
        state = state.copyWith(isRefreshing: false);
      },
      failure: (failure) {
        state = state.copyWith(
          isRefreshing: false,
          error: failure.message ?? 'Error al refrescar tareas',
        );
      },
    );
  }

  Future<bool> createTask({required String title, String? description}) async {
    final user = _ref.read(userNotifierProvider).user;
    if (user == null) return false;

    final createTaskUseCase = _ref.read(createTaskUseCaseProvider);
    final result = await createTaskUseCase(
      title: title,
      description: description,
      userId: user.id,
    );

    return result.when(
      success: (_) async {
        final refreshTasksUseCase = _ref.read(refreshTasksUseCaseProvider);
        final refreshResult = await refreshTasksUseCase(user.id);

        return refreshResult.when(
          success: (_) async {
            await _loadTasksWithoutLoading();
            return true;
          },
          failure: (_) => false,
        );
      },
      failure: (failure) {
        state = state.copyWith(
          error: failure.message ?? 'Error al crear tarea',
        );
        return false;
      },
    );
  }

  Future<bool> updateTask({
    required Task task,
    String? title,
    String? description,
  }) async {
    final user = _ref.read(userNotifierProvider).user;
    if (user == null) return false;

    final updateTaskUseCase = _ref.read(updateTaskUseCaseProvider);
    final result = await updateTaskUseCase(
      userId: user.id,
      taskId: task.id,
      title: title,
      description: description,
    );

    return result.when(
      success: (_) async {
        final refreshTasksUseCase = _ref.read(refreshTasksUseCaseProvider);
        final refreshResult = await refreshTasksUseCase(user.id);

        return refreshResult.when(
          success: (_) async {
            await _loadTasksWithoutLoading();
            return true;
          },
          failure: (_) => false,
        );
      },
      failure: (failure) {
        state = state.copyWith(
          error: failure.message ?? 'Error al actualizar tarea',
        );
        return false;
      },
    );
  }

  Future<bool> toggleTaskCompletion(Task task) async {
    final user = _ref.read(userNotifierProvider).user;
    if (user == null) return false;

    final toggleTaskCompletionUseCase = _ref.read(
      toggleTaskCompletionUseCaseProvider,
    );
    final result = await toggleTaskCompletionUseCase(
      user.id,
      task.id,
      !task.isCompleted,
    );

    return result.when(
      success: (_) async {
        final refreshTasksUseCase = _ref.read(refreshTasksUseCaseProvider);
        final refreshResult = await refreshTasksUseCase(user.id);

        return refreshResult.when(
          success: (_) async {
            await _loadTasksWithoutLoading();
            return true;
          },
          failure: (_) => false,
        );
      },
      failure: (failure) {
        state = state.copyWith(
          error: failure.message ?? 'Error al cambiar estado de tarea',
        );
        return false;
      },
    );
  }

  Future<bool> deleteTask(Task task) async {
    final user = _ref.read(userNotifierProvider).user;
    if (user == null) return false;

    final deleteTaskUseCase = _ref.read(deleteTaskUseCaseProvider);
    final result = await deleteTaskUseCase(user.id, task.id);

    return result.when(
      success: (_) async {
        final refreshTasksUseCase = _ref.read(refreshTasksUseCaseProvider);
        final refreshResult = await refreshTasksUseCase(user.id);

        return refreshResult.when(
          success: (_) async {
            await _loadTasksWithoutLoading();
            return true;
          },
          failure: (_) => false,
        );
      },
      failure: (failure) {
        state = state.copyWith(
          error: failure.message ?? 'Error al eliminar tarea',
        );
        return false;
      },
    );
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  Future<void> _loadTasksWithoutLoading() async {
    final user = _ref.read(userNotifierProvider).user;
    if (user == null) return;

    final getTasksUseCase = _ref.read(getTasksUseCaseProvider);
    final result = await getTasksUseCase(user.id);

    result.when(
      success: (tasks) {
        state = state.copyWith(tasks: tasks);
      },
      failure: (_) {},
    );
  }
}

final taskNotifierProvider = StateNotifierProvider<TaskNotifier, TaskState>((
  ref,
) {
  return TaskNotifier(ref);
});
