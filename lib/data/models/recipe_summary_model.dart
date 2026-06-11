import 'package:ukla_testing/domain/entities/recipe_summary.dart';

class RecipeSummaryModel extends RecipeSummary {
  const RecipeSummaryModel({
    required super.id,
    required super.title,
    super.description,
    super.platform,
    super.creatorName,
    super.creatorThumbnail,
    super.servings,
    super.createdAt,
  });

  factory RecipeSummaryModel.fromJson(Map<String, dynamic> json) =>
      RecipeSummaryModel(
        id: json['id'] as int,
        title: json['title'] as String? ?? '',
        description: json['description'] as String?,
        platform: json['platform'] as String?,

        creatorName: json['creator']?['name'] as String?,
        creatorThumbnail: json['creator']?['thumbnailUrl'] as String?,

        servings: json['servings'] as int?,
        createdAt: json['createdAt'] != null
            ? DateTime.tryParse(json['createdAt'] as String)
            : null,
      );
}
