import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/providers/active_church_provider.dart';
import '../../domain/entities/announcement.dart';
import '../../domain/entities/church.dart';
import '../../domain/entities/church_event.dart';
import '../../domain/entities/prayer_request.dart';
import '../../domain/entities/sermon.dart';
import '../../domain/repositories/church_repository.dart';
import '../models/church_model.dart';

class ChurchRepositoryImpl implements ChurchRepository {
  ChurchRepositoryImpl({
    required SupabaseClient? client,
    required ActiveChurchNotifier activeChurchNotifier,
  })  : _client = client,
        _activeChurchNotifier = activeChurchNotifier;

  final SupabaseClient? _client;
  final ActiveChurchNotifier _activeChurchNotifier;

  String get _uid => _client!.auth.currentUser!.id;

  // ── Membership ──────────────────────────────────────────────

  @override
  Future<List<Church>> getMyChurches() async {
    if (_client == null) return const [];
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return const [];
    // Step 1: get church IDs from memberships (no join into churches)
    final memRes = await _client
        .from('memberships')
        .select('church_id')
        .eq('user_id', userId)
        .eq('is_active', true);
    final ids = (memRes as List)
        .cast<Map<String, dynamic>>()
        .map((e) => e['church_id'] as String)
        .toList();
    if (ids.isEmpty) return const [];
    // Step 2: fetch churches by ID (service-role-style direct select)
    final churchRes = await _client
        .from('churches')
        .select('id,name,logo_url,banner_url,denomination,description,location_address,live_stream_url,status')
        .inFilter('id', ids);
    return (churchRes as List)
        .cast<Map<String, dynamic>>()
        .map(ChurchModel.fromJson)
        .toList(growable: false);
  }

  @override
  Future<void> setActiveChurch(String churchId) =>
      _activeChurchNotifier.setActiveChurch(churchId);

  @override
  Stream<List<Church>> watchMyChurches() async* {
    yield await getMyChurches();
  }

  @override
  Future<List<Church>> discoverChurches({String? query}) async {
    if (_client == null) return const [];
    var q = _client.from('churches').select(
        'id,name,logo_url,banner_url,denomination,description,location_address,live_stream_url,status');
    if (query != null && query.isNotEmpty) {
      q = q.ilike('name', '%$query%');
    }
    final response = await q.order('name');
    return (response as List)
        .cast<Map<String, dynamic>>()
        .map(ChurchModel.fromJson)
        .toList(growable: false);
  }

  @override
  Future<void> joinChurch(String churchId) async {
    await _client!.from('memberships').upsert({
      'user_id': _uid,
      'church_id': churchId,
      'role': 'user',
      'is_active': true,
    });
  }

  @override
  Future<void> leaveChurch(String churchId) async {
    await _client!
        .from('memberships')
        .update({'is_active': false})
        .eq('user_id', _uid)
        .eq('church_id', churchId);
  }

  @override
  Future<bool> isAdmin(String churchId) async {
    if (_client == null) return false;
    final res = await _client
        .from('memberships')
        .select('role')
        .eq('user_id', _uid)
        .eq('church_id', churchId)
        .eq('is_active', true)
        .maybeSingle();
    return res != null && res['role'] == 'church_admin';
  }

  // ── Announcements ───────────────────────────────────────────

  @override
  Future<List<Announcement>> getAnnouncements(String churchId) async {
    if (_client == null) return const [];
    final res = await _client
        .from('announcements')
        .select('id,church_id,title,content,created_by,created_at')
        .eq('church_id', churchId)
        .order('created_at', ascending: false);
    return (res as List).cast<Map<String, dynamic>>().map((e) => Announcement(
          id: e['id'] as String,
          churchId: e['church_id'] as String,
          title: e['title'] as String,
          body: e['content'] as String,
          createdAt: DateTime.parse(e['created_at'] as String),
          authorName: null,
        )).toList(growable: false);
  }

  // ── Events ──────────────────────────────────────────────────

