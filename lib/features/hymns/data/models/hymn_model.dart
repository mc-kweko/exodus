import '../../domain/entities/hymn.dart';

class HymnModel extends Hymn {
  const HymnModel({
    required super.id,
    required super.number,
    required super.title,
    required super.tune,
    required super.lyrics,
    super.author,
    super.composer,
    super.language,
    super.category,
    super.isPublic,
    required super.createdAt,
  });

  factory HymnModel.fromJson(Map<String, dynamic> json) {
    return HymnModel(
      id: json['id'] as String,
      number: (json['hymn_number'] as num?)?.toInt() ?? 0,
      title: json['title'] as String,
      tune: (json['tune'] as String?) ?? '',
      lyrics: json['lyrics'] as String,
      author: json['author'] as String?,
      composer: json['composer'] as String?,
      language: json['language'] as String?,
      category: json['category'] as String?,
      isPublic: json['is_public'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}