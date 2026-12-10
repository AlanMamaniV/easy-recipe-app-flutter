import 'package:flutter/material.dart';

import '../../comments/presentation/comments_section.dart';
import '../../to_cook/presentation/to_cook_view_model.dart';
import '../domain/recipe.dart';
import 'home_view_model.dart';
import 'recipe_detail_view_model.dart';

/// Pantalla de detalle de receta con animación [Hero], ingredientes, pasos,
/// botón "Por cocinar" (`POST /api/to_cook`) y comentarios.
class RecipeDetailPage extends StatefulWidget {
  /// Crea la pantalla de detalle para [initialRecipe].
  const RecipeDetailPage({
    super.key,
    required this.initialRecipe,
    required this.detailViewModel,
    required this.homeViewModel,
    required this.toCookViewModel,
  });

  /// Receta seleccionada desde la lista.
  final Recipe initialRecipe;

  /// ViewModel de detalle y comentarios.
  final RecipeDetailViewModel detailViewModel;

  /// ViewModel compartido para favoritos locales.
  final HomeViewModel homeViewModel;

  /// ViewModel compartido para la lista remota "Por cocinar".
  final ToCookViewModel toCookViewModel;

  @override
  State<RecipeDetailPage> createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => widget.detailViewModel.load(widget.initialRecipe));
  }

  @override
  void dispose() {
    widget.detailViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        widget.detailViewModel,
        widget.homeViewModel,
        widget.toCookViewModel,
      ]),
      builder: (context, _) {
        final recipe = widget.detailViewModel.recipe ?? widget.initialRecipe;
        final isFav = widget.homeViewModel.isFavorite(recipe.id);
        final inToCook = widget.toCookViewModel.isInToCook(recipe.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(recipe.title),
            actions: [
              IconButton(
                onPressed: () => widget.homeViewModel.toggleFavorite(recipe.id),
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : null,
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Hero(
                tag: 'recipe-${recipe.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    recipe.image,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '★ ${recipe.rating} · ${recipe.cuisine} · ${recipe.difficulty}',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                onPressed: () => widget.toCookViewModel.toggle(recipe.id),
                icon: Icon(
                  inToCook ? Icons.bookmark_added : Icons.bookmark_add_outlined,
                ),
                label: Text(
                  inToCook ? 'Quitar de Por cocinar' : 'Agregar a Por cocinar',
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Ingredientes',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              ...recipe.ingredients.map((item) => Text('• $item')),
              const SizedBox(height: 16),
              Text(
                'Preparación',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              ...recipe.instructions.asMap().entries.map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text('${e.key + 1}. ${e.value}'),
                ),
              ),
              const Divider(height: 32),
              CommentsSection(
                comments: widget.detailViewModel.comments,
                onSubmit: widget.detailViewModel.addComment,
              ),
            ],
          ),
        );
      },
    );
  }
}
