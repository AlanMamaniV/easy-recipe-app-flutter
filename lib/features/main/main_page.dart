import 'package:flutter/material.dart';

import '../../core/di/dependency_injection.dart';
import '../favorites/presentation/favorites_page.dart';
import '../home/domain/recipe.dart';
import '../home/presentation/home_page.dart';
import '../home/presentation/home_view_model.dart';
import '../home/presentation/recipe_detail_page.dart';
import '../home/presentation/recipe_detail_view_model.dart';
import '../to_cook/presentation/to_cook_page.dart';
import '../to_cook/presentation/to_cook_view_model.dart';

/// Pantalla principal con [NavigationBar] para alternar entre Recetas,
/// Favoritos (SQLite) y Por cocinar (`/api/to_cook`).
class MainPage extends StatefulWidget {
  /// Crea el contenedor principal con pestañas.
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  late final _homeViewModel = getIt<HomeViewModel>();
  late final _toCookViewModel = getIt<ToCookViewModel>();

  static const _titles = ['Recetas', 'Favoritos', 'Por cocinar'];

  void _openDetail(Recipe recipe) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RecipeDetailPage(
          initialRecipe: recipe,
          detailViewModel: getIt<RecipeDetailViewModel>(),
          homeViewModel: _homeViewModel,
          toCookViewModel: _toCookViewModel,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomePage(viewModel: _homeViewModel, onRecipeTap: _openDetail),
          FavoritesPage(viewModel: _homeViewModel, onRecipeTap: _openDetail),
          ToCookPage(
            toCookViewModel: _toCookViewModel,
            homeViewModel: _homeViewModel,
            onRecipeTap: _openDetail,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Recetas'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favoritos'),
          NavigationDestination(
            icon: Icon(Icons.soup_kitchen),
            label: 'Por cocinar',
          ),
        ],
      ),
    );
  }
}
