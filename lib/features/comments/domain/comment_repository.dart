import 'recipe_comment.dart';

/// Contrato (puerto) del repositorio de comentarios en la capa `domain`.
///
/// Define las operaciones para leer y publicar reseñas de recetas sin acoplar
/// los casos de uso a la capa HTTP (`CommentApi`).
abstract class CommentRepository {
  /// Obtiene la lista de comentarios publicados para la receta [recipeId]
  /// (`GET /api/comments/{recipeId}`).
  Future<List<RecipeComment>> getComments(int recipeId);

  /// Publica un nuevo comentario con calificación para [recipeId]
  /// (`POST /api/comments`, requiere autenticación Bearer JWT).
  Future<void> addComment({
    required int recipeId,
    required String comment,
    required int rating,
  });
}
