import '../entities/announcement.dart';
import '../entities/church.dart';
import '../entities/church_event.dart';
import '../entities/prayer_request.dart';
import '../entities/sermon.dart';

abstract class ChurchRepository {
  // Membership
  Future<List<Church>> getMyChurches();
  Future<void> setActiveChurch(String churchId);
  Stream<List<Church>> watchMyChurches();
  Future<List<Church>> discoverChurches({String? query});
  Future<void> joinChurch(String churchId);
  Future<void> leaveChurch(String churchId);
  Future<bool> isAdmin(String churchId);

  // Church content
  Future<List<Announcement>> getAnnouncements(String churchId);
  Future<List<ChurchEvent>> getEvents(String churchId);
  Future<List<Sermon>> getSermons(String churchId);
  Future<List<PrayerRequest>> getPrayerRequests(String churchId);

  // Member actions
  Future<void> submitPrayerRequest({
    required String churchId,
    required String body,
    required bool isAnonymous,
  });

  // Admin actions
  Future<void> postAnnouncement({
    required String churchId,
    required String title,
    required String body,
  });
  Future<void> postEvent({
    required String churchId,
    required String title,
    required DateTime startsAt,
    String? description,
    String? location,
  });
  Future<void> postSermon({
    required String churchId,
    required String title,
    required String preacher,
    String? description,
    String? videoUrl,
  });
  Future<void> updateLiveStreamUrl({
    required String churchId,
    required String url,
  });
}
