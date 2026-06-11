class RecipeSummary {
  final int id;
  final String title;
  final String? description;
  final String? platform;
  final String? creatorName;
  final String? creatorThumbnail;
  final int? servings;
  final DateTime? createdAt;

  const RecipeSummary({
    required this.id,
    required this.title,
    this.description,
    this.platform,
    this.creatorName,
    this.creatorThumbnail,
    this.servings,
    this.createdAt,
  });
}
