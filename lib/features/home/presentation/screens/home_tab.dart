import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/active_church_provider.dart';
import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../../../church/presentation/providers/church_providers.dart';
import '../../../church/presentation/screens/church_detail_screen.dart';
import '../../../church/presentation/screens/discover_churches_screen.dart';

class HomeTab extends ConsumerWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myChurches = ref.watch(myChurchesProvider);
    final activeChurch = ref.watch(activeChurchProvider);

    return Scaffold(
      backgroundColor: AppThemeColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(Tw.lg, Tw.lg, Tw.lg, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Exodus',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: AppThemeColors.primary,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Uganda Church Connect',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppThemeColors.ink.withValues(alpha: 0.55),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: Tw.lg),
                  ],
                ),
              ),
            ),

            // Daily Word card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Tw.lg),
                child: _DailyWordCard(),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: Tw.md)),

            // Churches section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Tw.lg),
                child: switch (myChurches) {
                  AsyncData(:final value) when value.isNotEmpty =>
                    _MyChurchesCard(
                      churches: value,
                      activeId: activeChurch.value,
                      ref: ref,
                    ),
                  _ => _DiscoverCard(),
                },
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: Tw.lg)),
          ],
        ),
      ),
    );
  }
}

class _DailyWordCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Tw.lg),
      decoration: BoxDecoration(
        color: AppThemeColors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome_rounded, color: Colors.white70, size: 14),
              SizedBox(width: 6),
              Text(
                'VERSE OF THE DAY',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: Tw.sm),
          const Text(
            '"Your word is a lamp for my feet and a light on my path."',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontStyle: FontStyle.italic,
              height: 1.5,
            ),
          ),
          const SizedBox(height: Tw.sm),
          Text(
            'Psalm 119:105',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _MyChurchesCard extends StatelessWidget {
  const _MyChurchesCard({
    required this.churches,
    required this.activeId,
    required this.ref,
  });
  final List churches;
  final String? activeId;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppThemeColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppThemeColors.borderSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(Tw.lg, Tw.lg, Tw.lg, Tw.sm),
            child: Text(
              'My Churches',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppThemeColors.primary,
                letterSpacing: 0.5,
              ),
            ),
          ),
          ...churches.map((church) {
            final isActive = church.id == activeId;
            return ListTile(
              dense: true,
              leading: CircleAvatar(
                radius: 18,
                backgroundColor:
                    AppThemeColors.primary.withValues(alpha: 0.1),
                backgroundImage: church.logoUrl != null
                    ? NetworkImage(church.logoUrl!)
                    : null,
                child: church.logoUrl == null
                    ? const Icon(Icons.church_rounded,
                        size: 16, color: AppThemeColors.primary)
                    : null,
              ),
              title: Text(
                church.name,
                style: TextStyle(
                  fontWeight:
                      isActive ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              subtitle: church.denomination != null
                  ? Text(church.denomination!,
                      style: const TextStyle(fontSize: 12))
                  : null,
              trailing: isActive
                  ? const Icon(Icons.check_circle_rounded,
                      color: AppThemeColors.primary, size: 18)
                  : const Icon(Icons.chevron_right_rounded,
                      size: 18, color: Colors.grey),
              onTap: () {
                ref.read(setActiveChurchUseCaseProvider).call(church.id);
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => ChurchDetailScreen(church: church),
                ));
              },
            );
          }),
          const SizedBox(height: Tw.sm),
        ],
      ),
    );
  }
}

class _DiscoverCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Tw.lg),
      decoration: BoxDecoration(
        color: AppThemeColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppThemeColors.borderSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Find Your Church',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: Tw.xs),
          Text(
            'Join a church to see announcements, events, sermons and more.',
            style: TextStyle(
                fontSize: 14,
                color: AppThemeColors.ink.withValues(alpha: 0.6)),
          ),
          const SizedBox(height: Tw.md),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                  builder: (_) => const DiscoverChurchesScreen()),
            ),
            icon: const Icon(Icons.search_rounded, size: 18),
            label: const Text('Discover Churches'),
          ),
        ],
      ),
    );
  }
}
