# Guía Paso a Paso: ¿En qué orden iniciar un proyecto Flutter con esta arquitectura?

Esta guía es independiente del `README.md` y está pensada como **receta rápida** cuando tengas que empezar un proyecto nuevo desde cero (por ejemplo, en un examen, práctica o con otra API).

---

## Regla de oro del orden de trabajo

Siempre se construye **de lo compartido hacia lo específico** y, dentro de cada feature, **de adentro hacia afuera**:

```text
1. pubspec.yaml  ──▶  2. core/  ──▶  3. features/<nombre>/
                                        ├── 3.1 domain/          (primero)
                                        ├── 3.2 application/     (segundo)
                                        ├── 3.3 infrastructure/  (tercero)
                                        └── 3.4 presentation/    (cuarto)
                      4. core/di/dependency_injection.dart  ──▶  5. main.dart
```

¿Por qué en este orden? Porque cada capa solo importa la anterior: así **nunca tienes errores de importación circular** y si te cambian la API, solo cambias el paso `3.3` (`infrastructure/`).

---

## Paso 1: Configurar `pubspec.yaml` y assets
Antes de escribir código en `lib/`:
1. Agrega las dependencias base:
   * `http` (peticiones REST)
   * `sqflite` y `path` (base de datos local SQLite)
   * `get_it` (inyección de dependencias)
2. Si tienes imágenes o ícono de la app, colócalos en `assets/images/` y regístralos en `pubspec.yaml`.
3. Ejecuta `flutter pub get`.

---

## Paso 2: Crear la carpeta `lib/core/` (lo transversal)
Se crea **antes** de las features porque varias pantallas la van a usar:
1. `core/app_session.dart` → guarda la `baseUrl` del API y el `token` JWT (si la API tiene login).
2. `core/app_database.dart` → crea/abre SQLite y define las tablas locales (ej. `favorites`).
3. `core/theme.dart` → configura el `ThemeData` con Material 3.
4. *(Dejas `core/di/dependency_injection.dart` para el final, cuando ya existan tus repositorios, use cases y ViewModels).*

---

## Paso 3: Crear cada feature en `lib/features/<nombre>/`

Empieza por la **feature principal** (por ejemplo `home` para el listado del API) y luego las secundarias (`favorites`, `to_cook`, `comments`, etc.).

Dentro de cada feature, sigue este orden exacto:

### 3.1. `domain/` (primero: el "qué" sin librerías externas)
* **Entidad** (`recipe.dart`, `movie.dart`, `product.dart`): clase simple con los campos que mostrará tu app. No lleva `fromJson` ni SQL.
* **Repositorio abstracto** (`recipe_repository.dart`): define `abstract class` con los métodos que necesitas (`getRecipes()`, `getRecipeById(id)`).

### 3.2. `application/` (segundo: las acciones de negocio)
* Crea un archivo por acción (`get_recipes_use_case.dart`, `toggle_favorite_use_case.dart`).
* Cada UseCase recibe el repositorio abstracto en su constructor y expone `execute(...)`.

### 3.3. `infrastructure/` (tercero: el "cómo" técnico)
* **Si consume API:**
  1. `remote/<entidad>_dto.dart` → traduce el JSON real del backend (`fromJson`) a tu entidad de dominio (`toDomain()`).
  2. `remote/<entidad>_api.dart` → hace los `http.get` / `http.post` usando `AppSession.baseUrl` y `AppSession.headers`.
* **Si guarda en SQLite:**
  1. `<entidad>_dao.dart` → ejecuta `query`, `insert` y `delete` usando `AppDatabase`.
* **Implementación del repositorio** (`<entidad>_repository_impl.dart`): implementa la `abstract class` de `domain/` llamando al API o al DAO.

### 3.4. `presentation/` (cuarto: estado y pantallas)
* **ViewModel** (`home_view_model.dart`): extiende `ChangeNotifier`, recibe los UseCases, maneja `isLoading`, `errorMessage` y listas, y llama a `notifyListeners()`.
* **Páginas y widgets** (`home_page.dart`, `recipe_card.dart`, `recipe_detail_page.dart`): reciben el ViewModel y usan `ListenableBuilder` para redibujar cuando cambia el estado.

> **Nota sobre pantallas simples (`onboarding`, `auth`, `main`):** si una pantalla no tiene lógica compleja de negocio (como el Onboarding, el contenedor de pestañas `MainPage`, o un Login simple), puedes dejar solo la pantalla en `lib/features/<nombre>/` sin crear las 4 subcarpetas.

---

## Paso 4: Conectar todo en `lib/core/di/dependency_injection.dart`
Registra tus clases con `get_it` respetando siempre este orden:
1. `core` (`AppDatabase`)
2. `infrastructure` (APIs y DAOs → Repositories)
3. `application` (UseCases)
4. `presentation` (ViewModels: `registerLazySingleton` si se comparten entre tabs, `registerFactory` si son nuevos por pantalla como el detalle).

---

## Paso 5: Configurar `lib/main.dart` y verificar
1. Llama a `WidgetsFlutterBinding.ensureInitialized();` y `setupDependencies();` antes de `runApp(...)`.
2. Ejecuta `flutter analyze` para verificar que no haya errores ni advertencias.
3. Prueba el flujo completo en el emulador o dispositivo (`Onboarding` → `Login` → `MainPage` → `Detalle`).

---

## Resumen rápido cuando te cambian de API
Busca en el proyecto el comentario **`// CAMBIAR SEGÚN API:`** (con `Ctrl + Shift + F` en VS Code) y verás exactamente las 7 líneas/archivos que debes ajustar sin tocar el resto de la arquitectura.
