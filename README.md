# MONITORING
### Aplicación móvil para la gestión de usuarios y tareas

## 1. Descripción del proyecto

MONITORING es una aplicación móvil desarrollada en Flutter y Dart que permite gestionar tareas y usuarios. Su objetivo es facilitar la creación, edición, eliminación, asignación y seguimiento de tareas desde una interfaz sencilla.

## 2. Objetivos

- Administrar tareas de manera organizada.
- Consultar usuarios desde una API REST.
- Asignar tareas a usuarios.
- Gestionar los estados de las tareas.
- Registrar y consultar el historial de seguimiento.
- Guardar información localmente.

## 3. Tecnologías utilizadas

- Flutter.
- Dart.
- Visual Studio Code.
- Android Studio.
- API REST JSONPlaceholder.
- SharedPreferences.
- Git y GitHub.

## 4. Funcionalidades principales

- Consulta de usuarios.
- Consulta y visualización de tareas.
- Creación de tareas.
- Edición de tareas.
- Eliminación de tareas con confirmación.
- Asignación de usuarios.
- Tipos de tarea: General y Visita.
- Estados: Pendiente, En proceso y Completada.
- Registro y visualización del historial de seguimiento.
- Almacenamiento local de las tareas y sus seguimientos.

## 5. Estructura del proyecto

```text
lib/
├── models/
│   ├── tarea.dart
│   ├── usuario.dart
│   └── seguimiento_tarea.dart
├── screens/
│   ├── usuarios_screen.dart
│   ├── tareas_screen.dart
│   ├── detalle_tarea_screen.dart
│   └── formulario_tarea_screen.dart
├── services/
│   ├── api_service.dart
│   └── almacenamiento_service.dart
├── widgets/
│   ├── campo_texto_tarea.dart
│   ├── selector_usuario.dart
│   └── selector_opcion_tarea.dart
└── main.dart

test/
├── widget_test.dart
└── tarea_test.dart
```

## 6. Consumo de API REST

La aplicación utiliza JSONPlaceholder para consultar información de usuarios y tareas.

Endpoints utilizados:

- Usuarios: https://jsonplaceholder.typicode.com/users
- Tareas: https://jsonplaceholder.typicode.com/todos

Las solicitudes se realizan mediante programación asíncrona con `async` y `await`.

## 7. Almacenamiento local

Se utiliza SharedPreferences para guardar las tareas y los seguimientos en el dispositivo mediante estructuras JSON.

Las tareas creadas y modificadas se conservan localmente. Cuando se elimina una tarea, también se eliminan sus seguimientos asociados.

## 8. Instalación y ejecución

Requisitos:
- Flutter instalado.
- Dart SDK.
- Android Studio o un dispositivo Android.
- Visual Studio Code.

Pasos:

```bash
git clone https://github.com/Karensoporte/repositoriokarencons_ecotec.git
cd repositoriokarencons_ecotec
flutter pub get
flutter run
```

## 9. Pruebas y validaciones

El proyecto incluye cuatro pruebas automatizadas:

- Prueba de conversión de JSON a objeto Tarea.
- Prueba de conversión de Tarea a JSON.
- Prueba de actualización de datos mediante `copyWith`.
- Prueba de visualización de usuarios en la interfaz.

Para ejecutar las pruebas:

```bash
flutter test
```

## 10. Autora y declaración de uso de IA

**Proyecto académico:** MONITORING
**Carrera:** Sistemas Inteligentes
**Asignatura:** DESARROLLO DE APLICACIONES MÓVILES
**Institución:** ECOTEC

Se utilizó inteligencia artificial como herramienta de apoyo durante el desarrollo del proyecto para resolver dudas y revisar fragmentos de código.