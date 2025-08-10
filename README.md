# Task Forge — Flutter App 🚀

[![Flutter](https://img.shields.io/badge/Flutter-3.19+-02569B?style=flat-square&logo=flutter)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.3+-0175C2?style=flat-square&logo=dart)](https://dart.dev/)
[![Riverpod](https://img.shields.io/badge/Riverpod-2.4+-4285F4?style=flat-square&logo=riverpod)](https://riverpod.dev/)
[![Clean Architecture](https://img.shields.io/badge/Architecture-Clean%20Architecture-00C851?style=flat-square)](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

Aplicación móvil **Task Forge** — Gestor de tareas personales desarrollado con Flutter y Riverpod. Implementa arquitectura limpia con separación clara de responsabilidades, gestión de estado reactiva y diseño iOS-style moderno.

---

## 📋 Tabla de Contenidos

- [Descripción](#-descripción)
- [Funcionalidades](#-funcionalidades)
- [Arquitectura](#-arquitectura)
  - [Estructura de Directorios](#-estructura-de-directorios)
  - [Diagrama de Arquitectura](#diagrama-de-arquitectura)
  - [Flujo de Datos](#flujo-de-datos)
- [Tecnologías](#-tecnologías-y-dependencias)
- [Requisitos Previos](#-requisitos-previos)
- [Instalación](#-instalación-y-ejecución)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [Gestión de Estado](#-gestión-de-estado)
- [Navegación](#-navegación)

- [Decisiones Técnicas](#-decisiones-técnicas)
- [Buenas Prácticas](#-buenas-prácticas)
- [Checklist para Entrega](#-checklist-para-entrega)
- [Contacto](#-contacto)

---

## 📖 Descripción

Task Forge es una aplicación móvil para la gestión de tareas personales desarrollada con Flutter y siguiendo los principios de Clean Architecture. La aplicación permite a los usuarios crear, gestionar y organizar sus tareas de manera eficiente con una interfaz moderna y intuitiva.

### ✨ Funcionalidades

**Funcionalidades principales:**

- **CRUD completo de tareas**: Crear, listar, editar, eliminar y marcar como completadas
- **Gestión de estados**: Tareas pendientes y completadas con filtros visuales
- **Onboarding**: Experiencia de primera vez para nuevos usuarios
- **Persistencia local**: Almacenamiento offline con SharedPreferences
- **Arquitectura limpia**: Separación clara entre dominio, datos y presentación
- **Gestión de estado reactiva**: Riverpod para manejo eficiente del estado
- **Diseño iOS-style**: Interfaz moderna y consistente con Material Design 3

La aplicación está diseñada para funcionar tanto online como offline, sincronizando datos cuando hay conexión disponible.

---

## 🏗️ Arquitectura

### 📁 Estructura de Directorios

```
lib/
├─ core/                           # Utilidades y constantes del sistema
│   ├─ constants/                  # Constantes de la aplicación
│   ├─ errors/                     # Tipos de errores y fallos
│   └─ utils/                      # Utilidades generales (Result, validators)
├─ data/                           # Capa de datos
│   ├─ datasources/                # Fuentes de datos (local y remota)
│   ├─ models/                     # Modelos de datos con JSON serialization
│   └─ repositories/               # Implementaciones de repositorios
├─ domain/                         # Lógica de negocio
│   ├─ entities/                   # Entidades de dominio (Task, User)
│   ├─ repositories/               # Interfaces de repositorios
│   └─ usecases/                   # Casos de uso de la aplicación
├─ presentation/                    # Capa de presentación
│   ├─ pages/                      # Páginas principales de la app
│   ├─ providers/                  # Proveedores de estado (Riverpod)
│   └─ widgets/                    # Widgets reutilizables
├─ main.dart                       # Punto de entrada de la aplicación
└─ test/                           # Pruebas de la aplicación
```

### Diagrama de Arquitectura

```mermaid
flowchart TB
  subgraph UI["Capa de Presentación"]
    Pages[Pages]
    Widgets[Widgets]
    Providers[Providers]
  end

  subgraph Domain["Capa de Dominio"]
    Entities[Entities]
    UseCases[Use Cases]
    RepoInterfaces[Repository Interfaces]
  end

  subgraph Data["Capa de Datos"]
    RepoImpl[Repository Implementations]
    DataSources[Data Sources]
    Models[Data Models]
  end

  subgraph Core["Core"]
    Utils[Utilities]
    Errors[Error Handling]
    Constants[Constants]
  end

  UI --> Domain
  Domain --> Data
  Data --> Core
  UI --> Core
```

### Flujo de Datos

```mermaid
sequenceDiagram
  participant UI as UI Layer
  participant Provider as State Provider
  participant UseCase as Use Case
  participant Repository as Repository
  participant DataSource as Data Source

  UI->>Provider: User Action
  Provider->>UseCase: Execute Use Case
  UseCase->>Repository: Call Repository Method
  Repository->>DataSource: Fetch/Store Data
  DataSource-->>Repository: Return Data
  Repository-->>UseCase: Return Result
  UseCase-->>Provider: Return Result
  Provider-->>UI: Update State
```

**Responsabilidades por capa:**

- **Presentación**: Manejo de UI, navegación y gestión de estado con Riverpod
- **Dominio**: Lógica de negocio, entidades y casos de uso
- **Datos**: Persistencia, APIs externas y transformación de datos
- **Core**: Utilidades compartidas, manejo de errores y constantes

---

## 🧰 Tecnologías y Dependencias

| Categoría         | Tecnología    | Versión | Propósito                                    |
| ----------------- | ------------- | ------- | -------------------------------------------- |
| **Framework**     | Flutter       | 3.19+   | Framework principal para desarrollo móvil    |
| **Lenguaje**      | Dart          | 3.3+    | Lenguaje de programación principal           |
| **Estado**        | Riverpod      | 2.4+    | Gestión de estado reactiva y dependencias   |
| **Navegación**    | GoRouter      | 13+     | Sistema de navegación declarativo            |
| **Persistencia**  | SharedPreferences | -   | Almacenamiento local de datos               |
| **HTTP Client**   | Dio           | 5+      | Cliente HTTP para APIs                       |
| **Serialización** | json_annotation | -    | Anotaciones para JSON serialization         |
| **Validación**    | form_validator | -      | Validación de formularios                    |
| **Testing**       | Flutter Test  | -       | Framework de testing integrado               |

---

## ⚙️ Requisitos Previos

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.19+)
- [Dart SDK](https://dart.dev/get-dart) (3.3+)
- [Android Studio](https://developer.android.com/studio) o [VS Code](https://code.visualstudio.com/)
- [Git](https://git-scm.com/) para control de versiones
- [Android SDK](https://developer.android.com/studio#command-tools) (para Android)
- [Xcode](https://developer.apple.com/xcode/) (para iOS, solo macOS)

---

## ⚙️ Instalación y Ejecución

### Pasos de Instalación

1. **Clonar el repositorio:**

```bash
git clone <url-del-repositorio>
cd task-flutter-forge
```

2. **Verificar que Flutter esté configurado correctamente:**

```bash
flutter doctor
```

3. **Obtener dependencias:**

```bash
flutter pub get
```

4. **Ejecutar la aplicación:**

```bash
# Para desarrollo
flutter run

# Para un dispositivo específico
flutter run -d <device-id>

# Para modo release
flutter run --release
```

5. **Construir APK/IPA:**

```bash
# Android APK
flutter build apk

# Android App Bundle
flutter build appbundle

# iOS (solo en macOS)
flutter build ios
```

---

## 🏗️ Estructura del Proyecto

### Core Layer

**`lib/core/constants/app_constants.dart`**
```dart
class AppConstants {
  static const String appName = 'Task Forge';
  static const String appVersion = '1.0.0';
  static const Duration animationDuration = Duration(milliseconds: 300);
}
```

**`lib/core/utils/result.dart`**
```dart
sealed class Result<T> {
  const Result();
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

class Failure<T> extends Result<T> {
  final String message;
  const Failure(this.message);
}
```

### Domain Layer

**`lib/domain/entities/task.dart`**
```dart
class Task {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  Task copyWith({...});
  Task toggleCompletion();
}
```

### Data Layer

**`lib/data/repositories/task_repository_impl.dart`**
```dart
class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;
  final LocalStorageDataSource localStorageDataSource;

  @override
  Future<Result<List<Task>>> getTasks() async {
    try {
      final tasks = await remoteDataSource.getTasks();
      await _updateLocalCache(tasks);
      return Success(tasks);
    } catch (e) {
      final cachedTasks = await localStorageDataSource.getTasks();
      return Success(cachedTasks);
    }
  }
}
```

### Presentation Layer

**`lib/presentation/providers/task_provider.dart`**
```dart
class TaskNotifier extends StateNotifier<TaskState> {
  final GetTasksUseCase getTasksUseCase;
  final CreateTaskUseCase createTaskUseCase;

  TaskNotifier({
    required this.getTasksUseCase,
    required this.createTaskUseCase,
  }) : super(TaskState.initial());

  Future<void> loadTasks() async {
    state = state.copyWith(isLoading: true);
    final result = await getTasksUseCase();
    result.when(
      success: (tasks) => state = state.copyWith(tasks: tasks),
      failure: (message) => state = state.copyWith(error: message),
    );
  }
}
```

---

## 🎯 Gestión de Estado

### Riverpod Providers

La aplicación utiliza Riverpod para la gestión de estado con la siguiente estructura:

```dart
// providers.dart
final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepositoryImpl(
    remoteDataSource: ref.read(taskRemoteDataSourceProvider),
    localStorageDataSource: ref.read(localStorageDataSourceProvider),
  );
});

final taskProvider = StateNotifierProvider<TaskNotifier, TaskState>((ref) {
  return TaskNotifier(
    getTasksUseCase: ref.read(getTasksUseCaseProvider),
    createTaskUseCase: ref.read(createTaskUseCaseProvider),
    updateTaskUseCase: ref.read(updateTaskUseCaseProvider),
    deleteTaskUseCase: ref.read(deleteTaskUseCaseProvider),
    toggleTaskCompletionUseCase: ref.read(toggleTaskCompletionUseCaseProvider),
    refreshTasksUseCase: ref.read(refreshTasksUseCaseProvider),
  );
});
```

### Estados de la Aplicación

```dart
class TaskState {
  final List<Task> tasks;
  final bool isLoading;
  final String? error;
  final bool isRefreshing;

  const TaskState({
    required this.tasks,
    required this.isLoading,
    this.error,
    required this.isRefreshing,
  });

  List<Task> get pendingTasks =>
      tasks.where((task) => !task.isCompleted).toList();

  List<Task> get completedTasks =>
      tasks.where((task) => task.isCompleted).toList();
}
```

---

## 🧭 Navegación

La aplicación utiliza GoRouter para la navegación entre páginas:

```dart
final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/add-task',
      builder: (context, state) => const AddEditTaskPage(),
    ),
    GoRoute(
      path: '/edit-task/:id',
      builder: (context, state) => AddEditTaskPage(
        taskId: state.pathParameters['id'],
      ),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),
  ],
);
```

---



## 🛠️ Decisiones Técnicas

### Stack Tecnológico

```mermaid
mindmap
  root(Decisiones Técnicas)
    Flutter 3.19+
      Cross-platform Development
      Hot Reload
      Rich Widget Library
      Native Performance
    Clean Architecture
      Domain Layer
      Data Layer
      Presentation Layer
      Dependency Inversion
    State Management
      Riverpod
      StateNotifier
      Provider Pattern
      Reactive Programming
    Data Persistence
      SharedPreferences
      Remote APIs
      Offline Support
      Data Synchronization
```

### Principales Decisiones

- **Flutter 3.19+**: Framework moderno para desarrollo móvil cross-platform
- **Clean Architecture**: Separación estricta entre capas para mantenibilidad
- **Riverpod**: Gestión de estado reactiva y gestión de dependencias
- **SharedPreferences**: Persistencia local simple y eficiente
- **GoRouter**: Navegación declarativa y fácil de mantener
- **iOS-style Design**: Interfaz moderna y consistente

---

## 🎨 Buenas Prácticas

### Principios de Desarrollo Aplicados

- **Clean Architecture**: Separación clara entre capas de dominio, datos y presentación
- **SOLID Principles**: Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, Dependency Inversion
- **Repository Pattern**: Abstracción de la persistencia mediante interfaces
- **Use Case Pattern**: Encapsulación de la lógica de negocio
- **Dependency Injection**: Inversión de control para testabilidad

### Estándares de Código

- **Dart/Flutter Best Practices**: Seguir las convenciones oficiales de Dart y Flutter
- **Conventional Commits**: Historial de cambios estructurado y semántico
- **Error Handling**: Manejo robusto de errores con tipos personalizados
- **Type Safety**: Uso completo de tipos para prevenir errores en tiempo de compilación
- **Widget Composition**: Crear widgets pequeños y reutilizables

### Patrones Implementados

```mermaid
graph TB
    subgraph "Architectural Patterns"
        A[Clean Architecture] --> B[Repository Pattern]
        B --> C[Use Case Pattern]
        C --> D[Dependency Injection]
    end

    subgraph "State Management"
        E[Provider Pattern] --> F[StateNotifier]
        F --> G[Reactive Programming]
    end

    subgraph "UI Patterns"
        H[Widget Composition] --> I[Custom Painters]
        I --> J[Responsive Design]
    end

    A --> E
    E --> H
```

---


---

## 🚀 Características Destacadas

### ✨ Funcionalidades Avanzadas

- **Offline First**: La aplicación funciona sin conexión a internet
- **Sincronización Inteligente**: Sincroniza datos cuando hay conexión disponible
- **Gestión de Estado Reactiva**: UI que se actualiza automáticamente
- **Navegación Declarativa**: Rutas definidas de manera clara y mantenible
- **Validación en Tiempo Real**: Feedback inmediato en formularios

### 🎨 Experiencia de Usuario

- **Onboarding Intuitivo**: Guía clara para nuevos usuarios
- **Diseño Consistente**: Patrones de diseño uniformes en toda la app
- **Feedback Visual**: Animaciones y transiciones que mejoran la experiencia
- **Accesibilidad**: Soporte para diferentes capacidades de usuario

---

## 📱 Capturas de Pantalla

### Pantalla Principal
![Pantalla Principal](docs/images/Simulator%20Screenshot%20-%20iPhone%2016%20Plus%20-%202025-08-10%20at%2000.10.15.png)
*Vista principal de la aplicación con lista de tareas y diseño iOS-style*

### Formulario de Tarea
![Formulario de Tarea](docs/images/Simulator%20Screenshot%20-%20iPhone%2016%20Plus%20-%202025-08-10%20at%2000.10.03.png)
*Interfaz para crear y editar tareas con validación en tiempo real*

### Onboarding
![Onboarding](docs/images/Simulator%20Screenshot%20-%20iPhone%2016%20Plus%20-%202025-08-10%20at%2000.09.39.png)
*Experiencia de primera vez para nuevos usuarios con diseño intuitivo*

---


---

## ✉️ Contacto

### Información del Desarrollador

- **Email**: [sebastian.ballenc@gmail.com](mailto:sebastian.ballenc@gmail.com)
- **LinkedIn**: [Sebastian Ballén Castañeda - Software Developer](https://www.linkedin.com/in/sebastianballencastaneda-softwaredeveloper)

---

### 📄 Licencia

Este proyecto fue desarrollado como prueba técnica para demostrar habilidades en desarrollo móvil con Flutter, arquitectura limpia y mejores prácticas de desarrollo.

---

**Desarrollado con ❤️ usando Flutter y las mejores prácticas de desarrollo móvil**
