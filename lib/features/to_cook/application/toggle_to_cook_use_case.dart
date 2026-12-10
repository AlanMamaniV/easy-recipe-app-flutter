import '../domain/to_cook_repository.dart';

/// Caso de uso para alternar una receta dentro de la lista remota "Por cocinar".
///
/// Pertenece a la capa `application` de la feature `to_cook` y ejecuta el
/// endpoint protegido `POST /api/to_cook`.
class ToggleToCookUseCase {
  /// Recibe el contrato [ToCookRepository] mediante inyección de dependencias.
  const ToggleToCookUseCase(this._repository);

  final ToCookRepository _repository;

  /// Alterna (agrega si no está, quita si ya está) la receta [recipeId] en el backend.
  Future<void> execute(int recipeId) {
    return _repository.toggleToCook(recipeId);
  }
}
