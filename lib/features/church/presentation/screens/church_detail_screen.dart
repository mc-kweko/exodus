import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../../domain/entities/church.dart';
import '../providers/church_providers.dart';
import 'admin_dashboard_screen.dart';
import 'donate_screen.dart';
import 'prayer_request_screen.dart';

class ChurchDetailScreen extends ConsumerWidget {
  const ChurchDetailScreen({super.key, required this.church});
  final Church church;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdmin = ref.watch(isAdminProvider(church.id));

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              expandedHeight: 180,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(church.name,
                    style: const TextStyle(
                        color: Colors.white,
                        shadows: [Shadow(blurRadius: 4)])),
                background: church.bannerUrl != null
                    ? Image.network(church.bannerUrl!, fit: BoxFit.cover)
                    : Container(color: AppThemeColors.primary),
              ),
              actions: [
                if (church.liveStreamUrl != null)
                  IconButton(
                    icon: const Icon(Icons.live_tv_rounded,
                        color: Colors.white),
                    tooltip: 'Watch Live',
                    onPressed: () => launchUrl(
                      Uri.parse(church.liveStreamUrl!),
                      mode: LaunchMode.externalApplication,
                    ),
                  ),
                if (isAdmin.value == true)
                  IconButton(
                    icon: const Icon(Icons.admin_panel_settings_rounded,
                        color: Colors.white),
                    tooltip: 'Admin',
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) =>
                              AdminDashboardScreen(church: church)),
                    ),
                  ),
              ],
              bottom: const TabBar(
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                indicatorColor: Colors.white,
                tabs: [
                  Tab(text: 'News'),
                  Tab(text: 'Events'),
                  Tab(text: 'Sermons'),
                  Tab(text: 'Prayer'),
                ],
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _AnnouncementsTab(churchId: church.id),
              _EventsTab(churchId: church.id),
              _SermonsTab(churchId: church.id),
              _PrayerTab(church: church),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => DonateScreen(church: church)),
          ),
          icon: const Icon(Icons.volunteer_activism_rounded),
          label: const Text('Give'),
          backgroundColor: AppThemeColors.accentGold,
          foregroundColor: AppThemeColors.ink,
        ),
      ),
    );
  }
}

// ── Announcements ──────────────────────────────────────────────────────────

class _AnnouncementsTab extends ConsumerWidget {
  const _AnnouncementsTab({required this.churchId});
  final String churchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(announcementsProvider(churchId));
    return switch (data) {
      AsyncLoading() => const Center(child: CircularProgressIndicator()),
      AsyncError(:final error) => Center(child: Text('$error')),
      AsyncData(:final value) => value.isEmpty
          ? const Center(child: Text('No announcements yet'))
          : ListView.builder(
              padding: Tw.page,
              itemCount: value.length,
              itemBuilder: (_, i) {
                final a = value[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: Tw.sm),
                  child: Padding(
                    padding: const EdgeInsets.all(Tw.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(a.title,
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: Tw.xs),
                        Text(a.body,
                            style: Theme.of(context).textTheme.bodyLarge),
                        const SizedBox(height: Tw.sm),
                        Text(
                          DateFormat('d MMM y').format(a.createdAt),
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(
                                  color: AppThemeColors.ink
                                      .withValues(alpha: 0.5)),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      _ => const SizedBox.shrink(),
    };
  }
}

// ── Events ─────────────────────────────────────────────────────────────────

class _EventsTab extends ConsumerWidget {
  const _EventsTab({required this.churchId});
  final String churchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(eventsProvider(churchId));
    return switch (data) {
      AsyncLoading() => const Center(child: CircularProgressIndicator()),
      AsyncError(:final error) => Center(child: Text('$error')),
      AsyncData(:final value) => value.isEmpty
          ? const Center(child: Text('No upcoming events'))
          : ListView.builder(
              padding: Tw.page,
              itemCount: value.length,
              itemBuilder: (_, i) {
                final e = value[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: Tw.sm),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: Tw.lg, vertical: Tw.sm),
                    leading: CircleAvatar(
                      backgroundColor:
                          AppThemeColors.primary.withValues(alpha: 0.1),
                      child: Text(
                        DateFormat('d').format(e.startsAt),
                        style: const TextStyle(
                            color: AppThemeColors.primary,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    title: Text(e.title),
                    subtitle: Text(
                        '${DateFormat('EEE, d MMM · h:mm a').format(e.startsAt)}'
                        '${e.location != null ? '\n${e.location}' : ''}'),
                  ),
                );
              },
            ),
      _ => const SizedBox.shrink(),
    };
  }
}

// ── Sermons ────────────────────────────────────────────────────────────────

class _SermonsTab extends ConsumerWidget {
  const _SermonsTab({required this.churchId});
  final String churchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(sermonsProvider(churchId));
    return switch (data) {
      AsyncLoading() => const Center(child: CircularProgressIndicator()),
      AsyncError(:final error) => Center(child: Text('$error')),
      AsyncData(:final value) => value.isEmpty
          ? const Center(child: Text('No sermons yet'))
          : ListView.builder(
              padding: Tw.page,
              itemCount: value.length,
              itemBuilder: (_, i) {
                final s = value[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: Tw.sm),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: Tw.lg, vertical: Tw.sm),
                    leading: const CircleAvatar(
                      backgroundColor: AppThemeColors.primary,
                      child: Icon(Icons.mic_rounded, color: Colors.white),
                    ),
                    title: Text(s.title),
                    subtitle: Text('${s.preacher} · '
                        '${DateFormat('d MMM y').format(s.createdAt)}'),
                    trailing: s.videoUrl != null
                        ? IconButton(
                            icon: const Icon(Icons.play_circle_outline_rounded,
                                color: AppThemeColors.primary),
                            onPressed: () => launchUrl(
                              Uri.parse(s.videoUrl!),
                              mode: LaunchMode.externalApplication,
                            ),
                          )
                        : null,
                  ),
                );
              },
            ),
      _ => const SizedBox.shrink(),
    };
  }
}

// ── Prayer ─────────────────────────────────────────────────────────────────

class _PrayerTab extends ConsumerWidget {
  const _PrayerTab({required this.church});
  final Church church;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(prayerRequestsProvider(church.id));
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(Tw.lg, Tw.lg, Tw.lg, Tw.sm),
          child: FilledButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                  builder: (_) => PrayerRequestScreen(church: church)),
            ),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Submit Prayer Request'),
          ),
        ),
        Expanded(
          child: switch (data) {
            AsyncLoading() =>
              const Center(child: CircularProgressIndicator()),
            AsyncError(:final error) => Center(child: Text('$error')),
            AsyncData(:final value) => value.isEmpty
                ? const Center(child: Text('No prayer requests yet'))
                : ListView.builder(
                    padding: Tw.pxLg,
                    itemCount: value.length,
                    itemBuilder: (_, i) {
                      final p = value[i];
                      return Card(
                        margin: const EdgeInsets.only(bottom: Tw.sm),
                        child: Padding(
                          padding: const EdgeInsets.all(Tw.lg),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.isAnonymous
                                    ? 'Anonymous'
                                    : (p.displayName ?? 'Member'),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                        color: AppThemeColors.primary),
                              ),
                              const SizedBox(height: Tw.xs),
                              Text(p.body,
                                  style:
                                      Theme.of(context).textTheme.bodyLarge),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
            _ => const SizedBox.shrink(),
          },
        ),
      ],
    );
  }
}
