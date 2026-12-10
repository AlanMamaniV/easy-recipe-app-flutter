/// Entidad de dominio que representa una receta.
///
/// Pertenece a la capa `domain` de `home` y no depende de JSON ni de Flutter.
class Recipe {
  /// Crea una nueva instancia inmutable de [Recipe].
  const Recipe({
    required this.id,
    required this.title,
    required this.image,
    required this.rating,
    this.ingredients = const [],
    this.instructions = const [],
    this.prepTimeMinutes = 0,
    this.cookTimeMinutes = 0,
    this.difficulty = '',
    this.cuisine = '',
  });

  /// Identificador único de la receta.
  final int id;

  /// Nombre de la receta (mapeado desde `name` en el JSON).
  final String title;

  /// URL de la imagen de la receta.
  final String image;

  /// Calificación promedio.
  final double rating;

  /// Lista de ingredientes.
  final List<String> ingredients;

  /// Pasos de preparación.
  final List<String> instructions;

  /// Minutos de preparación.
  final int prepTimeMinutes;

  /// Minutos de cocción.
  final int cookTimeMinutes;

  /// Nivel de dificultad (ej. `Easy`, `Medium`).
  final String difficulty;

  /// Tipo de cocina (ej. `Italian`).
  final String cuisine;
}
