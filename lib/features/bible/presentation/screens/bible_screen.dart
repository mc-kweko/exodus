import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../providers/bible_providers.dart';

class BibleScreen extends ConsumerStatefulWidget {
  const BibleScreen({super.key});

  @override
  ConsumerState<BibleScreen> createState() => _BibleScreenState();
}

class _BibleScreenState extends ConsumerState<BibleScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  // Navigation state
  String? _book;
  int? _chapter;

  // Search
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _back() {
    setState(() {
      if (_chapter != null) {
        _chapter = null;
      } else {
        _book = null;
      }
    });
  }

  String get _title {
    if (_chapter != null) return '$_book  $_chapter';
    if (_book != null) return _book!;
    return 'Bible (KJV)';
  }

  @override
  Widget build(BuildContext context) {
    final showNav = _book == null;

    return Scaffold(
      appBar: AppBar(
        title: Text(_title),
        leading: !showNav
            ? IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: _back,
              )
            : null,
        bottom: showNav
            ? TabBar(
                controller: _tabs,
                tabs: const [Tab(text: 'Books'), Tab(text: 'Search')],
              )
            : null,
      ),
      body: _chapter != null
          ? _VerseReader(book: _book!, chapter: _chapter!)
          : _book != null
              ? _ChapterGrid(
                  book: _book!,
                  onChapter: (ch) => setState(() => _chapter = ch),
                )
              : TabBarView(
                  controller: _tabs,
                  children: [
                    _BookList(
                      onBook: (b) => setState(() {
                        _book = b;
                        _chapter = null;
                      }),
                    ),
                    _SearchTab(
                      ctrl: _searchCtrl,
                      query: _searchQuery,
                      onQuery: (q) => setState(() => _searchQuery = q),
                      onTap: (book, ch) => setState(() {
                        _book = book;
                        _chapter = ch;
                        _tabs.index = 0;
                      }),
                    ),
                  ],
                ),
    );
  }
}

// ── Book list ──────────────────────────────────────────────────────────────

class _BookList extends ConsumerWidget {
  const _BookList({required this.onBook});
  final ValueChanged<String> onBook;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final books = ref.watch(bibleBooksProvider);
    return switch (books) {
      AsyncLoading() => const _SeedingIndicator(),
      AsyncError(:final error) => _ErrorView(message: '$error'),
      AsyncData(:final value) when value.isEmpty =>
        const _SeedingIndicator(),
      AsyncData(:final value) => ListView.builder(
          itemCount: value.length,
          cacheExtent: 250,
          itemBuilder: (_, i) => RepaintBoundary(
            child: ListTile(
              title: Text(value[i]),
              trailing: const Icon(
                Icons.chevron_right_rounded,
                color: AppThemeColors.primary,
              ),
              onTap: () => onBook(value[i]),
            ),
          ),
        ),
      _ => const SizedBox.shrink(),
    };
  }
}

// ── Chapter grid ───────────────────────────────────────────────────────────

class _ChapterGrid extends ConsumerWidget {
  const _ChapterGrid({required this.book, required this.onChapter});
  final String book;
  final ValueChanged<int> onChapter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chapters = ref.watch(bibleChaptersProvider(book));
    return switch (chapters) {
      AsyncLoading() => const Center(child: CircularProgressIndicator()),
      AsyncError(:final error) => _ErrorView(message: '$error'),
      AsyncData(:final value) => GridView.builder(
          padding: Tw.page,
          cacheExtent: 250,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemCount: value.length,
          itemBuilder: (_, i) => RepaintBoundary(
            child: InkWell(
              onTap: () => onChapter(value[i]),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppThemeColors.borderSoft),
                  borderRadius: BorderRadius.circular(8),
                  color: AppThemeColors.surface,
                ),
                alignment: Alignment.center,
                child: Text(
                  '${value[i]}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppThemeColors.ink,
                  ),
                ),
              ),
            ),
          ),
        ),
      _ => const SizedBox.shrink(),
    };
  }
}

// ── Verse reader ───────────────────────────────────────────────────────────

class _VerseReader extends ConsumerWidget {
  const _VerseReader({required this.book, required this.chapter});
  final String book;
  final int chapter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final verses = ref.watch(
      bibleChapterVersesProvider((book: book, chapter: chapter)),
    );
    return switch (verses) {
      AsyncLoading() => const Center(child: CircularProgressIndicator()),
      AsyncError(:final error) => _ErrorView(message: '$error'),
      AsyncData(:final value) => ListView.builder(
          padding: Tw.page,
          itemCount: value.length,
          cacheExtent: 250,
          itemBuilder: (_, i) {
            final row = value[i];
            return RepaintBoundary(
              child: Padding(
                padding: const EdgeInsets.only(bottom: Tw.md),
                child: RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppThemeColors.ink,
                          height: 1.8,
                        ),
                    children: [
                      TextSpan(
                        text: '${row['v']}  ',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppThemeColors.primary,
                        ),
                      ),
                      TextSpan(text: row['text'] as String),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      _ => const SizedBox.shrink(),
    };
  }
}

// ── Search tab ─────────────────────────────────────────────────────────────

class _SearchTab extends ConsumerWidget {
  const _SearchTab({
    required this.ctrl,
    required this.query,
    required this.onQuery,
    required this.onTap,
  });
  final TextEditingController ctrl;
  final String query;
  final ValueChanged<String> onQuery;
  final void Function(String book, int chapter) onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(bibleSearchProvider(query));
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(Tw.lg, Tw.md, Tw.lg, Tw.sm),
          child: TextField(
            controller: ctrl,
            decoration: const InputDecoration(
              hintText: 'Search the Bible…',
              prefixIcon: Icon(Icons.search_rounded),
            ),
            onChanged: onQuery,
          ),
        ),
        Expanded(
          child: query.trim().length < 3
              ? const Center(
                  child: Text('Type at least 3 characters to search'),
                )
              : switch (results) {
                  AsyncLoading() =>
                    const Center(child: CircularProgressIndicator()),
                  AsyncError(:final error) => _ErrorView(message: '$error'),
                  AsyncData(:final value) => value.isEmpty
                      ? const Center(child: Text('No results found'))
                      : ListView.builder(
                          padding: Tw.pxLg,
                          itemCount: value.length,
                          itemBuilder: (_, i) {
                            final r = value[i];
                            return ListTile(
                              title: Text(
                                '${r['book']}  ${r['ch']}:${r['v']}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppThemeColors.primary,
                                  fontSize: 13,
                                ),
                              ),
                              subtitle: Text(
                                r['text'] as String,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              onTap: () => onTap(
                                r['book'] as String,
                                r['ch'] as int,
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

// ── Helpers ────────────────────────────────────────────────────────────────

class _SeedingIndicator extends StatelessWidget {
  const _SeedingIndicator();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text(
            'Loading Bible…\nThis only happens once.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: Tw.page,
        child: Text(
          'Error: $message',
          style: const TextStyle(color: Colors.red),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
