import 'package:ukla_testing/domain/entities/creator.dart';

class CreatorModel extends Creator {
  const CreatorModel({
    required super.id,
    required super.name,
    super.profileUrl,
    super.thumbnail,
    super.sourceUrl,
    super.platform,
  });

  factory CreatorModel.fromJson(Map<String, dynamic> json) => CreatorModel(
    id: json['id'] as int,
    name: json['name'] as String? ?? '',
    profileUrl: json['profileUrl'] as String?,
    thumbnail: json['thumbnail'] as String?,
    sourceUrl: json['sourceUrl'] as String?,
    platform: json['platform'] as String?,
  );
}
