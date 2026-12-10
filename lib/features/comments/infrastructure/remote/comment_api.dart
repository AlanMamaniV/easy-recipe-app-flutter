import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/app_session.dart';
import 'comment_dto.dart';

/// Cliente HTTP para `GET /api/comments/{recipeId}` y `POST /api/comments`.
class CommentApi {
  /// Obtiene los comentarios de la receta [recipeId].
  Future<List<CommentDto>> getComments(int recipeId) async {
    // CAMBIAR SEGÚN API: Ajusta '/api/comments/$recipeId' si tu nueva API usa otra ruta
    // (ej. '/api/recipes/$recipeId/reviews').
    final response = await http.get(
      Uri.parse('${AppSession.baseUrl}/api/comments/$recipeId'),
    );

    if (response.statusCode != 200) {
      throw Exception('Error al cargar comentarios (${response.statusCode})');
    }

    final list = jsonDecode(response.body) as List<dynamic>;
    return list
        .map((e) => CommentDto.fromJson(e as Map<String, dynamic>, recipeId))
        .toList();
  }

  /// Publica un nuevo comentario en `POST /api/comments` usando el JWT activo.
  ///
  /// Según Swagger, el cuerpo espera `eventId`, `comment` y `rating`.
  Future<void> addComment({
    required int recipeId,
    required String comment,
    required int rating,
  }) async {
    // CAMBIAR SEGÚN API: Revisa en tu Swagger si el campo ID se llama 'eventId',
    // 'recipeId' o 'itemId', y si el texto se llama 'comment' o 'content'.
    final response = await http.post(
      Uri.parse('${AppSession.baseUrl}/api/comments'),
      headers: AppSession.headers,
      body: jsonEncode({
        'eventId': recipeId,
        'comment': comment,
        'rating': rating,
      }),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Error al publicar comentario (${response.statusCode})');
    }
  }
}
