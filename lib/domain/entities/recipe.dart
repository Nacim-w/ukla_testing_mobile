import 'package:ukla_testing/domain/entities/creator.dart';
import 'package:ukla_testing/domain/entities/ingredient.dart';
import 'package:ukla_testing/domain/entities/recipe_step.dart';

class Recipe {
  final int id;
  final String title;
  final String? description;
  final int? servings;
  final int? prepTimeMinutes;
  final int? cookTimeMinutes;
  final String sourceUrl;
  final List<Ingredient> ingredients;
  final List<Steps> steps;
  final Creator? creator;
  final DateTime? createdAt;

  const Recipe({
    required this.id,
    required this.title,
    this.description,
    this.servings,
    this.prepTimeMinutes,
    this.cookTimeMinutes,
    required this.sourceUrl,
    required this.ingredients,
    required this.steps,
    this.creator,
    this.createdAt,
  });
}
