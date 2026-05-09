import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/hymn.dart';
import '../providers/hymn_providers.dart';

class HymnsScreen extends ConsumerStatefulWidget {
  const HymnsScreen({super.key});

  @override
  ConsumerState<HymnsScreen> createState() => _HymnsScreenState();
}

class _HymnsScreenState extends ConsumerState<HymnsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hymnsAsync = ref.watch(hymnsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('The Gospel Hymn Book'),
      ),
      body: hymnsAsync.when(
        data: (hymns) {
          final filteredHymns = _query.isEmpty
              ? hymns
              : hymns
                  .where(
                    (hymn) => hymn.title.toLowerCase().contains(_query) ||
                        hymn.tune.toLowerCase().contains(_query) ||
                        hymn.reference.toLowerCase().contains(_query),
                  )
                  .toList(growable: false);

          // Use a lazy builder so we don't create widget instances for all hymns
          const headerCount = 4;
          final itemCount = headerCount + (filteredHymns.isEmpty ? 1 : filteredHymns.length);
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: itemCount,
            // Increase cache extent to pre-render hymns before they become visible
            // This reduces jank when scrolling by rendering items in advance
            cacheExtent: 250,
            itemBuilder: (context, index) {
              if (index == 0) {
                return TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: 'Search hymns',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _query = value.trim().toLowerCase();
                    });
                  },
                );
              }
              if (index == 1) return const SizedBox(height: 16);
              if (index == 2) {
                return Text(
                  'January 1897 • Enlarged Edition • Over 680 hymns',
                  style: Theme.of(context).textTheme.bodyMedium,
                );
              }
              if (index == 3) return const SizedBox(height: 12);

              final hymnIndex = index - headerCount;
              if (filteredHymns.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.only(top: 32),
                  child: Text(
                    'No hymns matched your search.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                );
              }

              final hymn = filteredHymns[hymnIndex];
              // Wrap in RepaintBoundary to isolate repaints and improve scrolling performance
              return RepaintBoundary(
                child: _HymnCard(hymn),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Failed to load hymns: $error'),
          ),
        ),
      ),
    );
  }
}

class _HymnCard extends StatelessWidget {
  final Hymn hymn;

  const _HymnCard(this.hymn);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text('${hymn.number}. ${hymn.title}'),
        subtitle: Text(hymn.tune.isEmpty ? 'Hymn' : hymn.tune),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          if (hymn.author != null || hymn.composer != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  [hymn.author, hymn.composer]
                      .whereType<String>()
                      .where((value) => value.isNotEmpty)
                      .join(' • '),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
          ...hymn.verses.asMap().entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text('${entry.key + 1}. ${entry.value}'),
                ),
              ),
        ],
      ),
    );
  }
}