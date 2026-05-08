import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/providers/active_church_provider.dart';
import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../../../church/presentation/providers/church_providers.dart';
import '../../../hymns/presentation/screens/hymns_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final activeChurch = ref.watch(activeChurchProvider);
    final myChurches = ref.watch(myChurchesProvider);

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF8F5EF), Color(0xFFEDE5D6), Color(0xFFE9F4EC)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: Tw.page,
            children: [
              Text(
                l10n.appName,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: AppThemeColors.ink,
                  height: 1,
                ),
              ),
              const SizedBox(height: Tw.xs),
              Text(
                l10n.tagline,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppThemeColors.ink.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: Tw.lg),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(Tw.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.activeChurch,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: Tw.sm),
                      switch (activeChurch) {
                        AsyncData(:final value) => Text(
                          value ?? 'None selected',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        AsyncError() => Text(
                          'Failed to load active church',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        _ => const LinearProgressIndicator(minHeight: 2),
                      },
                      const SizedBox(height: Tw.md),
                      switch (myChurches) {
                        AsyncData(:final value) => DropdownButtonFormField<String>(
                          initialValue: value.any((c) => c.id == activeChurch.value)
                              ? activeChurch.value
                              : null,
                          items: value
                              .map(
                                (church) => DropdownMenuItem(
                                  value: church.id,
                                  child: Text(church.name),
                                ),
                              )
                              .toList(growable: false),
                          onChanged: (churchId) {
                            if (churchId == null) {
                              return;
                            }
                            ref
                                .read(setActiveChurchUseCaseProvider)
                                .call(churchId);
                          },
                          decoration: InputDecoration(
                            labelText: l10n.changeChurch,
                          ),
                        ),
                        AsyncError() => OutlinedButton.icon(
                          onPressed: () => ref.invalidate(myChurchesProvider),
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text('Retry church load'),
                        ),
                        _ => const LinearProgressIndicator(minHeight: 2),
                      },
                    ],
                  ),
                ),
              ),
              const SizedBox(height: Tw.lg),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(Tw.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.dailyWord,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: Tw.sm),
                      Text(
                        '"${l10n.dailyWordText}"',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: Tw.md),
                      Text(
                        l10n.verseRef,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppThemeColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: Tw.lg),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(Tw.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hymns',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: Tw.sm),
                      Text(
                        'Browse The Gospel Hymn Book and search by title or tune.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: Tw.md),
                      FilledButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const HymnsScreen(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.library_music_rounded),
                        label: const Text('Open Hymn Book'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
