class Sermon {
  const Sermon({
    required this.id,
    required this.churchId,
    required this.title,
    required this.preacher,
    required this.createdAt,
    this.description,
    this.videoUrl,
    this.audioUrl,
  });

  final String id;
  final String churchId;
  final String title;
  final String preacher;
  final DateTime createdAt;
  final String? description;
  final String? videoUrl;
  final String? audioUrl;
}
