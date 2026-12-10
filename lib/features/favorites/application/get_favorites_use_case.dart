import '../domain/favorite_repository.dart';

/// Caso de uso para obtener todos los IDs de recetas favoritas almacenadas.
///
/// Pertenece a la capa `application` de la feature `favorites`.
class GetFavoritesUseCase {
  /// Recibe el contrato [FavoriteRepository] inyectado por `get_it`.
  const GetFavoritesUseCase(this._repository);

  final FavoriteRepository _repository;

  /// Consulta y retorna la lista de IDs de recetas favoritas.
  Future<List<int>> execute() {
    return _repository.getFavorites();
  }
}
