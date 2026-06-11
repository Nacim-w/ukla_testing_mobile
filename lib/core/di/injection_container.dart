import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:ukla_testing/core/constants/api_constants.dart';
import 'package:ukla_testing/data/datasources/recipe_remote_datasource.dart';
import 'package:ukla_testing/data/repositories/recipe_repository_impl.dart';
import 'package:ukla_testing/domain/repositories/recipe_repository.dart';
import 'package:ukla_testing/domain/usecases/get_recipe_by_id.dart';
import 'package:ukla_testing/domain/usecases/get_recipes.dart';
import 'package:ukla_testing/domain/usecases/import_recipe.dart';
import 'package:ukla_testing/presentation/bloc/recipe_bloc.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  getIt.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 120),
        headers: {'Content-Type': 'application/json'},
      ),
    ),
  );

  getIt.registerLazySingleton(() => RecipeRemoteDataSource(getIt<Dio>()));

  getIt.registerLazySingleton<RecipeRepository>(
    () => RecipeRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton(() => ImportRecipe(getIt()));
  getIt.registerLazySingleton(() => GetRecipes(getIt()));
  getIt.registerLazySingleton(() => GetRecipeById(getIt()));

  getIt.registerFactory(
    () => RecipeBloc(
      importRecipeUseCase: getIt(),
      getRecipesUseCase: getIt(),
      getRecipeByIdUseCase: getIt(),
    ),
  );
}
