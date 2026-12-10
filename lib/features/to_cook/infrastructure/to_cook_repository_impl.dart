import '../domain/to_cook_repository.dart';
import 'remote/to_cook_api.dart';

/// Implementación de [ToCookRepository] que delega en [ToCookApi].
class ToCookRepositoryImpl implements ToCookRepository {
  /// Recibe el cliente HTTP [ToCookApi].
  const ToCookRepositoryImpl(this._api);

  final ToCookApi _api;

  @override
  Future<Set<int>> getToCookIds() => _api.getToCookIds();

  @override
  Future<void> toggleToCook(int recipeId) => _api.toggleToCook(recipeId);
}
