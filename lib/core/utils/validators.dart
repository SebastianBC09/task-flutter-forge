import '../constants/app_constants.dart';

/// Utilidades para validación de datos
class Validators {
  Validators._();

  /// Valida que el nombre de usuario no esté vacío y tenga longitud válida
  static String? validateUserName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El nombre es obligatorio';
    }

    final trimmedValue = value.trim();
    if (trimmedValue.length > AppConstants.maxUserNameLength) {
      return 'El nombre no puede tener más de ${AppConstants.maxUserNameLength} caracteres';
    }

    return null;
  }

  /// Valida que el título de la tarea no esté vacío y tenga longitud válida
  static String? validateTaskTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El título es obligatorio';
    }

    final trimmedValue = value.trim();
    if (trimmedValue.length > AppConstants.maxTaskTitleLength) {
      return 'El título no puede tener más de ${AppConstants.maxTaskTitleLength} caracteres';
    }

    return null;
  }

  /// Valida que la descripción de la tarea tenga longitud válida (opcional)
  static String? validateTaskDescription(String? value) {
    if (value != null &&
        value.trim().length > AppConstants.maxTaskDescriptionLength) {
      return 'La descripción no puede tener más de ${AppConstants.maxTaskDescriptionLength} caracteres';
    }

    return null;
  }
}


