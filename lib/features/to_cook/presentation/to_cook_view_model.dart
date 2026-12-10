import 'package:flutter/foundation.dart';

import '../../home/domain/recipe.dart';
import '../application/get_to_cook_use_case.dart';
import '../application/toggle_to_cook_use_case.dart';

/// ViewModel que administra la lista remota "Por cocinar" (`to_cook`).
class ToCookViewModel extends ChangeNotifier {
  /// Inyecta los casos de uso de `to_cook`.
  ToCookViewModel({
    required this._getToCook,
    required this._toggleToCook,
  });

  final GetToCookUseCase _getToCook;
  final ToggleToCookUseCase _toggleToCook;

  Set<int> _ids = {};
  bool _isLoading = false;
  String? _errorMessage;

  /// Indica si se está cargando la lista desde el servidor.
  bool get isLoading => _isLoading;

  /// Mensaje de error si falló la petición.
  String? get errorMessage => _errorMessage;

  /// Comprueba si [recipeId] está en la lista "Por cocinar".
  bool isInToCook(int recipeId) => _ids.contains(recipeId);

  /// Filtra las recetas del catálogo que están en "Por cocinar".
  List<Recipe> filterRecipes(List<Recipe> allRecipes) =>
      allRecipes.where((r) => _ids.contains(r.id)).toList();

  /// Carga los IDs desde `GET /api/to_cook`.
  Future<void> loadToCook() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _ids = await _getToCook.execute();
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Agrega o quita [recipeId] mediante `POST /api/to_cook`.
  Future<void> toggle(int recipeId) async {
    await _toggleToCook.execute(recipeId);
    if (_ids.contains(recipeId)) {
      _ids.remove(recipeId);
    } else {
      _ids.add(recipeId);
    }
    notifyListeners();
  }
}
