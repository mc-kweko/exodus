import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/active_church_provider.dart';
import '../../../../core/supabase/supabase_client_provider.dart';
import '../../data/repositories/church_repository_impl.dart';
import '../../domain/entities/announcement.dart';
import '../../domain/entities/church.dart';
import '../../domain/entities/church_event.dart';
import '../../domain/entities/prayer_request.dart';
import '../../domain/entities/sermon.dart';
import '../../domain/repositories/church_repository.dart';
import '../../domain/usecases/set_active_church_usecase.dart';

final churchRepositoryProvider = Provider<ChurchRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  final activeChurchNotifier = ref.read(activeChurchProvider.notifier);
  return ChurchRepositoryImpl(
    client: client,
    activeChurchNotifier: activeChurchNotifier,
  );
});

final setActiveChurchUseCaseProvider = Provider<SetActiveChurchUseCase>((ref) {
  return SetActiveChurchUseCase(ref.watch(churchRepositoryProvider));
});

final myChurchesProvider = FutureProvider<List<Church>>((ref) async {
  return ref.watch(churchRepositoryProvider).getMyChurches();
});

final discoverChurchesProvider =
    FutureProvider.family<List<Church>, String>((ref, query) async {
  return ref.watch(churchRepositoryProvider).discoverChurches(query: query);
});

final isAdminProvider =
    FutureProvider.family<bool, String>((ref, churchId) async {
  return ref.watch(churchRepositoryProvider).isAdmin(churchId);
});

final announcementsProvider =
    FutureProvider.family<List<Announcement>, String>((ref, churchId) async {
  return ref.watch(churchRepositoryProvider).getAnnouncements(churchId);
});

final eventsProvider =
    FutureProvider.family<List<ChurchEvent>, String>((ref, churchId) async {
  return ref.watch(churchRepositoryProvider).getEvents(churchId);
});

final sermonsProvider =
    FutureProvider.family<List<Sermon>, String>((ref, churchId) async {
  return ref.watch(churchRepositoryProvider).getSermons(churchId);
});

final prayerRequestsProvider =
    FutureProvider.family<List<PrayerRequest>, String>((ref, churchId) async {
  return ref.watch(churchRepositoryProvider).getPrayerRequests(churchId);
});
