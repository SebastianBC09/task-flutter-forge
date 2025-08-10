import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/user.dart';
import 'providers.dart';

/// Estado del usuario actual
class UserState {
  const UserState({this.user, this.isLoading = false, this.error});

  final User? user;
  final bool isLoading;
  final String? error;

  UserState copyWith({User? user, bool? isLoading, String? error}) {
    return UserState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Notifier para el manejo del estado del usuario
class UserNotifier extends StateNotifier<UserState> {
  UserNotifier(this._ref) : super(const UserState()) {
    _loadCurrentUser();
  }

  final Ref _ref;

  /// Carga el usuario actual desde el almacenamiento local
  Future<void> _loadCurrentUser() async {
    state = state.copyWith(isLoading: true, error: null);

    final getCurrentUserUseCase = _ref.read(getCurrentUserUseCaseProvider);
    final result = await getCurrentUserUseCase();

    result.when(
      success: (user) {
        state = state.copyWith(user: user, isLoading: false, error: null);
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message ?? 'Error al cargar usuario',
        );
      },
    );
  }

  /// Crea un nuevo usuario
  Future<bool> createUser(String name) async {
    state = state.copyWith(isLoading: true, error: null);

    final createUserUseCase = _ref.read(createUserUseCaseProvider);
    final result = await createUserUseCase(name);

    return result.when(
      success: (user) {
        state = state.copyWith(user: user, isLoading: false, error: null);
        return true;
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message ?? 'Error al crear usuario',
        );
        return false;
      },
    );
  }

  /// Limpia los datos del usuario (logout)
  Future<void> clearUser() async {
    state = state.copyWith(isLoading: true, error: null);

    final clearUserUseCase = _ref.read(clearUserUseCaseProvider);
    final result = await clearUserUseCase();

    result.when(
      success: (_) {
        state = const UserState();
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message ?? 'Error al limpiar usuario',
        );
      },
    );
  }

  /// Recarga el usuario actual
  Future<void> reload() async {
    await _loadCurrentUser();
  }
}

/// Provider del notifier del usuario
final userNotifierProvider = StateNotifierProvider<UserNotifier, UserState>((
  ref,
) {
  return UserNotifier(ref);
});

/// Provider para verificar si es el primer lanzamiento
final isFirstLaunchProvider = FutureProvider<bool>((ref) async {
  final isFirstLaunchUseCase = ref.read(isFirstLaunchUseCaseProvider);
  final result = await isFirstLaunchUseCase();

  return result.when(
    success: (isFirstLaunch) => isFirstLaunch,
    failure: (_) => true, // Si hay error, asumimos que es primer lanzamiento
  );
});

/// Provider para marcar el primer lanzamiento como completado
final setFirstLaunchCompletedProvider = FutureProvider.family<void, bool>((
  ref,
  _,
) async {
  final setFirstLaunchCompletedUseCase = ref.read(
    setFirstLaunchCompletedUseCaseProvider,
  );
  await setFirstLaunchCompletedUseCase();
});
