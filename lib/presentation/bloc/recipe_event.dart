import 'package:equatable/equatable.dart';

abstract class RecipeEvent extends Equatable {
  const RecipeEvent();
  @override
  List<Object?> get props => [];
}

// Fired when a URL arrives from the share sheet
class SharedUrlReceived extends RecipeEvent {
  final String url;
  const SharedUrlReceived(this.url);
  @override
  List<Object?> get props => [url];
}

// Fired to load the recipes list screen
class LoadRecipesRequested extends RecipeEvent {
  const LoadRecipesRequested();
}

// Fired when user taps a recipe in the list
class RecipeDetailRequested extends RecipeEvent {
  final int id;
  const RecipeDetailRequested(this.id);
  @override
  List<Object?> get props => [id];
}
