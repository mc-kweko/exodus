import 'package:flutter/foundation.dart';

@immutable
class Hymn {
  final String id;
  final int number;
  final String title;
  final String tune;
  final String lyrics;
  final String? author;
  final String? composer;
  final String? language;
  final String? category;
  final bool isPublic;
  final DateTime createdAt;

  const Hymn({
    required this.id,
    required this.number,
    required this.title,
    required this.tune,
    required this.lyrics,
    this.author,
    this.composer,
    this.language,
    this.category,
    this.isPublic = true,
    required this.createdAt,
  });

  List<String> get verses => lyrics
      .split(RegExp(r'\n\s*\n'))
      .map((verse) => verse.trim())
      .where((verse) => verse.isNotEmpty)
      .toList(growable: false);

  String get reference => '$number. $title';
}