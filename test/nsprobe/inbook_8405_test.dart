// 8405 probe (not for a PR): in-book search of a common word in Beit Yosef
// on the real v44 library and the new engine — time and memory per limit.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/book_identity.dart';
import 'package:otzaria/search/in_book_search_settings.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/search/search_repository.dart';

import '../support/search_engine_test_init.dart';
import 'real_library.dart';

Future<void> main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await tryInitSearchEngine();
  test('8405 measure', () async {
    final lib = await openRealLibrary();
    final queries = (Platform.environment['Q8405'] ?? 'רשב"א|הרא"ש|כתב|ו').split('|');
    final title = Platform.environment['B8405'] ?? 'בית יוסף';
    final book = lib.getAllBooks().firstWhere((b) => b.title == title);
    const repo = SearchRepository();
    const settings = InBookSearchSettings();
    final limits = (Platform.environment['L8405'] ?? '1001,0,1001,0').split(',').map(int.parse);
    for (final q in queries) {
      for (final limit in limits) {
        final rss0 = ProcessInfo.currentRss;
        final sw = Stopwatch()..start();
        final r = await searchBookWithEngine(
          repo,
          query: q,
          limit: limit,
          bookRange: BookLineRange(filePath: BookIdentity.indexedFilePath(book), start: 0),
          settings: settings,
        );
        final ms = sw.elapsedMilliseconds;
        final rss1 = ProcessInfo.currentRss;
        final lines = r.map((e) => e.segment.toInt()).toList();
        final chars = r.fold<int>(0, (s, e) => s + e.text.length + e.reference.length);
        stdout.writeln('ROW\t$title\t$q\tlimit=$limit\tn=${r.length}\t${ms}ms\trssDelta=${((rss1 - rss0) / 1e6).toStringAsFixed(1)}MB\tmaxRss=${(ProcessInfo.maxRss / 1e6).toStringAsFixed(0)}MB\ttextChars=$chars\tfirstLine=${lines.isEmpty ? '-' : lines.first}\tlastLine=${lines.isEmpty ? '-' : lines.last}');
      }
    }
  }, timeout: const Timeout(Duration(minutes: 30)));
}
