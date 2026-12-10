import '../../domain/recipe_comment.dart';

/// Modelo DTO para los comentarios de `GET /api/comments/{recipeId}`.
class CommentDto {
  /// Crea un [CommentDto].
  const CommentDto({
    required this.recipeId,
    required this.comment,
    required this.rating,
    this.authorName,
  });

  /// ID de la receta.
  final int recipeId;

  /// Texto del comentario.
  final String comment;

  /// Calificación entera (1 a 5).
  final int rating;

  /// Nombre o correo del autor si el servidor lo envía.
  final String? authorName;

  // CAMBIAR SEGÚN API: Ajusta las claves JSON ('comment', 'rating', 'author'/'email')
  // según la respuesta real de tu nueva API.
  /// Deserializa un objeto JSON del listado de comentarios.
  factory CommentDto.fromJson(Map<String, dynamic> json, int recipeId) {
    return CommentDto(
      recipeId: recipeId,
      comment: json['comment']?.toString() ?? '',
      rating: (json['rating'] as num?)?.toInt() ?? 5,
      authorName: json['author']?.toString() ?? json['email']?.toString(),
    );
  }

  /// Convierte el DTO a la entidad de dominio [RecipeComment].
  RecipeComment toDomain() => RecipeComment(
    recipeId: recipeId,
    comment: comment,
    rating: rating,
    authorName: authorName,
  );
}
