import '../../domain/recipe.dart';

/// Modelo DTO para deserializar el JSON de `/api/recipes` y `/api/recipes/{id}`.
class RecipeDto {
  /// Crea un [RecipeDto] a partir de los campos del JSON.
  const RecipeDto({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.ingredients,
    required this.instructions,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.difficulty,
    required this.cuisine,
  });

  /// ID de la receta.
  final int id;

  /// Nombre en el JSON del servidor.
  final String name;

  /// URL de imagen.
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

  /// Dificultad.
  final String difficulty;

  /// Tipo de cocina.
  final String cuisine;

  // CAMBIAR SEGÚN API: Reemplaza las claves JSON ('name', 'image', 'rating', etc.)
  // por los nombres exactos que devuelva tu nueva API.
  // Gracias a toDomain(), si mantienes los mismos campos en Recipe, el resto de la app no se rompe.
  /// Convierte un mapa JSON en [RecipeDto].
  factory RecipeDto.fromJson(Map<String, dynamic> json) {
    return RecipeDto(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      image: json['image'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      ingredients: List<String>.from(json['ingredients'] ?? const []),
      instructions: List<String>.from(json['instructions'] ?? const []),
      prepTimeMinutes: json['prepTimeMinutes'] as int? ?? 0,
      cookTimeMinutes: json['cookTimeMinutes'] as int? ?? 0,
      difficulty: json['difficulty'] as String? ?? '',
      cuisine: json['cuisine'] as String? ?? '',
    );
  }

  /// Mapea este DTO a la entidad de dominio [Recipe].
  Recipe toDomain() => Recipe(
    id: id,
    title: name,
    image: image,
    rating: rating,
    ingredients: ingredients,
    instructions: instructions,
    prepTimeMinutes: prepTimeMinutes,
    cookTimeMinutes: cookTimeMinutes,
    difficulty: difficulty,
    cuisine: cuisine,
  );
}
