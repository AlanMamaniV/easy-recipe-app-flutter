import 'package:flutter/material.dart';

import '../../home/domain/recipe.dart';
import '../../home/presentation/home_view_model.dart';
import '../../home/presentation/recipe_card.dart';

/// Pantalla que muestra las recetas marcadas como favoritas en SQLite.
class FavoritesPage extends StatelessWidget {
  /// Crea [FavoritesPage] recibiendo el [viewModel] compartido.
  const FavoritesPage({
    super.key,
    required this.viewModel,
    required this.onRecipeTap,
  });

  /// ViewModel compartido con [HomePage].
  final HomeViewModel viewModel;

  /// Callback al tocar una receta favorita.
  final void Function(Recipe recipe) onRecipeTap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final favorites = viewModel.favorites;
        if (favorites.isEmpty) {
          return const Center(child: Text('No tienes recetas favoritas aún.'));
        }

        return ListView.builder(
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final recipe = favorites[index];
            return RecipeCard(
              recipe: recipe,
              isFavorite: true,
              onTap: () => onRecipeTap(recipe),
              onToggleFavorite: () => viewModel.toggleFavorite(recipe.id),
            );
          },
        );
      },
    );
  }
}
