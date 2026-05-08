import '../entities/bible_entities.dart';

/// Repository contract for Bible operations
abstract class BibleRepository {
  /// Get all available Bible translations
  Future<List<BibleTranslation>> getTranslations();

  /// Get a specific Bible translation
  Future<BibleTranslation?> getTranslation(String translationId);

  /// Search verses by keyword
  Future<List<BibleVerse>> searchVerses({
    required String translationId,
    required String query,
    int limit = 50,
  });

  /// Get verses for a specific book/chapter
  Future<List<BibleVerse>> getChapterVerses({
    required String translationId,
    required String bookName,
    required int chapter,
  });

  /// Get a specific verse
  Future<BibleVerse?> getVerse({
    required String translationId,
    required String bookName,
    required int chapter,
    required int verse,
  });

  /// Get user's bookmarks
  Future<List<BibleBookmark>> getBookmarks();

  /// Add a bookmark
  Future<BibleBookmark> addBookmark({
    required String verseId,
    String highlightColor = 'yellow',
    String? note,
  });

  /// Remove a bookmark
  Future<void> removeBookmark(String bookmarkId);

  /// Update bookmark highlight color
  Future<void> updateBookmarkColor(String bookmarkId, String color);

  /// Download a translation for offline use
  Future<void> downloadTranslation(String translationId);

  /// Stream of available translations
  Stream<List<BibleTranslation>> getTranslationsStream();
}
