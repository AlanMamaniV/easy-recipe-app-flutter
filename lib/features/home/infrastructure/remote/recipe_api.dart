import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/app_session.dart';
import 'recipe_dto.dart';

/// Cliente HTTP para consumir `GET /api/recipes` y `GET /api/recipes/{id}`.
class RecipeApi {
  /// Obtiene todas las recetas desde `GET /api/recipes`.
  Future<List<RecipeDto>> getRecipes() async {
    // CAMBIAR SEGÚN API: Reemplaza '/api/recipes' por la ruta de listado de tu nueva API
    // (ej. '/api/products', '/api/movies', '/api/events').
    final response = await http.get(
      Uri.parse('${AppSession.baseUrl}/api/recipes'),
    );

    if (response.statusCode != 200) {
      throw Exception('Error al cargar recetas (${response.statusCode})');
    }

    // CAMBIAR SEGÚN API: Esta API envuelve la lista dentro de {"results": [...]}.
    // Si tu nueva API devuelve una lista directa [...], usa:
    // final results = jsonDecode(response.body) as List<dynamic>;
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final results = json['results'] as List<dynamic>;
    return results
        .map((item) => RecipeDto.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Obtiene el detalle de una receta desde `GET /api/recipes/{id}`.
  Future<RecipeDto> getRecipeById(int id) async {
    // CAMBIAR SEGÚN API: Ajusta la ruta de detalle por ID si cambia en tu nueva API.
    final response = await http.get(
      Uri.parse('${AppSession.baseUrl}/api/recipes/$id'),
    );

    if (response.statusCode != 200) {
      throw Exception('Receta no encontrada (${response.statusCode})');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return RecipeDto.fromJson(json);
  }
}
