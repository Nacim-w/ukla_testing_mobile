import 'package:ukla_testing/domain/entities/ingredient.dart';

class IngredientModel extends Ingredient {
  const IngredientModel({required super.name, super.quantity});

  factory IngredientModel.fromJson(Map<String, dynamic> json) =>
      IngredientModel(
        name: json['name'] as String? ?? '',
        quantity: (json['quantity'] as num?)?.toDouble(),
      );
}
