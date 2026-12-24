// LOCAL harness for btn-nav (never committed to the PR branch).
// OTZARIA_BENCH_DB=/path/seforim.db flutter test test/zz_local/nav_search_content_bench_test.dart
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/constants/database_constants.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/utils/link_processing.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../test_helpers/memory_cache_provider.dart';

double median(List<double> xs) {
  final s = [...xs]..sort();
  return s[s.length ~/ 2];
}

/// What the reader holds after warming: the 640-line ranges, in order.
Future<List<String>> readerContent(
  TextBookRepository repo,
  TextBook book,
) async {
  final out = <String>[];
  var start = 0;
  int? total;
  while (total == null || start < total) {
    final r = await repo.getBookContentRange(
      book,
      startLine: start,
      endLine: start + 639,
    );
    if (r == null) break;
    total = r.totalLines;
    out.addAll(r.lines);
    start = r.endLine + 1;
  }
  return out;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final dbPath = Platform.environment['OTZARIA_BENCH_DB'];
  final label = Platform.environment['BENCH_LABEL'] ?? 'normal';
  final sample = int.parse(Platform.environment['BENCH_SAMPLE'] ?? '240');

  test('btn-nav in-book search content on the real library', () async {
    if (Platform.environment["BENCH_VERBOSE"] == null) debugPrint = (String? m, {int? wrapWidth}) {};
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(
      SettingsRepository.keyDbEffectivePath,
      dbPath!,
    );
    expect(DatabaseConstants.getDatabasePath(), dbPath);
    final db = sqlite3.sqlite3.open(dbPath, mode: sqlite3.OpenMode.readOnly);
    final repo = TextBookRepository(fileSystem: FileSystemData.instance);
    final books = db
        .select(
          'select b.id id, b.title title, b.categoryId cat, b.totalLines n '
          'from book b where b.totalLines > 0 order by b.totalLines',
        )
        .map((r) => {...r})
        .toList();
    stdout.writeln('books: ${books.length}');
    TextBook tb(Map r) => TextBook(
      title: r['title'] as String,
      categoryId: r['cat'] as int,
    );

    // Part 1: the removed work: the whole book read + split, per size.
    if (Platform.environment['BENCH_SKIP_TIME'] == null) {
      stdout.writeln('[$label] book | lines | chars | read+split ms (median 5)');
      for (final q in [0.5, 0.9, 0.99, 1.0]) {
        final r = books[min(books.length - 1, (books.length * q).floor())];
        final ms = <double>[];
        var chars = 0;
        for (var k = 0; k < 6; k++) {
          final sw = Stopwatch()..start();
          final text = await repo.getBookContent(tb(r));
          final lines = await splitContentLines(text);
          sw.stop();
          chars = text.length;
          expect(lines, isNotEmpty);
          if (k > 0) ms.add(sw.elapsedMicroseconds / 1000);
        }
        stdout.writeln(
          '[$label] ${r['title']} | ${r['n']} | $chars | ${median(ms).toStringAsFixed(1)}',
        );
      }
    }

    // Part 2: equality: the reader's warmed lines == split(getBookContent).
    if (Platform.environment['BENCH_SKIP_EQ'] == null) {
      final rnd = Random(24);
      final picked = Platform.environment['BENCH_ALL'] != null
          ? books
          : <Map>{
              ...books.reversed.take(20),
              for (var i = 0; i < sample; i++) books[rnd.nextInt(books.length)],
            }.toList();
      var shortcut = 0, totalMismatch = 0, done = 0;
      var equal = 0, differ = 0, withNewline = 0;
      final h = sha256.convert(utf8.encode('')).toString();
      for (final r in picked) {
        final book = tb(r);
        final full = await splitContentLines(await repo.getBookContent(book));
        final warmed = await readerContent(repo, book);
        final nl = warmed.any((l) => l.contains('\n'));
        if (nl) withNewline++;
        // The bloc uses its lines only when their count equals the DB total.
        if (warmed.length == (r['n'] as int)) {
          shortcut++;
        } else {
          totalMismatch++;
          stdout.writeln('TOTAL ${r['title']} (id ${r['id']}): warmed ${warmed.length} vs totalLines ${r['n']}');
        }
        if (++done % 500 == 0) stdout.writeln('progress $done');
        if (listEquals(full, warmed)) {
          equal++;
        } else {
          differ++;
          var at = 0;
          while (at < min(full.length, warmed.length) && full[at] == warmed[at]) {
            at++;
          }
          stdout.writeln(
            'DIFF ${r['title']} (id ${r['id']}): full ${full.length} vs warmed ${warmed.length}, first diff at $at',
          );
        }
      }
      stdout.writeln('[$label] equality: ${picked.length} books, equal $equal, differ $differ, warmed lines with \\n: $withNewline, count==total $shortcut, count!=total $totalMismatch ($h)');
    }
  }, timeout: const Timeout(Duration(minutes: 40)));
}
