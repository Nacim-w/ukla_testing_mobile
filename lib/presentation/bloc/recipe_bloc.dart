import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ukla_testing/domain/entities/recipe_summary.dart';

import '../../domain/usecases/import_recipe.dart';
import '../../domain/usecases/get_recipes.dart';
import '../../domain/usecases/get_recipe_by_id.dart';

import 'recipe_event.dart';
import 'recipe_state.dart';
import 'recipe_effect.dart';

class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {
  final ImportRecipe importRecipeUseCase;
  final GetRecipes getRecipesUseCase;
  final GetRecipeById getRecipeByIdUseCase;

  final _effectController = StreamController<RecipeEffect>.broadcast();
  Stream<RecipeEffect> get effects => _effectController.stream;

  List<RecipeSummary>? _cachedRecipes;

  RecipeBloc({
    required this.importRecipeUseCase,
    required this.getRecipesUseCase,
    required this.getRecipeByIdUseCase,
  }) : super(RecipeInitial()) {
    on<SharedUrlReceived>(_onSharedUrl);
    on<LoadRecipesRequested>(_onLoadRecipes);
    on<RecipeDetailRequested>(_onRecipeDetail);
  }

  Future<void> _onSharedUrl(
    SharedUrlReceived event,
    Emitter<RecipeState> emit,
  ) async {
    _effectController.add(ShowImportLoading());

    try {
      final recipe = await importRecipeUseCase(event.url);

      final recipes = await getRecipesUseCase();
      _cachedRecipes = recipes;

      emit(RecipesLoaded(recipes));

      _effectController.add(NavigateToRecipeDetail(recipe.id));
    } catch (e) {
      emit(RecipeError(e.toString()));
    }
  }

  Future<void> _onLoadRecipes(
    LoadRecipesRequested event,
    Emitter<RecipeState> emit,
  ) async {
    emit(const RecipeLoading(message: 'Loading recipes...'));

    try {
      final recipes = await getRecipesUseCase();
      _cachedRecipes = recipes;

      emit(RecipesLoaded(recipes));
    } catch (e) {
      emit(RecipeError(e.toString()));
    }
  }

  Future<void> _onRecipeDetail(
    RecipeDetailRequested event,
    Emitter<RecipeState> emit,
  ) async {
    emit(const RecipeLoading(message: 'Loading recipe...'));

    try {
      final recipe = await getRecipeByIdUseCase(event.id);
      emit(RecipeDetailLoaded(recipe));
    } catch (e) {
      emit(RecipeError(e.toString()));
    }
  }

  List<RecipeSummary>? get cachedRecipes => _cachedRecipes;

  @override
  Future<void> close() {
    _effectController.close();
    return super.close();
  }
}
