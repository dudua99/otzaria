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

  test('btn-comm2 page-shape pane reads on the real library', () async {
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
    final books = <(String, int)>[];
    for (final title in [
      'רש"י על בראשית',
      'רמב"ן על בראשית',
      'אבן עזרא על בראשית',
      'אור החיים על בראשית',
      'רש"י על ברכות',
      'תוספות על ברכות',
      'משנה ברורה',
      'ביאור הלכה',
      'מגן אברהם',
      'רמב"ם, הלכות שבת',
    ]) {
      final r = db.select(
        'select id, categoryId from book where title = ? limit 1',
        [title],
      );
      if (r.isEmpty) {
        stdout.writeln('missing: $title');
        continue;
      }
      books.add((title, r.first['categoryId'] as int));
    }
    final provider = LibraryProviderManager.instance.databaseProvider;
    await provider.initialize();
    stdout.writeln('book\tsummary_cold_ms\tsummary_warm_med_ms\ttargets\ttoc_cold_ms\ttoc_warm_med_ms');
    for (final (title, categoryId) in books) {
      final sw = Stopwatch()..start();
      final first = await provider.getBookLinkTargetsSummary(title, categoryId);
      final cold = sw.elapsedMicroseconds / 1000;
      final warm = <double>[];
      for (var i = 0; i < 5; i++) {
        sw.reset();
        await provider.getBookLinkTargetsSummary(title, categoryId);
        warm.add(sw.elapsedMicroseconds / 1000);
      }
      sw.reset();
      await LibraryProviderManager.instance.getBookToc(
        title,
        categoryId: categoryId,
        fileType: 'txt',
      );
      final tocCold = sw.elapsedMicroseconds / 1000;
      final tocWarm = <double>[];
      for (var i = 0; i < 5; i++) {
        sw.reset();
        await LibraryProviderManager.instance.getBookToc(
          title,
          categoryId: categoryId,
          fileType: 'txt',
        );
        tocWarm.add(sw.elapsedMicroseconds / 1000);
      }
      stdout.writeln(
        '$title\t${cold.toStringAsFixed(1)}\t${median(warm).toStringAsFixed(1)}\t${first?.targets.length}\t${tocCold.toStringAsFixed(1)}\t${median(tocWarm).toStringAsFixed(1)}',
      );
    }
    debugPrint = log;
  }, timeout: const Timeout(Duration(minutes: 10)));
}
