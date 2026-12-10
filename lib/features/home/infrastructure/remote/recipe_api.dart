import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/app_session.dart';
import 'recipe_dto.dart';

/// Cliente HTTP para consumir `GET /api/recipes` y `GET /api/recipes/{id}`.
class RecipeApi {
  /// Obtiene todas las recetas desde `GET /api/recipes`.
  Future<List<RecipeDto>> getRecipes() async {
    final response = await http.get(
      Uri.parse('${AppSession.baseUrl}/api/recipes'),
    );

    if (response.statusCode != 200) {
      throw Exception('Error al cargar recetas (${response.statusCode})');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final results = json['results'] as List<dynamic>;
    return results
        .map((item) => RecipeDto.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Obtiene el detalle de una receta desde `GET /api/recipes/{id}`.
  Future<RecipeDto> getRecipeById(int id) async {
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
