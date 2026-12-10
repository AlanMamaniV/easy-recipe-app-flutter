/// Datos globales de conexión y sesión JWT de la aplicación.
///
/// Guarda la URL base del backend y el [token] obtenido al iniciar sesión
/// para enviarlo en los endpoints protegidos (`/api/to_cook` y `POST /api/comments`).
class AppSession {
  /// URL base del backend desplegado en Azure.
  static const String baseUrl =
      'https://recipeapp-frgjf0fdcna7gtck.eastus-01.azurewebsites.net';

  /// Token JWT del usuario autenticado (es `null` si aún no inicia sesión).
  static String? token;

  /// Devuelve las cabeceras JSON con `Authorization: Bearer <token>` si hay sesión.
  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token',
  };
}
