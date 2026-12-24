// LOCAL harness for btn-toc (not committed to the PR branch).
// OTZARIA_BENCH_DB=/path/seforim.db flutter test test/zz_local/btn_toc_bench_test.dart
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/constants/database_constants.dart';
import 'package:otzaria/data/data_providers/book_text_reader.dart';
import 'package:otzaria/find_ref/repository/find_ref_db_isolate.dart';
import 'package:otzaria/migration/models/model_adapters.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/utils/text/copy_utils.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../test_helpers/memory_cache_provider.dart';

/// The app's DB path for book.tableOfContents of an official book:
/// FindRefDbIsolate.getBookTocEntries + the tree (readBookTocTree).
Future<List<TocEntry>> dbToc(int bookId) async {
  final entries = await (await FindRefDbIsolate.instance()).getBookTocEntries(
    bookId,
  );
  final idToEntry = <int, TocEntry>{};
  final roots = <TocEntry>[];
  for (final m in entries) {
    final parent = m.parentId == null ? null : idToEntry[m.parentId];
    final e = migrationTocToOtzariaToc(m, parent);
    idToEntry[m.id] = e;
    if (parent != null) {
      parent.children.add(e);
    } else {
      roots.add(e);
    }
  }
  return roots;
}

class DbTocBook extends TextBook {
  DbTocBook(this.bookId, String title) : super(title: title);
  final int bookId;
  int reads = 0;
  @override
  Future<List<TocEntry>> get tableOfContents {
    reads++;
    return dbToc(bookId);
  }
}

