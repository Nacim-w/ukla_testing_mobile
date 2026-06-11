import 'package:ukla_testing/domain/entities/recipe.dart';
import 'package:ukla_testing/domain/entities/recipe_summary.dart';

abstract class RecipeRepository {
  Future<Recipe> importRecipe(String url);
  Future<List<RecipeSummary>> getRecipes();
  Future<Recipe> getRecipeById(int id);
}
