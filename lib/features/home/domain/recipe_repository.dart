import 'recipe.dart';

/// Contrato (puerto) del repositorio de recetas en la capa `domain`.
///
/// Define las operaciones de lectura de recetas que necesita la aplicación,
/// independientemente de si los datos provienen de HTTP, caché o mocks.
abstract class RecipeRepository {
  /// Obtiene el listado completo de recetas disponibles (`GET /api/recipes`).
  Future<List<Recipe>> getRecipes();

  /// Obtiene el detalle de una receta específica por su [id]
  /// (`GET /api/recipes/{id}`).
  Future<Recipe> getRecipeById(int id);
}