  @override
  Future<List<ChurchEvent>> getEvents(String churchId) async {
    if (_client == null) return const [];
    // DB: events has event_date (not starts_at), location column exists
    final res = await _client
        .from('events')
        .select('id,church_id,title,description,event_date,location')
        .eq('church_id', churchId)
        .gte('event_date', DateTime.now().toIso8601String())
        .order('event_date');
    return (res as List).cast<Map<String, dynamic>>().map((e) => ChurchEvent(
          id: e['id'] as String,
          churchId: e['church_id'] as String,
          title: e['title'] as String,
          startsAt: DateTime.parse(e['event_date'] as String),
          description: e['description'] as String?,
          location: e['location'] as String?,
        )).toList(growable: false);
  }

  // ── Sermons ─────────────────────────────────────────────────

  @override
  Future<List<Sermon>> getSermons(String churchId) async {
    if (_client == null) return const [];
    // DB: sermons has pastor_name (not preacher), sermon_date (not created_at)
    final res = await _client
        .from('sermons')
        .select('id,church_id,title,pastor_name,description,video_url,audio_url,sermon_date,created_at')
        .eq('church_id', churchId)
        .order('sermon_date', ascending: false);
    return (res as List).cast<Map<String, dynamic>>().map((e) => Sermon(
          id: e['id'] as String,
          churchId: e['church_id'] as String,
          title: e['title'] as String,
          preacher: e['pastor_name'] as String? ?? 'Unknown',
          createdAt: DateTime.parse(
              (e['sermon_date'] ?? e['created_at']) as String),
          description: e['description'] as String?,
          videoUrl: e['video_url'] as String?,
          audioUrl: e['audio_url'] as String?,
        )).toList(growable: false);
  }

  // ── Prayer Requests ─────────────────────────────────────────

  @override
  Future<List<PrayerRequest>> getPrayerRequests(String churchId) async {
    if (_client == null) return const [];
    final res = await _client
        .from('prayer_requests')
        .select('id,church_id,user_id,title,description,is_anonymous,created_at')
        .eq('church_id', churchId)
        .eq('is_active', true)
        .order('created_at', ascending: false);
    return (res as List).cast<Map<String, dynamic>>().map((e) {
      final anon = e['is_anonymous'] as bool? ?? false;
      final title = e['title'] as String? ?? '';
      final desc  = e['description'] as String? ?? '';
      return PrayerRequest(
        id: e['id'] as String,
        churchId: e['church_id'] as String,
        userId: e['user_id'] as String,
        body: title.isNotEmpty && desc.isNotEmpty
            ? '$title\n$desc'
            : title.isNotEmpty ? title : desc,
        createdAt: DateTime.parse(e['created_at'] as String),
        displayName: null,
        isAnonymous: anon,
      );
    }).toList(growable: false);
  }

  @override
  Future<void> submitPrayerRequest({
    required String churchId,
    required String body,
    required bool isAnonymous,
  }) async {
    await _client!.from('prayer_requests').insert({
      'church_id': churchId,
      'user_id': _uid,
      'title': body.length > 80 ? body.substring(0, 80) : body,
      'description': body,
      'is_anonymous': isAnonymous,
      'is_active': true,
    });
  }

  // ── Admin actions ───────────────────────────────────────────

  @override
  Future<void> postAnnouncement({
    required String churchId,
    required String title,
    required String body,
  }) async {
    await _client!.from('announcements').insert({
      'church_id': churchId,
      'title': title,
      'content': body,
      'created_by': _uid,
    });
  }

  @override
  Future<void> postEvent({
    required String churchId,
    required String title,
    required DateTime startsAt,
    String? description,
    String? location,
  }) async {
    await _client!.from('events').insert({
      'church_id': churchId,
      'title': title,
      'event_date': startsAt.toIso8601String(),
      if (description != null) 'description': description,
      if (location != null) 'location': location,
      'created_by': _uid,
    });
  }

  @override
  Future<void> postSermon({
    required String churchId,
    required String title,
    required String preacher,
    String? description,
    String? videoUrl,
  }) async {
    await _client!.from('sermons').insert({
      'church_id': churchId,
      'title': title,
      'pastor_name': preacher,
      'sermon_date': DateTime.now().toIso8601String().substring(0, 10),
      if (description != null) 'description': description,
      if (videoUrl != null) 'video_url': videoUrl,
      'created_by': _uid,
    });
  }

  @override
  Future<void> updateLiveStreamUrl({
    required String churchId,
    required String url,
  }) async {
    // live_stream_url column — added via migration
    await _client!
        .from('churches')
        .update({'live_stream_url': url})
        .eq('id', churchId);
  }
}
