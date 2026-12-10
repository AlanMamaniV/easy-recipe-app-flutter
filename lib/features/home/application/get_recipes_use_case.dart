import '../domain/recipe.dart';
import '../domain/recipe_repository.dart';

/// Caso de uso para obtener el listado general de recetas.
///
/// Pertenece a la capa `application` de la feature `home`.
class GetRecipesUseCase {
  /// Recibe el contrato [RecipeRepository] inyectado por `get_it`.
  const GetRecipesUseCase(this._repository);

  final RecipeRepository _repository;

  /// Ejecuta la consulta de todas las recetas disponibles.
  Future<List<Recipe>> execute() {
    return _repository.getRecipes();
  }
}
