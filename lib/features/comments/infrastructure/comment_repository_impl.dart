import '../domain/comment_repository.dart';
import '../domain/recipe_comment.dart';
import 'remote/comment_api.dart';

/// Implementación concreta (adaptador) de [CommentRepository].
///
/// Pertenece a la capa `infrastructure` de la feature `comments`.
/// Invoca a [CommentApi] y transforma los [CommentDto] en entidades [RecipeComment].
class CommentRepositoryImpl implements CommentRepository {
  /// Recibe el cliente HTTP [CommentApi] inyectado por `get_it`.
  const CommentRepositoryImpl(this._api);

  final CommentApi _api;

  @override
  Future<List<RecipeComment>> getComments(int recipeId) async {
    final dtos = await _api.getComments(recipeId);
    return dtos.map((dto) => dto.toDomain()).toList();
  }

  @override
  Future<void> addComment({
    required int recipeId,
    required String comment,
    required int rating,
  }) {
    return _api.addComment(
      recipeId: recipeId,
      comment: comment,
      rating: rating,
    );
  }
}
