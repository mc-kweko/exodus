import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/local/bible_local_db.dart';

final bibleDbProvider = Provider<BibleLocalDb>((ref) => BibleLocalDb.instance);

final bibleBooksProvider = FutureProvider<List<String>>((ref) {
  return ref.watch(bibleDbProvider).getBooks();
});

final bibleChaptersProvider =
    FutureProvider.family<List<int>, String>((ref, book) {
  return ref.watch(bibleDbProvider).getChapters(book);
});

final bibleChapterVersesProvider =
    FutureProvider.family<List<Map<String, dynamic>>, ({String book, int chapter})>(
        (ref, args) {
  return ref.watch(bibleDbProvider).getChapterVerses(args.book, args.chapter);
});

final bibleSearchProvider =
    FutureProvider.family<List<Map<String, dynamic>>, String>((ref, query) {
  if (query.trim().length < 3) return Future.value([]);
  return ref.watch(bibleDbProvider).search(query.trim());
});
