import '../../core/errors/failures.dart';
import '../../core/utils/result.dart';
import '../../core/utils/validators.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';

/// Caso de uso para obtener el usuario actual
class GetCurrentUserUseCase {
  GetCurrentUserUseCase(this._repository);

  final UserRepository _repository;

  Future<Result<User?>> call() async {
    return await _repository.getCurrentUser();
  }
}

/// Caso de uso para crear un nuevo usuario
class CreateUserUseCase {
  CreateUserUseCase(this._repository);

  final UserRepository _repository;

  Future<Result<User>> call(String name) async {
    // Validamos el nombre antes de crear el usuario
    final validationError = Validators.validateUserName(name);
    if (validationError != null) {
      return ResultFailure(ValidationFailure(validationError));
    }

    return await _repository.createUser(name);
  }
}

/// Caso de uso para verificar si es el primer lanzamiento
class IsFirstLaunchUseCase {
  IsFirstLaunchUseCase(this._repository);

  final UserRepository _repository;

  Future<Result<bool>> call() async {
    return await _repository.isFirstLaunch();
  }
}

/// Caso de uso para marcar el primer lanzamiento como completado
class SetFirstLaunchCompletedUseCase {
  SetFirstLaunchCompletedUseCase(this._repository);

  final UserRepository _repository;

  Future<Result<void>> call() async {
    return await _repository.setFirstLaunchCompleted();
  }
}

/// Caso de uso para limpiar datos del usuario (logout)
class ClearUserUseCase {
  ClearUserUseCase(this._repository);

  final UserRepository _repository;

  Future<Result<void>> call() async {
    return await _repository.clearUser();
  }
}
