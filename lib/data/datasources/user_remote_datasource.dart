import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../core/constants/app_constants.dart';
import '../../core/errors/failures.dart';
import '../models/user_model.dart';

/// Interface para el datasource remoto de usuarios
abstract class UserRemoteDataSource {
  Future<UserModel> createUser(String userId, String name);
}

/// Implementación del datasource remoto de usuarios usando HTTP
class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  UserRemoteDataSourceImpl({http.Client? client})
    : _client = client ?? http.Client();

  final http.Client _client;

  Map<String, String> _getHeaders(String userId) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'x-user-id': userId,
  };

  @override
  Future<UserModel> createUser(String userId, String name) async {
    try {
      final response = await _client
          .post(
            Uri.parse('${AppConstants.baseUrl}/users'),
            headers: _getHeaders(userId),
            body: json.encode({'name': name}),
          )
          .timeout(AppConstants.httpTimeout);

      if (response.statusCode == 201) {
        return UserModel.fromJson(json.decode(response.body));
      } else {
        throw ServerFailure('Error al crear usuario: ${response.statusCode}');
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

