# Easy Recipe

Aplicación móvil desarrollada en **Flutter** para explorar recetas culinarias, consultar su detalle paso a paso, guardar favoritos localmente sin conexión, administrar una lista remota **"Por cocinar"** y publicar comentarios con calificación.

---

## Funcionalidades principales

* **Bienvenida e inicio de sesión:** pantalla de onboarding con fondo ilustrado y autenticación mediante JWT (`POST /api/users/login`).
* **Catálogo de recetas:** listado reactivo consumido desde API REST (`GET /api/recipes`) con tarjetas reutilizables y animación `Hero`.
* **Detalle de receta:** ingredientes, instrucciones paso a paso, calificación, dificultad y tipo de cocina (`GET /api/recipes/{id}`).
* **Favoritos locales (SQLite):** guardado persistente en el dispositivo mediante `sqflite` y patrón DAO.
* **Lista "Por cocinar" remota:** sincronización por usuario autenticado con `GET /api/to_cook` y `POST /api/to_cook`.
* **Comentarios y reseñas:** lectura (`GET /api/comments/{recipeId}`) y publicación de comentarios con calificación de 1 a 5 estrellas (`POST /api/comments`).

---

## Arquitectura y tecnologías

El proyecto combina **Feature-First**, **Clean Architecture con nomenclatura DDD-lite** (`domain`, `application`, `infrastructure`, `presentation`) y el patrón **MVVM** (`ChangeNotifier` + `ListenableBuilder`).

* **UI y estado:** Flutter Material 3 (`ChangeNotifier` + `ListenableBuilder`)
* **Consumo HTTP:** `http`
* **Base de datos local:** `sqflite` + `path`
* **Inyección de dependencias:** `get_it`
* **Íconos de aplicación:** `flutter_launcher_icons`

```text
presentation  ──▶  application  ──▶  domain
                                       ▲
infrastructure ────────────────────────┘ (implementa contratos de domain)
```

---

## Estructura del proyecto (`lib/`)

```text
lib/
├── main.dart                                  # Inicializa GetIt y lanza MaterialApp
├── core/
│   ├── app_database.dart                      # Configuración y apertura lazy de SQLite
│   ├── app_session.dart                       # URL base del backend y token JWT activo
│   ├── theme.dart                             # Tema Material 3 (claro y oscuro)
│   └── di/
│       └── dependency_injection.dart          # Contenedor de dependencias con GetIt
└── features/
    ├── onboarding/
    │   └── onboarding_page.dart               # Pantalla de bienvenida
    ├── auth/
    │   └── login_page.dart                    # Inicio de sesión JWT
    ├── main/
    │   └── main_page.dart                     # Navegación principal (NavigationBar)
    ├── home/                                  # Catálogo y detalle de recetas
    │   ├── domain/
    │   ├── application/
    │   ├── infrastructure/
    │   └── presentation/
    ├── favorites/                             # Favoritos locales con SQLite
    │   ├── domain/
    │   ├── application/
    │   ├── infrastructure/
    │   └── presentation/
    ├── to_cook/                               # Lista remota "Por cocinar"
    │   ├── domain/
    │   ├── application/
    │   ├── infrastructure/
    │   └── presentation/
    └── comments/                              # Comentarios y calificaciones
        ├── domain/
        ├── application/
        ├── infrastructure/
        └── presentation/
```

---

## Endpoints consumidos

Servidor base: `https://recipeapp-frgjf0fdcna7gtck.eastus-01.azurewebsites.net`

| Método | Ruta | Descripción | Auth |
| --- | --- | --- | --- |
| `POST` | `/api/users/login` | Autentica al usuario y devuelve JWT | Pública |
| `GET` | `/api/recipes` | Lista todas las recetas disponibles | Pública |
| `GET` | `/api/recipes/{id}` | Obtiene el detalle de una receta por ID | Pública |
| `GET` | `/api/to_cook` | Obtiene la lista "Por cocinar" del usuario | Bearer JWT |
| `POST` | `/api/to_cook` | Agrega o quita una receta en "Por cocinar" | Bearer JWT |
| `GET` | `/api/comments/{recipeId}` | Lista los comentarios de una receta | Pública |
| `POST` | `/api/comments` | Publica un comentario y calificación | Bearer JWT |

---

## Requisitos y ejecución

1. Tener instalado **Flutter SDK** (Dart `^3.13.7`) y un emulador Android/iOS o dispositivo físico.
2. Instalar dependencias:
   ```bash
   flutter pub get
   ```
3. Ejecutar la aplicación:
   ```bash
   flutter run
   ```
4. Verificar análisis estático:
   ```bash
   flutter analyze
   ```

---

## Documentación adicional

Para consultar el orden recomendado de creación de capas y referencia de desarrollo, revisa [GUIA_DESARROLLO.md](GUIA_DESARROLLO.md).



import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../domain/song.dart';
import '../application/song_service.dart';

class SongListPage extends StatelessWidget {
  const SongListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final service = GetIt.instance<SongService>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Canciones'),
      ),
      body: FutureBuilder<List<Song>>(
        future: service.getSongs(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Error al cargar canciones'),
            );
          }

          final songs = snapshot.data ?? [];

          if (songs.isEmpty) {
            return const Center(
              child: Text('No hay canciones disponibles'),
            );
          }

          return ListView.builder(
            itemCount: songs.length,
            itemBuilder: (context, index) {
              final song = songs[index];

              return ListTile(
                leading: Image.network(
                  song.image,
                  width: 55,
                  height: 55,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.music_note, size: 40);
                  },
                ),
                title: Text(song.title),
                subtitle: Text(
                  '${song.artist} • ${song.album}',
                ),
              );
            },
          );
        },
      ),
    );
  }
}
