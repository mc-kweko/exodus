import '../entities/bible_entities.dart';
import '../repositories/bible_repository.dart';

/// Use case for searching Bible verses
class SearchBibleVersesUseCase {
  final BibleRepository _repository;

  SearchBibleVersesUseCase(this._repository);

  Future<List<BibleVerse>> call({
    required String translationId,
    required String query,
    int limit = 50,
  }) {
    return _repository.searchVerses(
      translationId: translationId,
      query: query,
      limit: limit,
    );
  }
}

/// Use case for getting chapter verses
class GetChapterVersesUseCase {
  final BibleRepository _repository;

  GetChapterVersesUseCase(this._repository);

  Future<List<BibleVerse>> call({
    required String translationId,
    required String bookName,
    required int chapter,
  }) {
    return _repository.getChapterVerses(
      translationId: translationId,
      bookName: bookName,
      chapter: chapter,
    );
  }
}

/// Use case for bookmarking a verse
class BookmarkVerseUseCase {
  final BibleRepository _repository;

  BookmarkVerseUseCase(this._repository);

  Future<BibleBookmark> call({
    required String verseId,
    String highlightColor = 'yellow',
    String? note,
  }) {
    return _repository.addBookmark(
      verseId: verseId,
      highlightColor: highlightColor,
      note: note,
    );
  }
}
