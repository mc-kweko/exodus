import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../providers/church_providers.dart';
import 'church_detail_screen.dart';
import 'discover_churches_screen.dart';

class MyChurchesScreen extends ConsumerWidget {
  const MyChurchesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myChurches = ref.watch(myChurchesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Churches')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const DiscoverChurchesScreen()),
        ),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Find a Church'),
      ),
      body: switch (myChurches) {
        AsyncLoading() => const Center(child: CircularProgressIndicator()),
        AsyncError(:final error) => Center(child: Text('$error')),
        AsyncData(:final value) => value.isEmpty
            ? Center(
                child: Padding(
                  padding: Tw.page,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.church_outlined,
                          size: 64, color: AppThemeColors.primary),
                      const SizedBox(height: Tw.lg),
                      Text('You haven\'t joined any churches yet.',
                          style: Theme.of(context).textTheme.titleLarge,
                          textAlign: TextAlign.center),
                      const SizedBox(height: Tw.md),
                      FilledButton.icon(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => const DiscoverChurchesScreen()),
                        ),
                        icon: const Icon(Icons.search_rounded),
                        label: const Text('Discover Churches'),
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                padding: Tw.page,
                itemCount: value.length,
                itemBuilder: (_, i) {
                  final church = value[i];
                  return Card(
                    margin: const EdgeInsets.only(bottom: Tw.sm),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: Tw.lg, vertical: Tw.sm),
                      leading: CircleAvatar(
                        backgroundColor:
                            AppThemeColors.primary.withValues(alpha: 0.1),
                        backgroundImage: church.logoUrl != null
                            ? NetworkImage(church.logoUrl!)
                            : null,
                        child: church.logoUrl == null
                            ? const Icon(Icons.church_rounded,
                                color: AppThemeColors.primary)
                            : null,
                      ),
                      title: Text(church.name),
                      subtitle: church.denomination != null
                          ? Text(church.denomination!)
                          : null,
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) =>
                                ChurchDetailScreen(church: church)),
                      ),
                    ),
                  );
                },
              ),
        _ => const SizedBox.shrink(),
      },
    );
  }
}
