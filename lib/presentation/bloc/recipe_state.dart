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

class RecipeLoading extends RecipeState {
  final String message;
  const RecipeLoading({this.message = 'Importing recipe...'});
  @override
  List<Object?> get props => [message];
}

class RecipeImported extends RecipeState {
  final Recipe recipe;
  const RecipeImported(this.recipe);
  @override
  List<Object?> get props => [recipe];
}

class RecipesLoaded extends RecipeState {
  final List<RecipeSummary> recipes;
  const RecipesLoaded(this.recipes);
  @override
  List<Object?> get props => [recipes];
}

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
