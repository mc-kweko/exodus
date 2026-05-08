import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

List<Map<String, dynamic>> _parseVerses(String raw) {
  final data = jsonDecode(raw) as Map<String, dynamic>;
  return (data['verses'] as List).cast<Map<String, dynamic>>();
}

class BibleLocalDb {
  BibleLocalDb._();
  static final BibleLocalDb instance = BibleLocalDb._();

  Database? _db;

  Future<Database> get db async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dbPath = join(await getDatabasesPath(), 'bible_kjv_v4.db');

    // If a prebuilt database asset is bundled (recommended for release builds),
    // copy it to the device so we avoid parsing the large JSON on first run.
    try {
      final data = await rootBundle.load('assets/bible_kjv_v4.db');
      final bytes = data.buffer.asUint8List();
      final f = File(dbPath);
      if (!await f.exists()) {
        await f.create(recursive: true);
        await f.writeAsBytes(bytes, flush: true);
      }
    } catch (e) {
      // Asset not present — fall back to seeding from JSON below.
    }

    final database = await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE verses (
            id    INTEGER PRIMARY KEY AUTOINCREMENT,
            book  TEXT NOT NULL,
            ch    INTEGER NOT NULL,
            v     INTEGER NOT NULL,
            text  TEXT NOT NULL
          )
        ''');
        await db.execute(
            'CREATE INDEX idx_book_ch ON verses (book, ch)');
      },
    );

    // Seed on first launch
    final count = Sqflite.firstIntValue(
        await database.rawQuery('SELECT COUNT(*) FROM verses'));
    if (count == 0) await _seed(database);

    return database;
  }

  Future<void> _seed(Database db) async {
    final raw = await rootBundle.loadString('assets/bible_kjv.json');
    // Parse on background isolate — keeps UI responsive during first launch
    final verses = await compute(_parseVerses, raw);

    const chunkSize = 500;
    for (var i = 0; i < verses.length; i += chunkSize) {
      final end = (i + chunkSize).clamp(0, verses.length);
      final batch = db.batch();
      for (final v in verses.sublist(i, end)) {
        batch.insert('verses', {
          'book': v['b'],
          'ch': v['c'],
          'v': v['v'],
          'text': v['t'],
        });
      }
      await batch.commit(noResult: true);
    }
  }

  Future<List<String>> getBooks() async {
    final d = await db;
    final rows = await d.rawQuery(
      'SELECT book, MIN(id) AS fid FROM verses GROUP BY book ORDER BY fid ASC',
    );
    return rows.map((r) => r['book'] as String).toList();
  }

  Future<List<int>> getChapters(String book) async {
    final d = await db;
    final rows = await d.rawQuery(
      'SELECT DISTINCT ch FROM verses WHERE book=? ORDER BY ch ASC',
      [book],
    );
    return rows.map((r) => r['ch'] as int).toList();
  }

  Future<List<Map<String, dynamic>>> getChapterVerses(
      String book, int chapter) async {
    final d = await db;
    return d.query(
      'verses',
      columns: ['v', 'text'],
      where: 'book=? AND ch=?',
      whereArgs: [book, chapter],
      orderBy: 'v ASC',
    );
  }

  Future<List<Map<String, dynamic>>> search(String query,
      {int limit = 50}) async {
    final d = await db;
    return d.query(
      'verses',
      columns: ['book', 'ch', 'v', 'text'],
      where: 'text LIKE ?',
      whereArgs: ['%$query%'],
      limit: limit,
    );
  }
}
