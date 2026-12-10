import '../domain/favorite_repository.dart';

/// Caso de uso para alternar (agregar o quitar) una receta en favoritos.
///
/// Pertenece a la capa `application` de la feature `favorites`.
/// Usa `await` explícito sobre las operaciones de [FavoriteRepository] para
/// garantizar que la escritura en SQLite finalice antes de actualizar la UI.
class ToggleFavoriteUseCase {
  /// Recibe el contrato [FavoriteRepository] inyectado por `get_it`.
  const ToggleFavoriteUseCase(this._repository);

  final FavoriteRepository _repository;

  /// Alterna el estado de favorito de la receta identificada por [id].
  ///
  /// Si [isCurrentlyFavorite] es `true`, elimina el registro; de lo contrario,
  /// lo inserta. Devuelve el nuevo estado (`true` si quedó como favorito).
  Future<bool> execute({
    required int id,
    required bool isCurrentlyFavorite,
  }) async {
    if (isCurrentlyFavorite) {
      await _repository.removeFavorite(id);
      return false;
    } else {
      await _repository.addFavorite(id);
      return true;
    }
  }
}
