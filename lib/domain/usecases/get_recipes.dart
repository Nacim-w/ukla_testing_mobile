import 'package:ukla_testing/domain/entities/recipe_summary.dart';
import 'package:ukla_testing/domain/repositories/recipe_repository.dart';

class GetRecipes {
  final RecipeRepository repository;
  GetRecipes(this.repository);
  Future<List<RecipeSummary>> call() => repository.getRecipes();
}
