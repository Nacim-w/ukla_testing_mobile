import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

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
    print("🔥 BLOC RECEIVED SharedUrlReceived: ${event.url}");

    emit(const RecipeLoading(message: 'Importing your recipe...'));

    try {
      print("🚀 Calling importRecipeUseCase with: ${event.url}");

      final recipe = await importRecipeUseCase(event.url);

      print("✅ Recipe imported successfully: ${recipe.id}");

      _effectController.add(NavigateToRecipeDetail(recipe.id));

      final recipes = await getRecipesUseCase();
      emit(RecipesLoaded(recipes));

      print("📦 Recipes reloaded after import");
    } catch (e) {
      print("❌ ERROR in import flow: $e");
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

  @override
  Future<void> close() {
    _effectController.close();
    return super.close();
  }
}
