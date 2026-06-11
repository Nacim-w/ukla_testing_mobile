import 'package:dio/dio.dart';
import 'package:ukla_testing/core/constants/api_constants.dart';
import 'package:ukla_testing/data/models/recipe_model.dart';
import 'package:ukla_testing/data/models/recipe_summary_model.dart';

class RecipeRemoteDataSource {
  final Dio dio;
  RecipeRemoteDataSource(this.dio);

  Future<RecipeModel> importRecipe(String url) async {
    final response = await dio.post(
      ApiConstants.recipesEndpoint,
      data: {'url': url},
    );
    return RecipeModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<RecipeSummaryModel>> getRecipes() async {
    final response = await dio.get(ApiConstants.recipesEndpoint);
    return (response.data as List<dynamic>)
        .map((e) => RecipeSummaryModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<RecipeModel> getRecipeById(int id) async {
    final response = await dio.get(ApiConstants.recipeByIdEndpoint(id));
    return RecipeModel.fromJson(response.data as Map<String, dynamic>);
  }
}
