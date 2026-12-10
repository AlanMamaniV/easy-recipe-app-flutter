import 'package:flutter/material.dart';

import '../domain/recipe.dart';

/// Tarjeta reutilizable para mostrar una [Recipe] con imagen, rating y favorito.
class RecipeCard extends StatelessWidget {
  /// Crea una tarjeta para la [recipe] indicada.
  const RecipeCard({
    super.key,
    required this.recipe,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
  });

  /// Receta a mostrar.
  final Recipe recipe;

  /// Indica si la receta está guardada en favoritos locales (SQLite).
  final bool isFavorite;

  /// Callback al pulsar la tarjeta para abrir el detalle.
  final VoidCallback onTap;

  /// Callback al pulsar el icono de corazón.
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'recipe-${recipe.id}',
              child: Image.network(
                recipe.image,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            ListTile(
              title: Text(recipe.title),
              subtitle: Text('★ ${recipe.rating} · ${recipe.cuisine}'),
              trailing: IconButton(
                onPressed: onToggleFavorite,
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
