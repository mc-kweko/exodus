import '../../domain/entities/bible_entities.dart';

/// Data model for BibleTranslation with JSON serialization
class BibleTranslationModel extends BibleTranslation {
  BibleTranslationModel({
    required String id,
    required String code,
    required String name,
    required String language,
    String? description,
    String? version,
    String? copyright,
    bool isPublic = true,
    required DateTime createdAt,
  }) : super(
    id: id,
    code: code,
    name: name,
    language: language,
    description: description,
    version: version,
    copyright: copyright,
    isPublic: isPublic,
    createdAt: createdAt,
  );

  factory BibleTranslationModel.fromJson(Map<String, dynamic> json) {
    return BibleTranslationModel(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      language: json['language'] as String,
      description: json['description'] as String?,
      version: json['version'] as String?,
      copyright: json['copyright'] as String?,
      isPublic: (json['is_public'] as bool?) ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'code': code,
    'name': name,
    'language': language,
    'description': description,
    'version': version,
    'copyright': copyright,
    'is_public': isPublic,
    'created_at': createdAt.toIso8601String(),
  };
}

/// Data model for BibleVerse with JSON serialization
class BibleVerseModel extends BibleVerse {
  BibleVerseModel({
    required String id,
    required String translationId,
    required String bookName,
    required int chapter,
    required int verse,
    required String text,
    bool isOffline = false,
    required DateTime createdAt,
  }) : super(
    id: id,
    translationId: translationId,
    bookName: bookName,
    chapter: chapter,
    verse: verse,
    text: text,
    isOffline: isOffline,
    createdAt: createdAt,
  );

  factory BibleVerseModel.fromJson(Map<String, dynamic> json) {
    return BibleVerseModel(
      id: json['id'] as String,
      translationId: json['translation_id'] as String,
      bookName: json['book_name'] as String,
      chapter: json['chapter'] as int,
      verse: json['verse'] as int,
      text: json['text'] as String,
      isOffline: (json['is_offline'] as bool?) ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'translation_id': translationId,
    'book_name': bookName,
    'chapter': chapter,
    'verse': verse,
    'text': text,
    'is_offline': isOffline,
    'created_at': createdAt.toIso8601String(),
  };
}

/// Data model for BibleBookmark with JSON serialization
class BibleBookmarkModel extends BibleBookmark {
  BibleBookmarkModel({
    required String id,
    required String userId,
    required String verseId,
    String highlightColor = 'yellow',
    String? note,
    required DateTime createdAt,
  }) : super(
    id: id,
    userId: userId,
    verseId: verseId,
    highlightColor: highlightColor,
    note: note,
    createdAt: createdAt,
  );

  factory BibleBookmarkModel.fromJson(Map<String, dynamic> json) {
    return BibleBookmarkModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      verseId: json['verse_id'] as String,
      highlightColor: (json['highlight_color'] as String?) ?? 'yellow',
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'verse_id': verseId,
    'highlight_color': highlightColor,
    'note': note,
    'created_at': createdAt.toIso8601String(),
  };
}
