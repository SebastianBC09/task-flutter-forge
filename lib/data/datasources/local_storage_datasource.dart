import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/failures.dart';
import '../models/task_model.dart';
import '../models/user_model.dart';

/// Interface para el datasource de almacenamiento local
abstract class LocalStorageDataSource {
  // Gestión de usuario
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getUser();
  Future<void> clearUser();

  // Gestión de primer lanzamiento
  Future<bool> isFirstLaunch();
  Future<void> setFirstLaunchCompleted();

  // Gestión de tareas (caché local)
  Future<void> saveTasks(List<TaskModel> tasks);
  Future<List<TaskModel>> getTasks();
  Future<void> clearTasks();
}

/// Implementación del datasource de almacenamiento local usando SharedPreferences
class LocalStorageDataSourceImpl implements LocalStorageDataSource {
  LocalStorageDataSourceImpl({SharedPreferences? prefs}) : _prefs = prefs;

  SharedPreferences? _prefs;
  static const String _tasksKey = 'tasks_cache';

  Future<SharedPreferences> get prefs async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  @override
  Future<void> saveUser(UserModel user) async {
    try {
      final preferences = await prefs;
      await Future.wait([
        preferences.setString(AppConstants.userIdKey, user.id),
        preferences.setString(AppConstants.userNameKey, user.name),
      ]);
    } catch (e) {
      throw CacheFailure('Error al guardar usuario: $e');
    }
  }

  @override
  Future<UserModel?> getUser() async {
    try {
      final preferences = await prefs;
      final userId = preferences.getString(AppConstants.userIdKey);
      final userName = preferences.getString(AppConstants.userNameKey);

      if (userId != null && userName != null) {
        return UserModel(id: userId, name: userName);
      }
      return null;
    } catch (e) {
      throw CacheFailure('Error al obtener usuario: $e');
    }
  }

  @override
  Future<void> clearUser() async {
    try {
      final preferences = await prefs;
      await Future.wait([
        preferences.remove(AppConstants.userIdKey),
        preferences.remove(AppConstants.userNameKey),
      ]);
    } catch (e) {
      throw CacheFailure('Error al limpiar usuario: $e');
    }
  }

  @override
  Future<bool> isFirstLaunch() async {
    try {
      final preferences = await prefs;
      return preferences.getBool(AppConstants.isFirstLaunchKey) ?? true;
    } catch (e) {
      throw CacheFailure('Error al verificar primer lanzamiento: $e');
    }
  }

  @override
  Future<void> setFirstLaunchCompleted() async {
    try {
      final preferences = await prefs;
      await preferences.setBool(AppConstants.isFirstLaunchKey, false);
    } catch (e) {
      throw CacheFailure('Error al marcar primer lanzamiento completado: $e');
    }
  }

  @override
  Future<void> saveTasks(List<TaskModel> tasks) async {
    try {
      final preferences = await prefs;
      final jsonList = tasks.map((task) => task.toJson()).toList();
      await preferences.setString(_tasksKey, json.encode(jsonList));
    } catch (e) {
      throw CacheFailure('Error al guardar tareas: $e');
    }
  }

  @override
  Future<List<TaskModel>> getTasks() async {
    try {
      final preferences = await prefs;
      final jsonString = preferences.getString(_tasksKey);

      if (jsonString != null) {
        final List<dynamic> jsonList = json.decode(jsonString);
        return jsonList.map((json) => TaskModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      throw CacheFailure('Error al obtener tareas: $e');
    }
  }

  @override
  Future<void> clearTasks() async {
    try {
      final preferences = await prefs;
      await preferences.remove(_tasksKey);
    } catch (e) {
      throw CacheFailure('Error al limpiar tareas: $e');
    }
  }
}


