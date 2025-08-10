import 'package:equatable/equatable.dart';

/// Clase base para todas las fallas del sistema
abstract class Failure extends Equatable {
  const Failure([this.message]);

  final String? message;

  @override
  List<Object?> get props => [message];
}

/// Falla de red/conectividad
class NetworkFailure extends Failure {
  const NetworkFailure([super.message]);
}

/// Falla del servidor
class ServerFailure extends Failure {
  const ServerFailure([super.message]);
}

/// Falla de almacenamiento local
class CacheFailure extends Failure {
  const CacheFailure([super.message]);
}

/// Falla de validación
class ValidationFailure extends Failure {
  const ValidationFailure([super.message]);
}

/// Falla de recurso no encontrado
class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message]);
}


