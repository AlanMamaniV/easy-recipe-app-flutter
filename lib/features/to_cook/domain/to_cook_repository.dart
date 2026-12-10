/// Contrato del repositorio de la lista "Por cocinar" (`to_cook`).
abstract class ToCookRepository {
  /// Obtiene los IDs de recetas en la lista "Por cocinar" (`GET /api/to_cook`).
  Future<Set<int>> getToCookIds();

  /// Agrega o quita una receta en `POST /api/to_cook`.
  Future<void> toggleToCook(int recipeId);
}
