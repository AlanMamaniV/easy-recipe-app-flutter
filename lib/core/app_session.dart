/// Datos globales de conexión y sesión JWT de la aplicación.
///
/// Guarda la URL base del backend y el [token] obtenido al iniciar sesión
/// para enviarlo en los endpoints protegidos (`/api/to_cook` y `POST /api/comments`).
class AppSession {
  // CAMBIAR SEGÚN API: Reemplaza esta URL por el dominio base de tu nueva API (sin "/" al final).
  /// URL base del backend desplegado en Azure.
  static const String baseUrl =
      'https://recipeapp-frgjf0fdcna7gtck.eastus-01.azurewebsites.net';

  /// Token JWT del usuario autenticado (es `null` si aún no inicia sesión).
  static String? token;

  // CAMBIAR SEGÚN API: Si tu nueva API usa otra cabecera (ej. 'x-api-key': 'TU_KEY')
  // en lugar de Bearer JWT, cámbiala aquí.
  /// Devuelve las cabeceras JSON con `Authorization: Bearer <token>` si hay sesión.
  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token',
  };
}
