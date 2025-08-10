import '../errors/failures.dart';

/// Clase que encapsula el resultado de una operación
/// que puede fallar, similar a Either pero más simple
sealed class Result<T> {
  const Result();

  /// Retorna true si el resultado es exitoso
  bool get isSuccess => this is Success<T>;

  /// Retorna true si el resultado es un error
  bool get isFailure => this is ResultFailure<T>;

  /// Ejecuta una función cuando el resultado es exitoso
  Result<R> map<R>(R Function(T data) transform) {
    return switch (this) {
      Success(data: final data) => Success(transform(data)),
      ResultFailure(failure: final failure) => ResultFailure(failure),
    };
  }

  /// Ejecuta una función cuando el resultado es exitoso (async)
  Future<Result<R>> mapAsync<R>(Future<R> Function(T data) transform) async {
    return switch (this) {
      Success(data: final data) => Success(await transform(data)),
      ResultFailure(failure: final failure) => ResultFailure(failure),
    };
  }

  /// Ejecuta una función y retorna un nuevo Result
  Result<R> flatMap<R>(Result<R> Function(T data) transform) {
    return switch (this) {
      Success(data: final data) => transform(data),
      ResultFailure(failure: final failure) => ResultFailure(failure),
    };
  }

  /// Ejecuta una función basada en el tipo de resultado
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) {
    return switch (this) {
      Success(data: final data) => success(data),
      ResultFailure(failure: final f) => failure(f),
    };
  }
}

/// Resultado exitoso
final class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;
}

/// Resultado con error
final class ResultFailure<T> extends Result<T> {
  const ResultFailure(this.failure);
  final Failure failure;
}
