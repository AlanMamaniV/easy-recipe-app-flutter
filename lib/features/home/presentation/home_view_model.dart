import 'package:flutter/foundation.dart';

import '../../favorites/application/get_favorites_use_case.dart';
import '../../favorites/application/toggle_favorite_use_case.dart';
import '../application/get_recipes_use_case.dart';
import '../domain/recipe.dart';

/// ViewModel compartido (patrón MVVM) para el catálogo de recetas y favoritos.
///
/// Pertenece a la capa `presentation` de la feature `home`. Extiende
/// [ChangeNotifier] y se comparte mediante `get_it` entre `HomePage` y
/// `FavoritesPage` para mantener ambos listados sincronizados al instante.
///
/// Incluye manejo de errores con `try / catch` tanto al consultar el API remoto
/// como al leer o escribir favoritos en SQLite.
class HomeViewModel extends ChangeNotifier {
  /// Inyecta los casos de uso de recetas y favoritos.
  HomeViewModel({
    required this._getRecipes,
    required this._getFavorites,
    required this._toggleFavorite,
  });

  final GetRecipesUseCase _getRecipes;
  final GetFavoritesUseCase _getFavorites;
  final ToggleFavoriteUseCase _toggleFavorite;

  List<Recipe> _recipes = const [];
  Set<int> _favoriteIds = {};
  bool _isLoading = false;
  String? _errorMessage;

  /// Lista completa de recetas cargadas desde `GET /api/recipes`.
  List<Recipe> get recipes => List.unmodifiable(_recipes);

  /// Conjunto de IDs de recetas marcadas como favoritas en SQLite.
  Set<int> get favoriteIds => Set.unmodifiable(_favoriteIds);

  /// Subconjunto de [recipes] que el usuario marcó como favoritas.
  ///
  /// Se calcula en memoria cruzando las recetas del API con los IDs locales.
  List<Recipe> get favorites =>
      _recipes.where((recipe) => _favoriteIds.contains(recipe.id)).toList();

  /// Indica si se están cargando las recetas actualmente.
  bool get isLoading => _isLoading;

  /// Mensaje de error amigable si falló la carga de recetas, o `null` si todo salió bien.
  String? get errorMessage => _errorMessage;

  /// Verifica si la receta con [recipeId] está marcada como favorita.
  bool isFavorite(int recipeId) => _favoriteIds.contains(recipeId);

  /// Carga las recetas desde el API y los IDs favoritos desde SQLite.
  ///
  /// Si SQLite no está disponible en la plataforma actual (por ejemplo, en Web
  /// sin adaptador), captura el error de favoritos sin bloquear la carga del
  /// catálogo de recetas.
  Future<void> loadRecipes() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final fetchedRecipes = await _getRecipes.execute();
      _recipes = fetchedRecipes;

      try {
        final favIds = await _getFavorites.execute();
        _favoriteIds = favIds.toSet();
      } catch (_) {
        // Si SQLite no está soportado en el entorno actual, mantenemos el estado en memoria.
      }
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Agrega o quita una receta de favoritos persistiendo primero en SQLite.
  ///
  /// Usa `await` sobre [ToggleFavoriteUseCase.execute] para asegurar que la
  /// base de datos local quede actualizada antes de reconstruir la UI.
  Future<void> toggleFavorite(int recipeId) async {
    final currentlyFavorite = isFavorite(recipeId);
    try {
      final isNowFavorite = await _toggleFavorite.execute(
        id: recipeId,
        isCurrentlyFavorite: currentlyFavorite,
      );

      final updated = Set<int>.from(_favoriteIds);
      if (isNowFavorite) {
        updated.add(recipeId);
      } else {
        updated.remove(recipeId);
      }
      _favoriteIds = updated;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'No se pudo actualizar favoritos: $e';
      notifyListeners();
    }
  }
}
