import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../../domain/entities/church.dart';
import '../providers/church_providers.dart';
import 'church_detail_screen.dart';

class DiscoverChurchesScreen extends ConsumerStatefulWidget {
  const DiscoverChurchesScreen({super.key});

  @override
  ConsumerState<DiscoverChurchesScreen> createState() =>
      _DiscoverChurchesScreenState();
}

class _DiscoverChurchesScreenState
    extends ConsumerState<DiscoverChurchesScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final churches = ref.watch(discoverChurchesProvider(_query));

    return Scaffold(
      appBar: AppBar(title: const Text('Discover Churches')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Tw.lg, Tw.md, Tw.lg, Tw.sm),
            child: TextField(
              controller: _searchCtrl,
              decoration: const InputDecoration(
                hintText: 'Search by name…',
                prefixIcon: Icon(Icons.search_rounded),
              ),
              onChanged: (v) => setState(() => _query = v.trim()),
            ),
          ),
          Expanded(
            child: switch (churches) {
              AsyncLoading() =>
                const Center(child: CircularProgressIndicator()),
              AsyncError(:final error) => Center(child: Text('$error')),
              AsyncData(:final value) => value.isEmpty
                  ? const Center(child: Text('No churches found'))
                  : ListView.builder(
                      padding: Tw.pxLg,
                      itemCount: value.length,
                      itemBuilder: (_, i) =>
                          _ChurchTile(church: value[i]),
                    ),
              _ => const SizedBox.shrink(),
            },
          ),
        ],
      ),
    );
  }
}

class _ChurchTile extends ConsumerWidget {
  const _ChurchTile({required this.church});
  final Church church;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myChurches = ref.watch(myChurchesProvider);
    final isMember = myChurches.value?.any((c) => c.id == church.id) ?? false;

    return Card(
      margin: const EdgeInsets.only(bottom: Tw.sm),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: Tw.lg, vertical: Tw.sm),
        leading: CircleAvatar(
          backgroundColor: AppThemeColors.primary.withValues(alpha: 0.1),
          backgroundImage:
              church.logoUrl != null ? NetworkImage(church.logoUrl!) : null,
          child: church.logoUrl == null
              ? const Icon(Icons.church_rounded,
                  color: AppThemeColors.primary)
              : null,
        ),
        title: Text(church.name),
        subtitle: church.denomination != null
            ? Text(church.denomination!)
            : null,
        trailing: isMember
            ? const SizedBox(
                width: 72,
                child: Chip(label: Text('Joined')),
              )
            : SizedBox(
                width: 72,
                height: 36,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    textStyle: const TextStyle(fontSize: 13),
                  ),
                  onPressed: () async {
                    await ref
                        .read(churchRepositoryProvider)
                        .joinChurch(church.id);
                    ref.invalidate(myChurchesProvider);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Joined ${church.name}'),
                          backgroundColor: AppThemeColors.primary,
                        ),
                      );
                    }
                  },
                  child: const Text('Join'),
                ),
              ),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
              builder: (_) => ChurchDetailScreen(church: church)),
        ),
      ),
    );
  }
}
