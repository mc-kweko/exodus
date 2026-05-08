import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/bible_entities.dart';
import '../../domain/repositories/bible_repository.dart';
import '../models/bible_models.dart';

/// Supabase implementation of BibleRepository
class BibleRepositoryImpl implements BibleRepository {
  final SupabaseClient _supabaseClient;

  BibleRepositoryImpl(this._supabaseClient);

  @override
  Future<List<BibleTranslation>> getTranslations() async {
    try {
      final data = await _supabaseClient
          .from('bible_translations')
          .select()
          .eq('is_public', true);

      return (data as List)
          .map((json) => BibleTranslationModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BibleTranslation?> getTranslation(String translationId) async {
    try {
      final data = await _supabaseClient
          .from('bible_translations')
          .select()
          .eq('id', translationId)
          .maybeSingle();

      if (data == null) return null;
      return BibleTranslationModel.fromJson(data as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<BibleVerse>> searchVerses({
    required String translationId,
    required String query,
    int limit = 50,
  }) async {
    try {
      final data = await _supabaseClient
          .from('bible_verses')
          .select()
          .eq('translation_id', translationId)
          .ilike('text', '%$query%')
          .limit(limit);

      return (data as List)
          .map((json) => BibleVerseModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<BibleVerse>> getChapterVerses({
    required String translationId,
    required String bookName,
    required int chapter,
  }) async {
    try {
      final data = await _supabaseClient
          .from('bible_verses')
          .select()
          .eq('translation_id', translationId)
          .eq('book_name', bookName)
          .eq('chapter', chapter)
          .order('verse', ascending: true);

      return (data as List)
          .map((json) => BibleVerseModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BibleVerse?> getVerse({
    required String translationId,
    required String bookName,
    required int chapter,
    required int verse,
  }) async {
    try {
      final data = await _supabaseClient
          .from('bible_verses')
          .select()
          .eq('translation_id', translationId)
          .eq('book_name', bookName)
          .eq('chapter', chapter)
          .eq('verse', verse)
          .maybeSingle();

      if (data == null) return null;
      return BibleVerseModel.fromJson(data as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<BibleBookmark>> getBookmarks() async {
    try {
      final user = _supabaseClient.auth.currentUser;
      if (user == null) return [];

      final data = await _supabaseClient
          .from('bible_bookmarks')
          .select()
          .eq('user_id', user.id)
          .order('created_at', ascending: false);

      return (data as List)
          .map((json) => BibleBookmarkModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BibleBookmark> addBookmark({
    required String verseId,
    String highlightColor = 'yellow',
    String? note,
  }) async {
    try {
      final user = _supabaseClient.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      final data = await _supabaseClient.from('bible_bookmarks').insert({
        'user_id': user.id,
        'verse_id': verseId,
        'highlight_color': highlightColor,
        'note': note,
      }).select().single();

      return BibleBookmarkModel.fromJson(data as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> removeBookmark(String bookmarkId) async {
    try {
      final user = _supabaseClient.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      await _supabaseClient
          .from('bible_bookmarks')
          .delete()
          .eq('id', bookmarkId)
          .eq('user_id', user.id);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateBookmarkColor(String bookmarkId, String color) async {
    try {
      final user = _supabaseClient.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      await _supabaseClient
          .from('bible_bookmarks')
          .update({'highlight_color': color})
          .eq('id', bookmarkId)
          .eq('user_id', user.id);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> downloadTranslation(String translationId) async {
    // TODO: Implement offline download with Isar/Hive
    try {
      await _supabaseClient
          .from('bible_verses')
          .select()
          .eq('translation_id', translationId);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Stream<List<BibleTranslation>> getTranslationsStream() {
    return Stream<void>.periodic(const Duration(minutes: 5))
        .asyncMap((_) => getTranslations());
  }
}
