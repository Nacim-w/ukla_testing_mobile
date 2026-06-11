import 'package:ukla_testing/domain/entities/recipe.dart';
import 'package:ukla_testing/domain/repositories/recipe_repository.dart';

class GetRecipeById {
  final RecipeRepository repository;
  GetRecipeById(this.repository);
  Future<Recipe> call(int id) => repository.getRecipeById(id);
}
