class Creator {
  final int id;
  final String name;
  final String? profileUrl;
  final String? thumbnail;
  final String? sourceUrl;
  final String? platform;

  const Creator({
    required this.id,
    required this.name,
    this.profileUrl,
    this.thumbnail,
    this.sourceUrl,
    this.platform,
  });
}
