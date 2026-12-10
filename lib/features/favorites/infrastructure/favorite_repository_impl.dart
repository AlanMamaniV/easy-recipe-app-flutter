import '../domain/favorite_repository.dart';
import 'favorite_dao.dart';

/// Implementación concreta (adaptador) de [FavoriteRepository] respaldada por SQLite.
///
/// Pertenece a la capa `infrastructure` y delega las operaciones SQL en [FavoriteDao].
class FavoriteRepositoryImpl implements FavoriteRepository {
  /// Recibe el DAO encargado de las consultas SQLite.
  const FavoriteRepositoryImpl(this._dao);

  final FavoriteDao _dao;

  @override
  Future<List<int>> getFavorites() => _dao.getFavorites();

  @override
  Future<void> addFavorite(int id) => _dao.addFavorite(id);

  @override
  Future<void> removeFavorite(int id) => _dao.removeFavorite(id);
}
