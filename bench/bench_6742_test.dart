// LOCAL BENCHMARK ONLY (issue #6742) — never committed.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bench_stats.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/indexing/repository/indexing_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria_search_engine/otzaria_search_engine.dart';
import 'package:pdfrx/pdfrx.dart';

import 'support/search_engine_test_init.dart';
import 'test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('bench 6742', () async {
    final label = Platform.environment['BENCH_LABEL'] ?? '?';
    final pdfDir = Directory(
      Platform.environment['BENCH_PDFS'] ?? '/home/user/benchpdfs',
    );
    await Settings.init(cacheProvider: MemoryCacheProvider());
    final root = await Directory.systemTemp.createTemp('bench6742-');
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (_) async => root.path);
    Pdfrx.pdfiumModulePath = File(
      'build/native_assets/linux/libpdfium.so',
    ).absolute.path;
    await pdfrxFlutterInitialize();
    expect(await tryInitSearchEngine(), isTrue, reason: searchEngineSkipReason);
    final index = await Directory('${root.path}/index').create();
    final engine = await SearchEngine.newInstance(path: index.path);
    final provider = TantivyDataProvider.forTesting(Future.value(engine));
    await provider.engine;
    final repository = IndexingRepository(provider);
    final files = pdfDir.listSync().whereType<File>().toList()
      ..sort((a, b) => a.path.compareTo(b.path));
    final books = <Book>[
      for (final f in files)
        PdfBook(title: f.uri.pathSegments.last.replaceAll('.pdf', ''), path: f.path),
    ];
    final library = Library(categories: [])..books.addAll(books);
    BenchStats.reset();
    final watch = Stopwatch()..start();
    final result = await repository.indexAllBooks(
      library,
      onProgress: (_, _) {},
    );
    final totalMs = watch.elapsedMilliseconds;
    final docs = (await engine.countDocumentsByFilePath()).values.fold<int>(
      0,
      (a, b) => a + b,
    );
    String extra = '';
    try {
      final d = (result as dynamic).diagnostics;
      if (d != null) {
        extra = ' stages=${(d.stageTimes as Map).map((k, v) => MapEntry('$k'.split('.').last, (v as Duration).inMilliseconds))}';
      }
    } catch (_) {}
    // ignore: avoid_print
    print(
      'BENCH label=$label books=${books.length} indexed=${result.indexedBooks} '
      'failures=${result.failures.length} docs=$docs totalMs=$totalMs '
      'opens=${BenchStats.opens} openMs=${BenchStats.openUs ~/ 1000} '
      'closes=${BenchStats.closes} disposeMs=${BenchStats.disposeUs ~/ 1000} '
      'disposeMaxMs=${BenchStats.disposeMaxUs ~/ 1000} '
      'waits=${BenchStats.waits} waitMs=${BenchStats.waitUs ~/ 1000}$extra',
    );
    for (final f in result.failures.take(3)) {
      // ignore: avoid_print
      print('BENCH_FAIL $f');
    }
    engine.dispose();
    await root.delete(recursive: true);
  }, timeout: const Timeout(Duration(minutes: 40)));
}
