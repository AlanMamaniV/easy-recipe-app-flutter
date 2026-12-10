/// Entidad de dominio que representa un comentario o reseña sobre una receta.
///
/// Pertenece a la capa `domain` de la feature `comments`. Es inmutable y no
/// depende de librerías externas ni del formato JSON del servidor.
class RecipeComment {
  /// Crea una nueva instancia inmutable de [RecipeComment].
  const RecipeComment({
    required this.recipeId,
    required this.comment,
    required this.rating,
    this.id,
    this.authorName,
    this.createdAt,
  });

  /// Identificador único del comentario, si el servidor lo proporciona.
  final int? id;

  /// ID de la receta a la que pertenece este comentario.
  final int recipeId;

  /// Texto de la reseña escrita por el usuario.
  final String comment;

  /// Calificación entera otorgada (normalmente de 1 a 5 estrellas).
  final int rating;

  /// Nombre o correo del autor del comentario, si el backend lo incluye.
  final String? authorName;

  /// Fecha de creación del comentario, si el backend la devuelve.
  final DateTime? createdAt;
}
