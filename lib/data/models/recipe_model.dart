import 'package:ukla_testing/domain/entities/recipe.dart';

import 'creator_model.dart';
import 'ingredient_model.dart';
import 'recipe_step_model.dart';

class RecipeModel extends Recipe {
  const RecipeModel({
    required super.id,
    required super.title,
    super.description,
    super.servings,
    super.prepTimeMinutes,
    super.cookTimeMinutes,
    required super.sourceUrl,
    required super.ingredients,
    required super.steps,
    super.creator,
    super.createdAt,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) => RecipeModel(
    id: json['id'] as int,
    title: json['title'] as String? ?? '',
    description: json['description'] as String?,
    servings: json['servings'] as int?,
    prepTimeMinutes: json['prepTimeMinutes'] as int?,
    cookTimeMinutes: json['cookTimeMinutes'] as int?,
    sourceUrl: json['sourceUrl'] as String? ?? '',
    ingredients:
        (json['ingredients'] as List<dynamic>?)
            ?.map((e) => IngredientModel.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [],
    steps:
        (json['steps'] as List<dynamic>?)
            ?.map((e) => RecipeStepModel.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [],
    creator: json['creator'] != null
        ? CreatorModel.fromJson(json['creator'] as Map<String, dynamic>)
        : null,
    createdAt: json['createdAt'] != null
        ? DateTime.tryParse(json['createdAt'] as String)
        : null,
  );
}
