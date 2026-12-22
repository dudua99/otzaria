// QA 7783c local harness (not committed): cost of optimize after runs that add books.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/library_line_source.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';

import '../support/search_engine_test_init.dart';

final env = Platform.environment;
void log(String s) =>
    // ignore: avoid_print
    print('QA ${DateTime.now().toUtc().toIso8601String().substring(11, 19)} $s');

List<Map<String, dynamic>> segMetas(String p) =>
    ((jsonDecode(File('$p/meta.json').readAsStringSync()) as Map)['segments']
            as List)
        .cast<Map<String, dynamic>>();
String segSummary(String p) {
  final m = segMetas(p);
  final docs = m.map((s) => s['max_doc'] as int).toList()..sort();
  return 'segs=${m.length} docs=$docs';
}

String bigSeg(String p) => (segMetas(p).toList()
      ..sort((a, b) => (b['max_doc'] as int).compareTo(a['max_doc'] as int)))
    .first['segment_id'] as String;
int writeBytes() => int.parse(RegExp(r'write_bytes: (\d+)')
    .firstMatch(File('/proc/self/io').readAsStringSync())!
    .group(1)!);
int hwmKb() => int.parse(RegExp(r'VmHWM:\s+(\d+)')
    .firstMatch(File('/proc/self/status').readAsStringSync())!
    .group(1)!);
int rssKb() => int.parse(RegExp(r'VmRSS:\s+(\d+)')
    .firstMatch(File('/proc/self/status').readAsStringSync())!
    .group(1)!);
int duKb(String p) => int.parse(
    (Process.runSync('du', ['-sk', p]).stdout as String).split('\t').first);

late List<Map<String, dynamic>> books;
Future<void> addBooks(SearchEngine e, int from, int n) async {
  final batch = books.skip(from).take(n).toList();
  await e.addLibraryBooks(
    books: [
      for (final (j, b) in batch.indexed)
        LibraryBookInput(
          source: LibraryBookSource.attached,
          attachedSlug: 'unoff',
          bookId: b['id'] as int,
          dbTitle: b['title'] as String,
          title: '${b['title']} (לא רשמי)',
          topics: '/מאגר לא רשמי/קטגוריה ${(from + j) % 40}/${b['title']}',
          filePath: 'db:unoff:${b['id']}',
          textStorage: TextStorage.libraryDb,
        ),
    ],
    cancel: IndexingCancellationToken(),
  );
}

Future<int> probe(SearchEngine e) => e.count(
    regexTerms: ['קל.*', 'וחומר.*'], facets: ['/'], slop: 0, maxExpansions: 100);

Future<void> timedOptimize(SearchEngine e, String p, String tag) async {
  final big = bigSeg(p);
  final segsBefore = segSummary(p);
  final du0 = duKb(p);
  File('/proc/self/clear_refs').writeAsStringSync('5');
  final rss0 = rssKb();
  final w0 = writeBytes();
  final sw = Stopwatch()..start();
  final fut = e.optimize();
  String searchNote = '';
  if (env['SEARCH'] != null) {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final s2 = Stopwatch()..start();
    final c = await probe(e);
    searchNote =
        ' searchDuringOpt=${s2.elapsedMilliseconds}ms(started 300ms in, count=$c, optimize still running=${sw.elapsedMilliseconds < 300 + s2.elapsedMilliseconds ? "?" : "yes"})';
  }
  await fut;
  final ms = sw.elapsedMilliseconds;
  log('$tag OPTIMIZE ms=$ms written=${((writeBytes() - w0) / 1048576).toStringAsFixed(1)}MB '
      'peakRssDelta=${((hwmKb() - rss0) / 1024).toStringAsFixed(0)}MB rssBefore=${(rss0 / 1024).toStringAsFixed(0)}MB '
      'du ${du0 ~/ 1024}->${duKb(p) ~/ 1024}MB bigSegKept=${bigSeg(p) == big}$searchNote\n   before $segsBefore\n   after  ${segSummary(p)}');
}

Future<void> main() async {
  final ready = await tryInitSearchEngine();
  test('qa7783', () async {
    if (!ready) fail('engine');
    expect(await LibraryLineSource.ensureHostSqlite(), isTrue);
    await configureAttachedLineSource(
        slug: 'unoff', dbPath: '/opt/dl/attached-unoff.db', immutable: true);
    books = (jsonDecode(File('/opt/dl/att_books.json').readAsStringSync())
            as List)
        .cast<Map<String, dynamic>>();
    final p = env['IDX']!;
    final mode = env['MODE']!;
    final e = await SearchEngine.newInstance(path: p);
    await e.openIndexWriter();
    log('open ${segSummary(p)} probe=${await probe(e)}');
    if (mode == 'build') {
      // COMMITS commits of BATCH books each, starting at FROM.
      final from = int.parse(env['FROM'] ?? '0');
      final batch = int.parse(env['BATCH']!);
      final commits = int.parse(env['COMMITS']!);
      for (var i = 0; i < commits; i++) {
        await addBooks(e, from + i * batch, batch);
        await e.commit();
      }
      log('built ${segSummary(p)}');
      if (env['OPT'] != null) await timedOptimize(e, p, 'built');
    } else if (mode == 'opt') {
      await timedOptimize(e, p, 'opt');
      log('probe after=${await probe(e)}');
    } else if (mode == 'daily') {
      // one book per run: add, commit, optimize (exactly what the branch does)
      final from = int.parse(env['FROM'] ?? '0');
      final days = int.parse(env['DAYS']!);
      final per = int.parse(env['PER'] ?? '1');
      for (var d = 0; d < days; d++) {
        final sw = Stopwatch()..start();
        await addBooks(e, from + d * per, per);
        await e.commit();
        final add = sw.elapsedMilliseconds;
        if (env['NOOPT'] == null) {
          await timedOptimize(e, p, 'day$d add+commit=${add}ms');
        } else {
          log('day$d add+commit=${add}ms ${segSummary(p)}');
        }
      }
      log('probe end=${await probe(e)}');
    } else if (mode == 'optkill') {
      log('starting optimize; parent kills us');
      File('$p.started').writeAsStringSync('1');
      await e.optimize();
      log('optimize finished before kill');
    }
    e.dispose();
  }, timeout: const Timeout(Duration(minutes: 180)));
}
