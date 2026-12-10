import 'package:flutter/material.dart';

import '../../home/domain/recipe.dart';
import '../../home/presentation/home_view_model.dart';
import '../../home/presentation/recipe_card.dart';
import 'to_cook_view_model.dart';

/// Pantalla que muestra las recetas guardadas en `GET /api/to_cook`.
class ToCookPage extends StatefulWidget {
  /// Crea [ToCookPage] con los ViewModels necesarios.
  const ToCookPage({
    super.key,
    required this.toCookViewModel,
    required this.homeViewModel,
    required this.onRecipeTap,
  });

  /// ViewModel de la lista remota "Por cocinar".
  final ToCookViewModel toCookViewModel;

  /// ViewModel del catálogo general.
  final HomeViewModel homeViewModel;

  /// Callback al tocar una receta.
  final void Function(Recipe recipe) onRecipeTap;

  @override
  State<ToCookPage> createState() => _ToCookPageState();
}

class _ToCookPageState extends State<ToCookPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(widget.toCookViewModel.loadToCook);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        widget.toCookViewModel,
        widget.homeViewModel,
      ]),
      builder: (context, _) {
        if (widget.toCookViewModel.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (widget.toCookViewModel.errorMessage != null) {
          return Center(child: Text(widget.toCookViewModel.errorMessage!));
        }

        final recipes = widget.toCookViewModel.filterRecipes(
          widget.homeViewModel.recipes,
        );
        if (recipes.isEmpty) {
          return const Center(child: Text('Tu lista "Por cocinar" está vacía.'));
        }

        return ListView.builder(
          itemCount: recipes.length,
          itemBuilder: (context, index) {
            final recipe = recipes[index];
            return RecipeCard(
              recipe: recipe,
              isFavorite: widget.homeViewModel.isFavorite(recipe.id),
              onTap: () => widget.onRecipeTap(recipe),
              onToggleFavorite: () =>
                  widget.homeViewModel.toggleFavorite(recipe.id),
            );
          },
        );
      },
    );
  }
}
