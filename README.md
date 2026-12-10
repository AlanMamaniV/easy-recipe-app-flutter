# Easy Recipe

Aplicación Flutter estructurada con **Feature-First + Clean Architecture / DDD-lite (`domain`, `application`, `infrastructure`, `presentation`) + MVVM (`ChangeNotifier` + `ListenableBuilder`)**, inyección de dependencias con **`get_it`** y persistencia local de favoritos con **`sqflite`**.

---

## Estructura del proyecto (`lib/`)

```text
lib/
├── main.dart                                  # Inicializa DI y lanza MaterialApp
├── core/
│   ├── app_database.dart                      # SQLite local (tabla favorites)
│   ├── app_session.dart                       # URL base del API y token JWT activo
│   ├── theme.dart                             # Tema Material 3 (claro/oscuro)
│   └── di/dependency_injection.dart           # Registro de dependencias con GetIt
└── features/
    ├── onboarding/onboarding_page.dart        # Pantalla de bienvenida con fondo
    ├── auth/login_page.dart                   # Inicio de sesión (POST /api/users/login)
    ├── main/main_page.dart                    # NavigationBar (Recetas, Favoritos, Por cocinar)
    ├── home/                                  # GET /api/recipes y GET /api/recipes/{id}
    ├── favorites/                             # Favoritos locales en SQLite
    ├── to_cook/                               # GET y POST /api/to_cook (Bearer JWT)
    └── comments/                              # GET /api/comments/{id} y POST /api/comments (Bearer JWT)
```

---

## Guía rápida: ¿Qué cambiar si te dan otra API?

Gracias a la arquitectura en capas, **solo necesitas tocar `core/app_session.dart` y la capa `infrastructure/remote/`** (salvo que cambien los campos que quieres mostrar en pantalla). Sigue estos 5 pasos en orden:

### 1. Cambiar la URL base del servidor
* Archivo: `lib/core/app_session.dart`
* Modifica `AppSession.baseUrl` con el nuevo dominio de tu API (sin `/` al final).
* Si la nueva API usa otra cabecera de autenticación (por ejemplo `x-api-key` en vez de `Authorization: Bearer`), ajústala en el getter `AppSession.headers`.

### 2. Actualizar el Login (si la nueva API requiere JWT)
* Archivo: `lib/features/auth/login_page.dart`
* Cambia la ruta `/api/users/login` por la nueva ruta de login.
* Ajusta las claves del `body` (por ejemplo `username` en lugar de `email`) y la clave del token en la respuesta (`data['token']` o `data['accessToken']`).
* Si la nueva API es 100% pública y no tiene login, simplemente haz que el botón de `LoginPage` navegue directo a `MainPage`.

### 3. Actualizar las rutas HTTP en los clientes `*_api.dart`
Cada feature tiene su cliente HTTP en `infrastructure/remote/`:
* **Listado y detalle:** `lib/features/home/infrastructure/remote/recipe_api.dart`
  * Cambia `/api/recipes` y `/api/recipes/$id`.
  * Revisa cómo viene la lista en el JSON: si la nueva API devuelve un arreglo directo `[...]` en vez de `{"results": [...]}`, cambia `json['results']` por `jsonDecode(response.body) as List<dynamic>`.
* **Lista remota protegida:** `lib/features/to_cook/infrastructure/remote/to_cook_api.dart`
  * Cambia `/api/to_cook` y la clave del cuerpo (`recipeId`) según el Swagger de la nueva API.
* **Comentarios:** `lib/features/comments/infrastructure/remote/comment_api.dart`
  * Cambia `/api/comments/$recipeId` y `/api/comments`, además de las claves del `POST` (`eventId`, `comment`, `rating`).

### 4. Adaptar los DTOs (`*_dto.dart`) al nuevo JSON
* `lib/features/home/infrastructure/remote/recipe_dto.dart`
* `lib/features/comments/infrastructure/remote/comment_dto.dart`
* En `fromJson(...)`, reemplaza los nombres de las claves JSON por los de la nueva API (por ejemplo, si el título viene como `title` en vez de `name`, o la imagen como `imageUrl` en vez de `image`).
* El método `toDomain()` sigue traduciendo hacia tus entidades `Recipe` y `RecipeComment`, de modo que `application/` y `presentation/` **no se rompen**.

### 5. Solo si la nueva API trae campos nuevos para la UI
1. Agrega el campo en la entidad de `domain/` (ej. `Recipe`).
2. Mapea el campo en el DTO (`*_dto.dart`).
3. Muéstralo en la vista de `presentation/` (`RecipeCard` o `RecipeDetailPage`).

---

## Cómo subir a tu repositorio de GitHub

```bash
git remote add origin https://github.com/TU_USUARIO/easy_recipe.git
git push -u origin main
git push -u origin develop
```
