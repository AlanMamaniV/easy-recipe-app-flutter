import 'package:get_it/get_it.dart';

import '../../features/comments/application/add_comment_use_case.dart';
import '../../features/comments/application/get_comments_use_case.dart';
import '../../features/comments/domain/comment_repository.dart';
import '../../features/comments/infrastructure/comment_repository_impl.dart';
import '../../features/comments/infrastructure/remote/comment_api.dart';
import '../../features/favorites/application/get_favorites_use_case.dart';
import '../../features/favorites/application/toggle_favorite_use_case.dart';
import '../../features/favorites/domain/favorite_repository.dart';
import '../../features/favorites/infrastructure/favorite_dao.dart';
import '../../features/favorites/infrastructure/favorite_repository_impl.dart';
import '../../features/home/application/get_recipe_detail_use_case.dart';
import '../../features/home/application/get_recipes_use_case.dart';
import '../../features/home/domain/recipe_repository.dart';
import '../../features/home/infrastructure/recipe_repository_impl.dart';
import '../../features/home/infrastructure/remote/recipe_api.dart';
import '../../features/home/presentation/home_view_model.dart';
import '../../features/home/presentation/recipe_detail_view_model.dart';
import '../../features/to_cook/application/get_to_cook_use_case.dart';
import '../../features/to_cook/application/toggle_to_cook_use_case.dart';
import '../../features/to_cook/domain/to_cook_repository.dart';
import '../../features/to_cook/infrastructure/remote/to_cook_api.dart';
import '../../features/to_cook/infrastructure/to_cook_repository_impl.dart';
import '../../features/to_cook/presentation/to_cook_view_model.dart';
import '../app_database.dart';

/// Contenedor global de dependencias con `get_it`.
final GetIt getIt = GetIt.instance;

/// Registra todas las dependencias en orden: API/DAO → Repository → UseCases → ViewModel.
void setupDependencies() {
  if (getIt.isRegistered<AppDatabase>()) return;

  // Base de datos SQLite y favoritos locales
  getIt.registerLazySingleton(() => AppDatabase());
  getIt.registerLazySingleton(() => FavoriteDao(getIt<AppDatabase>()));
  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(getIt<FavoriteDao>()),
  );
  getIt.registerLazySingleton(
    () => GetFavoritesUseCase(getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton(
    () => ToggleFavoriteUseCase(getIt<FavoriteRepository>()),
  );

  // Recetas (/api/recipes y /api/recipes/{id})
  getIt.registerLazySingleton(() => RecipeApi());
  getIt.registerLazySingleton<RecipeRepository>(
    () => RecipeRepositoryImpl(getIt<RecipeApi>()),
  );
  getIt.registerLazySingleton(
    () => GetRecipesUseCase(getIt<RecipeRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetRecipeDetailUseCase(getIt<RecipeRepository>()),
  );
  getIt.registerLazySingleton(
    () => HomeViewModel(
      getRecipes: getIt<GetRecipesUseCase>(),
      getFavorites: getIt<GetFavoritesUseCase>(),
      toggleFavorite: getIt<ToggleFavoriteUseCase>(),
    ),
  );

  // Lista remota Por cocinar (/api/to_cook)
  getIt.registerLazySingleton(() => ToCookApi());
  getIt.registerLazySingleton<ToCookRepository>(
    () => ToCookRepositoryImpl(getIt<ToCookApi>()),
  );
  getIt.registerLazySingleton(
    () => GetToCookUseCase(getIt<ToCookRepository>()),
  );
  getIt.registerLazySingleton(
    () => ToggleToCookUseCase(getIt<ToCookRepository>()),
  );
  getIt.registerLazySingleton(
    () => ToCookViewModel(
      getToCook: getIt<GetToCookUseCase>(),
      toggleToCook: getIt<ToggleToCookUseCase>(),
    ),
  );

  // Comentarios (/api/comments y /api/comments/{recipeId})
  getIt.registerLazySingleton(() => CommentApi());
  getIt.registerLazySingleton<CommentRepository>(
    () => CommentRepositoryImpl(getIt<CommentApi>()),
  );
  getIt.registerLazySingleton(
    () => GetCommentsUseCase(getIt<CommentRepository>()),
  );
  getIt.registerLazySingleton(
    () => AddCommentUseCase(getIt<CommentRepository>()),
  );

  // ViewModel nuevo por cada pantalla de detalle
  getIt.registerFactory(
    () => RecipeDetailViewModel(
      getRecipeDetail: getIt<GetRecipeDetailUseCase>(),
      getComments: getIt<GetCommentsUseCase>(),
      addComment: getIt<AddCommentUseCase>(),
    ),
  );
}
