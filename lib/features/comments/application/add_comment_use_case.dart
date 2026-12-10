import '../domain/comment_repository.dart';

/// Caso de uso para publicar una nueva reseña sobre una receta.
///
/// Pertenece a la capa `application` de la feature `comments`.
/// Valida que el texto no esté vacío y que la calificación se encuentre en el
/// rango válido (1 a 5) antes de invocar al repositorio.
class AddCommentUseCase {
  /// Recibe el contrato [CommentRepository] inyectado por `get_it`.
  const AddCommentUseCase(this._repository);

  final CommentRepository _repository;

  /// Publica el [comment] y [rating] para la receta indicada por [recipeId].
  Future<void> execute({
    required int recipeId,
    required String comment,
    required int rating,
  }) async {
    final trimmed = comment.trim();
    if (trimmed.isEmpty) {
      throw Exception('Escribe un comentario antes de enviar.');
    }
    if (rating < 1 || rating > 5) {
      throw Exception('La calificación debe estar entre 1 y 5 estrellas.');
    }

    await _repository.addComment(
      recipeId: recipeId,
      comment: trimmed,
      rating: rating,
    );
  }
}
