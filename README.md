# MONITORING

### Aplicación móvil para la gestión de usuarios y tareas

**MONITORING** es una aplicación móvil desarrollada con Flutter y Dart como proyecto académico de la carrera de Sistemas Inteligentes de la Universidad ECOTEC. Su propósito es facilitar la administración de usuarios y tareas, la asignación de responsables y el seguimiento de las actividades.

---

## 1. Descripción del proyecto

La aplicación permite organizar actividades desde una interfaz móvil, facilitando su creación, edición, eliminación, asignación y control de avance.

Las visitas se contemplan como un tipo de tarea, permitiendo administrar diferentes actividades dentro de una misma aplicación.

## 2. Objetivos

- Administrar usuarios y tareas.
- Crear, consultar, editar y eliminar tareas.
- Asignar responsables a las actividades.
- Controlar el avance mediante estados.
- Registrar y consultar el historial de seguimiento.
- Conservar información mediante almacenamiento local.
- Consultar información mediante servicios REST.

## 3. Funcionalidades principales

### Gestión de tareas

- Crear nuevas tareas.
- Editar tareas existentes.
- Eliminar tareas mediante confirmación.
- Asignar usuarios responsables.
- Clasificar las actividades como General o Visita.
- Buscar tareas por texto.
- Filtrar tareas por estado.
- Ordenar tareas alfabéticamente de A-Z o Z-A.
- Consultar un resumen de tareas por estado.

### Estados de las tareas

| Estado | Descripción |
|---|---|
| Pendiente | La tarea todavía no ha comenzado. |
| En proceso | La actividad se encuentra en ejecución. |
| Completada | La actividad ha finalizado. |

### Gestión de usuarios

- Consultar usuarios mediante un servicio REST.
- Visualizar información de usuarios.
- Consultar las tareas de cada usuario al tocarlo, con su resumen por estado y las pendientes primero.
- Asignar responsables a las tareas.
- Conservar usuarios consultados localmente para facilitar su disponibilidad sin conexión.

### Seguimiento e historial

- Registrar novedades relacionadas con una tarea.
- Consultar el historial de seguimiento.
- Visualizar la fecha y hora de los registros.
- Mantener cada registro asociado a su tarea correspondiente.

## 4. Tecnologías, herramientas y dependencias

### Herramientas de desarrollo

| Tecnología | Utilización |
|---|---|
| Flutter | Framework para el desarrollo móvil. |
| Dart | Lenguaje de programación. |
| Visual Studio Code | Editor de código. |
| Android Studio | Entorno y emulador Android. |
| Git | Control de versiones. |
| GitHub | Alojamiento del repositorio. |

### Dependencias principales

| Paquete | Versión | Utilización |
|---|---:|---|
| `http` | ^1.7.0 | Comunicación con servicios REST. |
| `shared_preferences` | ^2.5.6 | Persistencia de datos locales. |
| `cupertino_icons` | ^1.0.8 | Iconos de interfaz. |
| `flutter_launcher_icons` | ^0.14.4 | Generación de iconos de aplicación. |
| `flutter_test` | SDK Flutter | Ejecución de pruebas automatizadas. |
| `flutter_lints` | ^6.0.0 | Reglas de análisis estático. |

**Configuración del proyecto:**
- Versión: `1.0.0+1`.
- SDK de Dart: `^3.14.2`.
- Icono personalizado configurado para Android.

## 5. Arquitectura y estructura del proyecto

El código está organizado por responsabilidades para facilitar su mantenimiento y ampliación.

```text
monitoring/
│
├── assets/
│   ├── icons/
│   └── images/
│       └── monitoring_icon.png
│
├── lib/
│   ├── database/
│   ├── models/
│   │   ├── seguimiento_tarea.dart
│   │   ├── tarea.dart
│   │   └── usuario.dart
│   ├── screens/
│   │   ├── detalle_tarea_screen.dart
│   │   ├── formulario_tarea_screen.dart
│   │   ├── tareas_screen.dart
│   │   └── usuarios_screen.dart
│   ├── services/
│   │   ├── almacenamiento_service.dart
│   │   └── api_service.dart
│   ├── utils/
│   ├── widgets/
│   │   ├── campo_texto_tarea.dart
│   │   ├── resumen_tareas_widget.dart
│   │   ├── selector_opcion_tarea.dart
│   │   ├── selector_orden_tareas.dart
│   │   ├── selector_usuario.dart
│   │   ├── tarjeta_tarea.dart
│   │   └── usuario_tarea_widget.dart
│   └── main.dart
│
├── test/
│   ├── tarea_test.dart
│   ├── widget_test.dart
│   ├── models/
│   ├── services/
│   └── widgets/
│
├── pubspec.yaml
└── README.md
```

