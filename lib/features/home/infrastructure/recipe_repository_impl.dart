import '../domain/recipe.dart';
import '../domain/recipe_repository.dart';
import 'remote/recipe_api.dart';

/// Implementación concreta (adaptador) de [RecipeRepository].
///
/// Pertenece a la capa `infrastructure`. Invoca a [RecipeApi] y mapea cada
/// [RecipeDto] a la entidad de dominio [Recipe] para aislar el dominio del
/// formato JSON del servidor.
class RecipeRepositoryImpl implements RecipeRepository {
  /// Recibe el cliente HTTP [RecipeApi] inyectado por `get_it`.
  const RecipeRepositoryImpl(this._api);

  final RecipeApi _api;

  @override
  Future<List<Recipe>> getRecipes() async {
    final dtos = await _api.getRecipes();
    return dtos.map((dto) => dto.toDomain()).toList();
  }

  @override
  Future<Recipe> getRecipeById(int id) async {
    final dto = await _api.getRecipeById(id);
    return dto.toDomain();
  }
}
