import 'package:equatable/equatable.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/entities/recipe_summary.dart';

abstract class RecipeState extends Equatable {
  const RecipeState();
  @override
  List<Object?> get props => [];
}

class RecipeInitial extends RecipeState {
  const RecipeInitial();
}

// Shown while import OR list load is happening
class RecipeLoading extends RecipeState {
  final String message;
  const RecipeLoading({this.message = 'Importing recipe...'});
  @override
  List<Object?> get props => [message];
}

// A single recipe was just imported — navigate to detail
class RecipeImported extends RecipeState {
  final Recipe recipe;
  const RecipeImported(this.recipe);
  @override
  List<Object?> get props => [recipe];
}

// Recipes list loaded
class RecipesLoaded extends RecipeState {
  final List<RecipeSummary> recipes;
  const RecipesLoaded(this.recipes);
  @override
  List<Object?> get props => [recipes];
}

// Single recipe detail loaded (from tapping list item)
class RecipeDetailLoaded extends RecipeState {
  final Recipe recipe;
  const RecipeDetailLoaded(this.recipe);
  @override
  List<Object?> get props => [recipe];
}

class RecipeError extends RecipeState {
  final String message;
  const RecipeError(this.message);
  @override
  List<Object?> get props => [message];
}