**Organización de carpetas:**

- `models/`: modelos de datos y conversiones JSON.
- `screens/`: pantallas principales de la aplicación.
- `services/`: consumo de API y almacenamiento local.
- `widgets/`: componentes reutilizables de la interfaz.
- `database/`: espacio destinado a componentes relacionados con datos locales.
- `utils/`: utilidades generales del proyecto.
- `assets/`: recursos gráficos.
- `test/`: pruebas automatizadas.

## 6. Consumo de API REST

La aplicación utiliza JSONPlaceholder como servicio REST de prueba para consultar usuarios y tareas.

**Endpoints utilizados:**

| Recurso | Endpoint |
|---|---|
| Usuarios | `https://jsonplaceholder.typicode.com/users` |
| Tareas | `https://jsonplaceholder.typicode.com/todos` |

Las solicitudes se realizan mediante operaciones asíncronas utilizando `Future`, `async` y `await`. Las respuestas JSON se procesan para convertirlas en objetos Dart.

La aplicación contempla estados de carga, manejo de errores y opciones para volver a intentar las consultas.

**Nota:** JSONPlaceholder es un servicio de demostración. Las operaciones de gestión realizadas en la aplicación se conservan localmente y no modifican permanentemente los datos del servicio remoto.

## 7. Almacenamiento local

Se utiliza SharedPreferences para conservar información en el dispositivo.

La persistencia permite almacenar:

- Tareas registradas y sus modificaciones.
- Información de seguimiento e historial.
- Usuarios consultados para facilitar su disponibilidad posterior.

Los datos se serializan mediante estructuras JSON para facilitar su almacenamiento y recuperación.

## 8. Instalación y ejecución

### Requisitos previos

- Flutter SDK.
- Dart SDK.
- Visual Studio Code o editor compatible.
- Android Studio o dispositivo Android.
- Git.

### Clonar el repositorio

```bash
git clone https://github.com/Karensoporte/repositoriokarencons_ecotec.git
```

### Ingresar al proyecto

```bash
cd repositoriokarencons_ecotec
```

### Instalar dependencias

```bash
flutter pub get
```

### Verificar el entorno

```bash
flutter doctor
```

### Ejecutar la aplicación

```bash
flutter run
```

## 9. Pruebas automatizadas

El proyecto incorpora pruebas automatizadas utilizando el paquete `flutter_test`.

Los archivos de pruebas se encuentran organizados de la siguiente manera:

```text
test/
├── tarea_test.dart
├── widget_test.dart
├── models/
├── services/
└── widgets/
```

Las pruebas implementadas contemplan:

- Conversión de datos JSON a objetos `Tarea`.
- Conversión de objetos `Tarea` a JSON.
- Actualización de información mediante `copyWith`.
- Verificación de la visualización de usuarios en la interfaz.

Para ejecutar las pruebas automatizadas, utilizar:

```bash
flutter test
```

**Última ejecución registrada:** 4 pruebas superadas correctamente.

## 10. Repositorio y control de versiones

El proyecto utiliza Git para registrar los cambios realizados durante el desarrollo y GitHub para alojar el código fuente.

- **Repositorio:** [MONITORING – GitHub](https://github.com/Karensoporte/repositoriokarencons_ecotec)
- **Rama principal:** `main`.
- **Commits:** desarrollo organizado mediante cambios progresivos y documentados.

## 11. Información académica

| Campo | Información |
|---|---|
| Proyecto | MONITORING |
| Autora | Karen Constante |
| Institución | Universidad ECOTEC |
| Carrera | Sistemas Inteligentes |
| Asignatura | Desarrollo de Aplicaciones Móviles |
| Docente | Gregorio Cruz |

## 12. Uso de herramientas de inteligencia artificial

Durante el desarrollo se utilizó ChatGPT de OpenAI como herramienta de apoyo para:

- Analizar errores y posibles soluciones.
- Revisar y mejorar la organización del código.

Las sugerencias generadas fueron revisadas, adaptadas y probadas durante el desarrollo. Las decisiones de implementación y validación fueron realizadas por la autora.


**MONITORING — Gestión organizada de usuarios y tareas.**
