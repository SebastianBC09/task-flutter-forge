import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../core/constants/app_constants.dart';
import '../../core/errors/failures.dart';
import '../models/task_model.dart';

/// Interface para el datasource remoto de tareas
abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> getTasks(String userId);
  Future<TaskModel> createTask(
    String userId,
    String title,
    String? description,
  );
  Future<TaskModel> updateTask(
    String userId,
    String taskId,
    String? title,
    String? description,
  );
  Future<void> toggleTaskStatus(String userId, String taskId, bool isCompleted);
  Future<void> deleteTask(String userId, String taskId);
}

/// Implementación del datasource remoto de tareas usando HTTP
class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  TaskRemoteDataSourceImpl({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  Map<String, String> _getHeaders(String userId) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'x-user-id': userId,
  };

  @override
  Future<List<TaskModel>> getTasks(String userId) async {
    try {
      final response = await _client
          .get(
            Uri.parse('${AppConstants.baseUrl}/tasks'),
            headers: _getHeaders(userId),
          )
          .timeout(AppConstants.httpTimeout);

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        final tasks = jsonList.map((json) => TaskModel.fromJson(json)).toList();
        return tasks;
      } else if (response.statusCode == 404) {
        return [];
      } else {
        throw ServerFailure('Error al obtener tareas: ${response.statusCode}');
      }
    } on SocketException {
      throw const NetworkFailure('Sin conexión a internet');
    } on HttpException {
      throw const NetworkFailure('Error de conexión HTTP');
    } catch (e) {
      throw ServerFailure('Error inesperado: $e');
    }
  }

  @override
  Future<TaskModel> createTask(
    String userId,
    String title,
    String? description,
  ) async {
    try {
      final body = <String, dynamic>{'title': title};
      if (description != null && description.isNotEmpty) {
        body['description'] = description;
      }

      final response = await _client
          .post(
            Uri.parse('${AppConstants.baseUrl}/tasks'),
            headers: _getHeaders(userId),
            body: json.encode(body),
          )
          .timeout(AppConstants.httpTimeout);

      if (response.statusCode == 201) {
        return TaskModel.fromJson(json.decode(response.body));
      } else {
        throw ServerFailure('Error al crear tarea: ${response.statusCode}');
      }
    } on SocketException {
      throw const NetworkFailure('Sin conexión a internet');
    } on HttpException {
      throw const NetworkFailure('Error de conexión HTTP');
    } catch (e) {
      throw ServerFailure('Error inesperado: $e');
    }
  }

  @override
  Future<TaskModel> updateTask(
    String userId,
    String taskId,
    String? title,
    String? description,
  ) async {
    try {
      final body = <String, dynamic>{};
      if (title != null && title.isNotEmpty) {
        body['title'] = title;
      }
      if (description != null) {
        body['description'] = description;
      }

      final response = await _client
          .patch(
            Uri.parse('${AppConstants.baseUrl}/tasks/$taskId'),
            headers: _getHeaders(userId),
            body: json.encode(body),
          )
          .timeout(AppConstants.httpTimeout);

      if (response.statusCode == 200) {
        return TaskModel.fromJson(json.decode(response.body));
      } else {
        throw ServerFailure(
          'Error al actualizar tarea: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw const NetworkFailure('Sin conexión a internet');
    } on HttpException {
      throw const NetworkFailure('Error de conexión HTTP');
    } catch (e) {
      throw ServerFailure('Error inesperado: $e');
    }
  }

  @override
  Future<void> toggleTaskStatus(
    String userId,
    String taskId,
    bool isCompleted,
  ) async {
    try {
      final status = isCompleted ? 'COMPLETED' : 'PENDING';
      final body = {'status': status};

      final response = await _client
          .patch(
            Uri.parse('${AppConstants.baseUrl}/tasks/$taskId/status'),
            headers: _getHeaders(userId),
            body: json.encode(body),
          )
          .timeout(AppConstants.httpTimeout);

      if (response.statusCode != 200) {
        throw ServerFailure(
          'Error al cambiar estado de tarea: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw const NetworkFailure('Sin conexión a internet');
    } on HttpException {
      throw const NetworkFailure('Error de conexión HTTP');
    } catch (e) {
      throw ServerFailure('Error inesperado: $e');
    }
  }

  @override
  Future<void> deleteTask(String userId, String taskId) async {
    try {
      final response = await _client
          .delete(
            Uri.parse('${AppConstants.baseUrl}/tasks/$taskId'),
            headers: _getHeaders(userId),
          )
          .timeout(AppConstants.httpTimeout);

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerFailure('Error al eliminar tarea: ${response.statusCode}');
      }
    } on SocketException {
      throw const NetworkFailure('Sin conexión a internet');
    } on HttpException {
      throw const NetworkFailure('Error de conexión HTTP');
    } catch (e) {
      throw ServerFailure('Error inesperado: $e');
    }
  }
}
