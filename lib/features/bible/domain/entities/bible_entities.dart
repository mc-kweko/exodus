import 'package:flutter/foundation.dart';

/// Bible translation entity
@immutable
class BibleTranslation {
  final String id;
  final String code;
  final String name;
  final String language;
  final String? description;
  final String? version;
  final String? copyright;
  final bool isPublic;
  final DateTime createdAt;

  const BibleTranslation({
    required this.id,
    required this.code,
    required this.name,
    required this.language,
    this.description,
    this.version,
    this.copyright,
    this.isPublic = true,
    required this.createdAt,
  });

  @override
  String toString() => 'BibleTranslation(code: $code, name: $name, language: $language)';
}

/// Bible verse entity
@immutable
class BibleVerse {
  final String id;
  final String translationId;
  final String bookName;
  final int chapter;
  final int verse;
  final String text;
  final bool isOffline;
  final DateTime createdAt;

  const BibleVerse({
    required this.id,
    required this.translationId,
    required this.bookName,
    required this.chapter,
    required this.verse,
    required this.text,
    this.isOffline = false,
    required this.createdAt,
  });

  /// Full reference like "John 3:16"
  String get reference => '$bookName $chapter:$verse';

  @override
  String toString() => 'BibleVerse($reference)';
}

/// Bible bookmark entity
@immutable
class BibleBookmark {
  final String id;
  final String userId;
  final String verseId;
  final String highlightColor;
  final String? note;
  final DateTime createdAt;

  const BibleBookmark({
    required this.id,
    required this.userId,
    required this.verseId,
    this.highlightColor = 'yellow',
    this.note,
    required this.createdAt,
  });

  @override
  String toString() => 'BibleBookmark(verseId: $verseId, color: $highlightColor)';
}