double median(List<double> xs) {
  final s = [...xs]..sort();
  return s[s.length ~/ 2];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final dbPath = Platform.environment['OTZARIA_BENCH_DB'];
  final label = Platform.environment['BENCH_LABEL'] ?? 'normal';

  test('btn-toc copy with header on the real library', () async {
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

    // Books by heading count.
    final counts = db.select(
      'select b.id id, b.title title, count(t.id) c, b.totalLines n '
      'from book b join tocEntry t on t.bookId=b.id group by b.id',
    );
    final byCount = <Map<String, Object?>>[for (final r in counts) {...r}]
      ..sort((a, b) => (a['c'] as int).compareTo(b['c'] as int));
    Map<String, Object?> nearest(int target) => byCount.reduce(
      (a, b) =>
          ((a['c'] as int) - target).abs() <= ((b['c'] as int) - target).abs()
          ? a
          : b,
    );
    final timed = <Map<String, Object?>>[
      byCount.firstWhere((r) => r['title'] == 'משנה ברורה', orElse: () => nearest(60)),
      nearest(60),
      nearest(700),
      nearest(9000),
      byCount.last,
    ];

    // Part 0: the removed work itself: reading the whole heading tree.
    for (final target in [60, 700, 9000, 20000, 1 << 30]) {
      final r = nearest(target);
      final ms = <double>[];
      for (var k = 0; k < 6; k++) {
        final sw = Stopwatch()..start();
        await dbToc(r['id'] as int);
        sw.stop();
        if (k > 0) ms.add(sw.elapsedMicroseconds / 1000);
      }
      stdout.writeln(
        '[$label] TOC read ${r['title']} | ${r['c']} headings | ${median(ms).toStringAsFixed(2)} ms',
      );
    }

    // Part 1: timing of the copy-with-header action (extractCurrentPath).
    stdout.writeln('\n[$label] action | headings | before ms (median 5) | after ms (median 5)');
    for (final r in timed) {
      final id = r['id'] as int;
      final title = r['title'] as String;
      final text = await readBookContentText(db, (id: id, title: title));
      final content = text!.split('\n');
      final stateToc = await dbToc(id); // what the reader holds
      // Prefer a line whose copy reaches the TOC with the whole book loaded.
      var i = content.length - 1;
      var window = false;
      for (var c = content.length - 1; c >= 0; c -= max(1, content.length ~/ 400)) {
        final probe = DbTocBook(id, title);
        await CopyUtils.extractCurrentPath(probe, c, bookContent: content);
        if (probe.reads > 0) {
          i = c;
          break;
        }
        if (c < max(1, content.length ~/ 400)) window = true;
      }
      // Otherwise: right after opening, only a window of lines is loaded.
      final shown = window
          ? [for (var j = 0; j < content.length; j++) (j - i).abs() < 50 ? content[j] : '']
          : content;
      final before = <double>[];
      final after = <double>[];
      String? a, b;
      for (var k = 0; k < 6; k++) {
        final book = DbTocBook(id, title);
        final sw = Stopwatch()..start();
        a = await CopyUtils.extractCurrentPath(
          book,
          i,
          bookContent: shown,
          isLineLoaded: (j) => !window || (j - i).abs() < 50,
        );
        sw.stop();
        if (k > 0) before.add(sw.elapsedMicroseconds / 1000);
        final sw2 = Stopwatch()..start();
        b = await CopyUtils.extractCurrentPath(
          DbTocBook(id, title),
          i,
          bookContent: shown,
          isLineLoaded: (j) => !window || (j - i).abs() < 50,
          tableOfContents: stateToc,
        );
        sw2.stop();
        if (k > 0) after.add(sw2.elapsedMicroseconds / 1000);
      }
      stdout.writeln(
        '[$label] $title | ${r['c']} | ${median(before).toStringAsFixed(2)} | '
        '${median(after).toStringAsFixed(2)} | same=${a == b} line=$i window=$window path="$a"',
      );
    }

    // Part 2: equality on many real places + how often the TOC is reached.
    final rnd = Random(1692);
    final sample = <Map<String, Object?>>[...timed];
    while (sample.length < 60) {
      final r = byCount[rnd.nextInt(byCount.length)];
      if (!sample.contains(r)) sample.add(r);
    }
    var places = 0, diffs = 0, tocFull = 0, tocPartial = 0, fullN = 0;
    for (final r in sample) {
      final id = r['id'] as int;
      final title = r['title'] as String;
      final text = await readBookContentText(db, (id: id, title: title));
      if (text == null) continue;
      final content = text.split('\n');
      final stateToc = await dbToc(id);
      for (var s = 0; s < 4; s++) {
        final i = rnd.nextInt(content.length);
        bool loaded(int j) => (j - i).abs() < 50; // preview window
        final shown = [
          for (var j = 0; j < content.length; j++) loaded(j) ? content[j] : '',
        ];
        final oldBook = DbTocBook(id, title);
        final oldPath = await CopyUtils.extractCurrentPath(
          oldBook,
          i,
          bookContent: shown,
          isLineLoaded: loaded,
        );
        final newBook = DbTocBook(id, title);
        final newPath = await CopyUtils.extractCurrentPath(
          newBook,
          i,
          bookContent: shown,
          isLineLoaded: loaded,
          tableOfContents: stateToc,
        );
        places++;
        if (oldBook.reads > 0) tocPartial++;
        if (newBook.reads != 0) throw StateError('new path read the DB');
        if (oldPath != newPath) {
          diffs++;
          stdout.writeln('DIFF $title $i: "$oldPath" vs "$newPath"');
        }
        // fully loaded book: does Ctrl+C still reach the TOC?
        final fullBook = DbTocBook(id, title);
        final fullOld = await CopyUtils.extractCurrentPath(
          fullBook,
          i,
          bookContent: content,
        );
        final fullNew = await CopyUtils.extractCurrentPath(
          DbTocBook(id, title),
          i,
          bookContent: content,
          tableOfContents: stateToc,
        );
        places++;
        if (fullOld != fullNew) {
          diffs++;
          stdout.writeln('DIFF(full) $title $i: "$fullOld" vs "$fullNew"');
        }
        fullN++;
        if (fullBook.reads > 0) tocFull++;
      }
    }
    stdout.writeln(
      '\n[$label] places=$places books=${sample.length} diffs=$diffs '
      'tocReached(partial window)=$tocPartial tocReached(full book)=$tocFull/$fullN',
    );
    db.dispose();
  }, timeout: const Timeout(Duration(minutes: 30)));
}
