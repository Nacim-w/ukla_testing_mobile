import 'package:ukla_testing/domain/entities/recipe.dart';
import 'package:ukla_testing/domain/repositories/recipe_repository.dart';

class ImportRecipe {
  final RecipeRepository repository;
  ImportRecipe(this.repository);
  Future<Recipe> call(String url) => repository.importRecipe(url);
}
