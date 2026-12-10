import '../domain/recipe.dart';
import '../domain/recipe_repository.dart';

/// Caso de uso para obtener el detalle completo de una receta por su ID.
///
/// Pertenece a la capa `application` de la feature `home` y respalda el consumo
/// del endpoint `GET /api/recipes/{id}`.
class GetRecipeDetailUseCase {
  /// Recibe el contrato [RecipeRepository] inyectado por `get_it`.
  const GetRecipeDetailUseCase(this._repository);

  final RecipeRepository _repository;

  /// Ejecuta la búsqueda de la receta identificada por [id].
  Future<Recipe> execute(int id) {
    return _repository.getRecipeById(id);
  }
}
