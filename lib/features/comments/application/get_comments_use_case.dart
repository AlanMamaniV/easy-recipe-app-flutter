import '../domain/comment_repository.dart';
import '../domain/recipe_comment.dart';

/// Caso de uso para listar los comentarios de una receta específica.
///
/// Pertenece a la capa `application` de la feature `comments`.
class GetCommentsUseCase {
  /// Recibe el contrato [CommentRepository] inyectado por `get_it`.
  const GetCommentsUseCase(this._repository);

  final CommentRepository _repository;

  /// Consulta los comentarios asociados a la receta [recipeId].
  Future<List<RecipeComment>> execute(int recipeId) {
    return _repository.getComments(recipeId);
  }
}
