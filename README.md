# Task Forge 📋

Una aplicación simple y elegante para gestionar tareas con estilo iOS, desarrollada en Flutter.

## 🚀 Características

- **Diseño iOS nativo**: Utiliza Cupertino widgets para una experiencia auténtica de iOS
- **Arquitectura limpia**: Implementa Clean Architecture con separación clara de responsabilidades
- **Gestión de estado moderna**: Utiliza Riverpod para un manejo eficiente del estado
- **Persistencia local**: Almacena datos localmente usando SharedPreferences
- **Sincronización con backend**: Diseñada para sincronizar con un API REST
- **Offline-first**: Funciona sin conexión y sincroniza cuando hay internet
- **Validación en tiempo real**: Feedback inmediato al usuario durante la entrada de datos

## 📱 Funcionalidades

### Para el Usuario
- ✅ Ver todas las tareas de un vistazo
- ✅ Distinguir fácilmente entre tareas completadas y pendientes
- ✅ Actualizar la lista para ver cambios recientes (pull-to-refresh)
- ✅ Agregar nuevas tareas con título y descripción opcional
- ✅ Editar tareas existentes
- ✅ Marcar tareas como completadas con un simple toque
- ✅ Eliminar tareas que ya no necesita
- ✅ Feedback visual claro para estados de carga y errores

### Flujo de Usuario
1. **Onboarding**: Al abrir la app por primera vez, el usuario ingresa su nombre
2. **Gestión automática de ID**: Se genera automáticamente un ID único para el usuario
3. **Experiencia persistente**: Una vez configurado, no necesita repetir el onboarding
4. **Gestión de tareas**: Interfaz intuitiva para crear, editar, completar y eliminar tareas

## 🏗️ Arquitectura

La aplicación sigue los principios de Clean Architecture:

```
lib/
├── core/                    # Funcionalidades compartidas
│   ├── constants/          # Constantes de la aplicación
│   ├── errors/             # Definición de errores
│   └── utils/              # Utilidades y helpers
├── data/                   # Capa de datos
│   ├── datasources/        # Fuentes de datos (local/remote)
│   ├── models/             # Modelos de datos con serialización
│   └── repositories/       # Implementación de repositorios
├── domain/                 # Lógica de negocio
│   ├── entities/           # Entidades del dominio
│   ├── repositories/       # Interfaces de repositorios
│   └── usecases/           # Casos de uso
└── presentation/           # Capa de presentación
    ├── pages/              # Pantallas de la aplicación
    ├── providers/          # Providers de Riverpod
    └── widgets/            # Widgets reutilizables
```

## 🛠️ Configuración del Proyecto

### Prerequisitos
- Flutter SDK (última versión estable)
- Dart SDK
- Xcode (para iOS)
- Android Studio (para Android)

### Instalación

1. **Clonar el proyecto**
   ```bash
   git clone <repository-url>
   cd task-flutter-forge
   ```

2. **Instalar dependencias**
   ```bash
   flutter pub get
   ```

3. **Generar código de serialización JSON**
   ```bash
   dart run build_runner build
   ```

4. **Ejecutar la aplicación**
   ```bash
   flutter run
   ```

## 🔧 Configuración del Backend

La aplicación está diseñada para trabajar con un API REST. Para configurar la URL del backend:

1. Abre `lib/core/constants/app_constants.dart`
2. Modifica la constante `baseUrl` con la URL de tu API
3. Asegúrate de que tu API soporte los siguientes endpoints:

### Endpoints Requeridos

#### Usuarios
- `POST /users` - Crear usuario
  ```json
  {
    "id": "uuid",
    "name": "Nombre Usuario",
    "createdAt": "2024-01-01T00:00:00Z"
  }
  ```

#### Tareas
- `GET /tasks?ownerId={userId}` - Obtener tareas del usuario
- `POST /tasks` - Crear nueva tarea (requiere header `x-user-id`)
- `PUT /tasks/{taskId}` - Actualizar tarea (requiere header `x-user-id`)
- `DELETE /tasks/{taskId}` - Eliminar tarea

### Provisioning Automático
La aplicación soporta "provisioning on first use", lo que significa que cuando el servidor recibe un `x-user-id` que no existe, puede crear automáticamente el usuario.

## 📦 Dependencias Principales

- **flutter_riverpod**: Gestión de estado reactiva
- **shared_preferences**: Almacenamiento local
- **http**: Cliente HTTP para comunicación con API
- **uuid**: Generación de identificadores únicos
- **json_annotation**: Serialización JSON
- **equatable**: Comparación de objetos

## 🧪 Testing

Ejecutar tests:
```bash
flutter test
```

Para coverage:
```bash
flutter test --coverage
```

## 📱 Plataformas Soportadas

- ✅ iOS
- ✅ Android

## 🎨 Diseño

La aplicación utiliza el sistema de diseño de iOS con:
- **Cupertino widgets** para componentes nativos
- **Colores del sistema** para adaptarse automáticamente a temas claro/oscuro
- **Tipografía iOS** para consistencia visual
- **Animaciones fluidas** con duración estándar de iOS

## 🚀 Próximos Pasos

- [ ] Implementar notificaciones push
- [ ] Añadir categorías de tareas
- [ ] Implementar fechas de vencimiento
- [ ] Soporte para tareas recurrentes
- [ ] Modo oscuro personalizado
- [ ] Widgets para la pantalla de inicio

## 📄 Licencia

Este proyecto está bajo la licencia MIT. Ver `LICENSE` para más detalles.

## 🤝 Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

---

Desarrollado con ❤️ usando Flutter y siguiendo las mejores prácticas de desarrollo móvil.
