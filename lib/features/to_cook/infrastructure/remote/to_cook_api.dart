import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/app_session.dart';

/// Cliente HTTP para los endpoints `GET /api/to_cook` y `POST /api/to_cook`.
///
/// Usa el token JWT guardado en [AppSession.headers].
class ToCookApi {
  /// Consulta `GET /api/to_cook` y extrae los IDs de recetas guardadas.
  Future<Set<int>> getToCookIds() async {
    // CAMBIAR SEGÚN API: Cambia '/api/to_cook' por el endpoint equivalente de tu nueva API
    // (ej. '/api/watchlist', '/api/bookmarks', '/api/cart').
    final response = await http.get(
      Uri.parse('${AppSession.baseUrl}/api/to_cook'),
      headers: AppSession.headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Error al cargar Por cocinar (${response.statusCode})');
    }

    final decoded = jsonDecode(response.body);
    final items = decoded is List ? decoded : (decoded['results'] ?? []) as List;
    final ids = <int>{};
    for (final item in items) {
      if (item is int) {
        ids.add(item);
      } else if (item is Map<String, dynamic>) {
        // CAMBIAR SEGÚN API: Ajusta 'recipeId' si tu API usa 'movieId', 'productId', etc.
        final id = item['recipeId'] ?? item['id'];
        if (id is int) ids.add(id);
      }
    }
    return ids;
  }

  /// Envía `POST /api/to_cook` con `{ "recipeId": recipeId }`.
  Future<void> toggleToCook(int recipeId) async {
    // CAMBIAR SEGÚN API: Ajusta la ruta y la clave del body ('recipeId') según tu Swagger.
    final response = await http.post(
      Uri.parse('${AppSession.baseUrl}/api/to_cook'),
      headers: AppSession.headers,
      body: jsonEncode({'recipeId': recipeId}),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('No se pudo actualizar Por cocinar (${response.statusCode})');
    }
  }
}
