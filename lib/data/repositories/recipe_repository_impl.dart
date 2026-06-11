import 'package:dio/dio.dart';
import 'package:ukla_testing/data/datasources/recipe_remote_datasource.dart';
import 'package:ukla_testing/domain/entities/recipe.dart';
import 'package:ukla_testing/domain/entities/recipe_summary.dart';
import 'package:ukla_testing/domain/repositories/recipe_repository.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeRemoteDataSource dataSource;
  RecipeRepositoryImpl(this.dataSource);

  @override
  Future<Recipe> importRecipe(String url) async {
    try {
      return await dataSource.importRecipe(url);
    } on DioException catch (e) {
      throw Exception(_msg(e));
    }
  }

  @override
  Future<List<RecipeSummary>> getRecipes() async {
    try {
      return await dataSource.getRecipes();
    } on DioException catch (e) {
      throw Exception(_msg(e));
    }
  }

  @override
  Future<Recipe> getRecipeById(int id) async {
    try {
      return await dataSource.getRecipeById(id);
    } on DioException catch (e) {
      throw Exception(_msg(e));
    }
  }

  String _msg(DioException e) => e.response != null
      ? 'Server error ${e.response?.statusCode}: ${e.response?.data}'
      : e.message ?? 'Network error';
}
