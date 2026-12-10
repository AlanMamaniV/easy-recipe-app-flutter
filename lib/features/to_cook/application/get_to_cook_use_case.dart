import '../domain/to_cook_repository.dart';

/// Caso de uso para obtener los IDs de recetas en la lista "Por cocinar".
class GetToCookUseCase {
  /// Recibe el contrato [ToCookRepository].
  const GetToCookUseCase(this._repository);

  final ToCookRepository _repository;

  /// Consulta `GET /api/to_cook`.
  Future<Set<int>> execute() => _repository.getToCookIds();
}
