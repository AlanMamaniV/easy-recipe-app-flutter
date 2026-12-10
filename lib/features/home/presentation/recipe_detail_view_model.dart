import 'package:flutter/foundation.dart';

import '../../comments/application/add_comment_use_case.dart';
import '../../comments/application/get_comments_use_case.dart';
import '../../comments/domain/recipe_comment.dart';
import '../application/get_recipe_detail_use_case.dart';
import '../domain/recipe.dart';

/// ViewModel de la pantalla de detalle de una receta.
///
/// Consulta `GET /api/recipes/{id}`, `GET /api/comments/{recipeId}` y permite
/// publicar reseñas mediante `POST /api/comments`.
class RecipeDetailViewModel extends ChangeNotifier {
  /// Inyecta los casos de uso de detalle y comentarios.
  RecipeDetailViewModel({
    required this._getRecipeDetail,
    required this._getComments,
    required this._addComment,
  });

  final GetRecipeDetailUseCase _getRecipeDetail;
  final GetCommentsUseCase _getComments;
  final AddCommentUseCase _addComment;

  Recipe? _recipe;
  List<RecipeComment> _comments = const [];
  bool _isLoading = false;

  /// Receta actual mostrada en pantalla.
  Recipe? get recipe => _recipe;

  /// Lista de comentarios de la receta.
  List<RecipeComment> get comments => _comments;

  /// Indica si se están cargando los datos desde el servidor.
  bool get isLoading => _isLoading;

  /// Carga el detalle (`GET /api/recipes/{id}`) y los comentarios.
  Future<void> load(Recipe initialRecipe) async {
    _recipe = initialRecipe;
    _isLoading = true;
    notifyListeners();

    try {
      _recipe = await _getRecipeDetail.execute(initialRecipe.id);
      _comments = await _getComments.execute(initialRecipe.id);
    } catch (_) {
      // Mantiene los datos iniciales si falla la consulta remota.
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Publica un comentario y recarga la lista de comentarios.
  Future<void> addComment(String comment, int rating) async {
    final id = _recipe?.id;
    if (id == null) return;
    await _addComment.execute(recipeId: id, comment: comment, rating: rating);
    _comments = await _getComments.execute(id);
    notifyListeners();
  }
}
