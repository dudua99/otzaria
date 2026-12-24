// LOCAL harness for btn-comm2 (never committed to the PR branch).
// OTZARIA_BENCH_DB=/path/seforim.db flutter test test/zz_local/btn_comm2_bench_test.dart
//
// The page-shape column of a commentator reads, on every load of the pane:
// getBookLinkTargetsSummary (anchors of its super-commentators) and getBookToc
// (only for the hover label of its scroll bar). The screen reads the same
// summary again for super-commentator discovery. This times both reads, as
// the app calls them, on the real library.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/constants/database_constants.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../test_helpers/memory_cache_provider.dart';

double median(List<double> xs) {
  final s = [...xs]..sort();
  return s[s.length ~/ 2];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final dbPath = Platform.environment['OTZARIA_BENCH_DB'];

  test('btn-comm3 commentators tab chapter link read', () async {
    final log = debugPrint;
    debugPrint = (String? m, {int? wrapWidth}) {};
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(
      SettingsRepository.keyDbEffectivePath,
      dbPath!,
    );
    expect(DatabaseConstants.getDatabasePath(), dbPath);
    final db = sqlite3.sqlite3.open(dbPath, mode: sqlite3.OpenMode.readOnly);
    final idx = db
        .select(
          "select name from sqlite_master where type='index' and tbl_name='link' order by name",
        )
        .map((r) => r['name'])
        .join(',');
    stdout.writeln('link indexes: $idx');
    final provider = LibraryProviderManager.instance.databaseProvider;
    await provider.initialize();
    // (title, bookId, categoryId, chapter start, chapter end) — window as the bloc: start-150 .. end+200, all targets.
    final cases = [
      ('בראשית', 1, 0, 1, 32),
      ('ברכות', 103, 13, 16, 35),
      ('משנה ברורה', 3860, 703, 18, 27),
      ('בית יוסף', 3900, 715, 2, 18),
    ];
    stdout.writeln('book\twindow\tlinks\tcold_ms\twarm_med_ms');
    for (final (title, id, cat0, s, e) in cases) {
      final cat = cat0 == 0 ? (db.select('select categoryId from book where id=?', [id]).first['categoryId'] as int) : cat0;
      final from = (s - 150).clamp(0, s), to = e + 200;
      final sw = Stopwatch()..start();
      final first = await provider.getLinksForBookRange(title, cat, 'txt', exactBookId: id, startLineIndex: from, endLineIndex: to);
      final cold = sw.elapsedMicroseconds / 1000;
      final warm = <double>[];
      for (var i = 0; i < 7; i++) {
        sw.reset();
        await provider.getLinksForBookRange(title, cat, 'txt', exactBookId: id, startLineIndex: from, endLineIndex: to);
        warm.add(sw.elapsedMicroseconds / 1000);
      }
      stdout.writeln('$title\t$from-$to\t${first.length}\t${cold.toStringAsFixed(1)}\t${median(warm).toStringAsFixed(1)}');
    }
    debugPrint = log;
  }, timeout: const Timeout(Duration(minutes: 10)));
}
