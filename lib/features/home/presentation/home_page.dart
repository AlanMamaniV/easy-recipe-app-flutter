import 'package:flutter/material.dart';

import '../domain/recipe.dart';
import 'home_view_model.dart';
import 'recipe_card.dart';

/// Pantalla principal que muestra la lista de recetas (`GET /api/recipes`).
///
/// Escucha a [HomeViewModel] mediante [ListenableBuilder].
class HomePage extends StatefulWidget {
  /// Crea [HomePage] con su [viewModel] y el callback [onRecipeTap].
  const HomePage({
    super.key,
    required this.viewModel,
    required this.onRecipeTap,
  });

  /// ViewModel compartido de recetas y favoritos.
  final HomeViewModel viewModel;

  /// Callback al seleccionar una receta.
  final void Function(Recipe recipe) onRecipeTap;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(widget.viewModel.loadRecipes);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        if (widget.viewModel.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (widget.viewModel.errorMessage != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: [
                Text(widget.viewModel.errorMessage!),
                FilledButton(
                  onPressed: widget.viewModel.loadRecipes,
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: widget.viewModel.recipes.length,
          itemBuilder: (context, index) {
            final recipe = widget.viewModel.recipes[index];
            return RecipeCard(
              recipe: recipe,
              isFavorite: widget.viewModel.isFavorite(recipe.id),
              onTap: () => widget.onRecipeTap(recipe),
              onToggleFavorite: () => widget.viewModel.toggleFavorite(recipe.id),
            );
          },
        );
      },
    );
  }
}
