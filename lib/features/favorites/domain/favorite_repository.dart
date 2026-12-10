/// Contrato (puerto) del repositorio de recetas favoritas en la capa `domain`.
///
/// Desacopla la lógica de negocio del almacenamiento concreto (SQLite en este
/// proyecto), permitiendo cambiar la persistencia en el futuro sin modificar
/// los casos de uso ni los ViewModels.
abstract class FavoriteRepository {
  /// Devuelve la lista de IDs de recetas marcadas como favoritas localmente.
  Future<List<int>> getFavorites();

  /// Guarda el [id] de una receta en la lista de favoritos.
  Future<void> addFavorite(int id);

  /// Elimina el [id] de una receta de la lista de favoritos.
  Future<void> removeFavorite(int id);
}
