import 'package:ukla_testing/domain/entities/recipe_step.dart';

class RecipeStepModel extends Steps {
  const RecipeStepModel({required super.order, required super.instruction});

  factory RecipeStepModel.fromJson(Map<String, dynamic> json) =>
      RecipeStepModel(
        order: json['order'] as int? ?? 0,
        instruction: json['instruction'] as String? ?? '',
      );
}
