/// Constantes generales de la aplicación
class AppConstants {
  AppConstants._();

  // Información de la aplicación
  static const String appName = 'Task Forge';
  static const String appVersion = '1.0.0';

  // Configuración del API
  static const String baseUrl = 'https://task-nest-forge-848913800901.us-central1.run.app';
  static const Duration httpTimeout = Duration(seconds: 30);

  // Configuración de almacenamiento local
  static const String userIdKey = 'user_id';
  static const String userNameKey = 'user_name';
  static const String isFirstLaunchKey = 'is_first_launch';

  // Configuración de UI
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const double borderRadius = 12.0;
  static const double spacing = 16.0;
  static const double smallSpacing = 8.0;
  static const double largeSpacing = 24.0;

  // Límites
  static const int maxTaskTitleLength = 100;
  static const int maxTaskDescriptionLength = 500;
  static const int maxUserNameLength = 50;
}

