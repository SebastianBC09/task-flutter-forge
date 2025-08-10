import '../../core/errors/failures.dart';
import '../../core/utils/result.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/local_storage_datasource.dart';
import '../datasources/user_remote_datasource.dart';
import '../models/user_model.dart';
import 'package:uuid/uuid.dart';

class UserRepositoryImpl implements UserRepository {
  UserRepositoryImpl({
    required UserRemoteDataSource remoteDataSource,
    required LocalStorageDataSource localDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource;

  final UserRemoteDataSource _remoteDataSource;
  final LocalStorageDataSource _localDataSource;
  final _uuid = const Uuid();

  @override
  Future<Result<User>> createUser(String name) async {
    try {
      final userId = _uuid.v4();
      final userModel = UserModel(
        id: userId,
        name: name.trim(),
        createdAt: DateTime.now(),
      );

      try {
        final createdUser = await _remoteDataSource.createUser(
          userId,
          name.trim(),
        );
        await _localDataSource.saveUser(createdUser);
        return Success(createdUser.toEntity());
      } catch (e) {
        await _localDataSource.saveUser(userModel);
        return Success(userModel.toEntity());
      }
    } catch (e) {
      return const ResultFailure(ServerFailure('Error inesperado'));
    }
  }

  @override
  Future<Result<User?>> getCurrentUser() async {
    try {
      final user = await _localDataSource.getUser();
      return Success(user?.toEntity());
    } catch (e) {
      return const ResultFailure(CacheFailure('Error al cargar usuario'));
    }
  }

  @override
  Future<Result<void>> saveUser(User user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      await _localDataSource.saveUser(userModel);
      return const Success(null);
    } catch (e) {
      return const ResultFailure(CacheFailure('Error al guardar usuario'));
    }
  }

  @override
  Future<Result<void>> clearUser() async {
    try {
      await _localDataSource.clearUser();
      return const Success(null);
    } catch (e) {
      return const ResultFailure(CacheFailure('Error al limpiar usuario'));
    }
  }

  @override
  Future<Result<bool>> isFirstLaunch() async {
    try {
      final isFirstLaunch = await _localDataSource.isFirstLaunch();
      return Success(isFirstLaunch);
    } catch (e) {
      return const ResultFailure(
        CacheFailure('Error al verificar primer lanzamiento'),
      );
    }
  }

  @override
  Future<Result<void>> setFirstLaunchCompleted() async {
    try {
      await _localDataSource.setFirstLaunchCompleted();
      return const Success(null);
    } catch (e) {
      return const ResultFailure(
        CacheFailure('Error al marcar primer lanzamiento completado'),
      );
    }
  }
}
