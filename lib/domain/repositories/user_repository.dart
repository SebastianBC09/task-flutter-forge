import '../../core/utils/result.dart';
import '../entities/user.dart';

/// Interface del repositorio de usuarios
abstract class UserRepository {
  Future<Result<User?>> getCurrentUser();
  Future<Result<User>> createUser(String name);
  Future<Result<void>> saveUser(User user);
  Future<Result<void>> clearUser();
  Future<Result<bool>> isFirstLaunch();
  Future<Result<void>> setFirstLaunchCompleted();
}
