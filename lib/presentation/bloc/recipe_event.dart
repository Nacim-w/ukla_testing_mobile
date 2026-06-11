import 'package:equatable/equatable.dart';

abstract class RecipeEvent extends Equatable {
  const RecipeEvent();
  @override
  List<Object?> get props => [];
}

class SharedUrlReceived extends RecipeEvent {
  final String url;
  const SharedUrlReceived(this.url);
  @override
  List<Object?> get props => [url];
}

class LoadRecipesRequested extends RecipeEvent {
  const LoadRecipesRequested();
}

class RecipeDetailRequested extends RecipeEvent {
  final int id;
  const RecipeDetailRequested(this.id);
  @override
  List<Object?> get props => [id];
}
