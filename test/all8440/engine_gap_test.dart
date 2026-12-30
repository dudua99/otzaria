// all8440 measurement harness (not for a PR): cost of the in-book result list
// at the limit given by --dart-define=INBOOK_LIMIT, on the real library v44
// and the real engine, through the real TextBookSearchView.
// A8440_LIBDIR=<dir with seforim.db> A8440_INDEX=<index root> A8440_OUT=<tsv>
import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/data/sqlite/sqlite3_api.dart' as sq;
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/migration/database/line_content_codec.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/search/search_repository.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/utils/section_search_utils.dart';
import 'package:otzaria/text_book/view/reading_viewport/line_scroll_controller.dart';
import 'package:otzaria/text_book/view/text_book_search_screen.dart';
import 'package:positioned_sliver_list/positioned_list.dart';

import '../support/search_engine_test_init.dart';
import '../support/zstd_test_lib.dart';
import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_settings_bloc.dart';
import '../test_helpers/stub_text_book_bloc.dart';

import 'package:otzaria/search/in_book_search_settings.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
import 'package:otzaria/data/book_identity.dart';
import 'package:otzaria/search/seforim/library_index_job.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
final _books = <(int, String)>[(3900, 'בית יוסף'), (382, 'שולחן ערוך, אורח חיים'), (103, 'ברכות')];
Future<void> main() async {
  final env = Platform.environment;
  final engineReady = await tryInitSearchEngine();
  TestWidgetsFlutterBinding.ensureInitialized();
  final contents = <int, List<String>>{};
  final catalog = <int, TextBook>{};
  setUpAll(() async {
    LineContentCodec.openLibrary = () => openZstdForTests()!;
    final libDir = env['A8440_LIBDIR']!;
    AppPaths.configureDataRootPathForProcess(
      (await Directory.systemTemp.createTemp('a8440')).path,
    );
    await Settings.init(cacheProvider: MemoryCacheProvider());
    for (final e in {
      SettingsRepository.keyLibraryPath: libDir,
      SettingsRepository.keyLibraryFolderName: '',
      SettingsRepository.keyIndexPath: env['A8440_INDEX']!,
      SettingsRepository.keyDatabasesPath:
          (await Directory.systemTemp.createTemp('a8440db')).path,
      SettingsRepository.keyDbEffectivePath: '',
    }.entries) {
      await Settings.setValue<String>(e.key, e.value);
    }
    final db = sq.sqlite3.open(
      '$libDir/seforim.db',
      mode: sq.OpenMode.readOnly,
    );
    final shelf = Category(
      title: 'מדף',
      description: '',
      shortDescription: '',
      order: 1,
      subCategories: [],
      books: [],
      parent: null,
    );
    final library = Library(categories: [shelf]);
    shelf.parent = library;
    for (final r in db.select(
      'SELECT id, title, id AS orderIndex FROM book ORDER BY id',
    )) {
      final b = TextBook(
        id: r['id'] as int,
        title: r['title'] as String,
        order: r['orderIndex'] as int,
        category: shelf,
      );
      shelf.books.add(b);
      catalog[b.id!] = b;
    }
    DataRepository.instance.library = Future.value(library);
    await DataRepository.instance.library;
    final codec = LineContentCodec.of(db);
    for (final (id, _) in _books) {
      contents[id] = [
        for (final r in db.select(
          'SELECT lc.content FROM line l JOIN line_content lc ON lc.id = l.id '
          'WHERE l.bookId = ? ORDER BY l.lineIndex',
          [id],
        ))
          codec.text(r.columnAt(0)) ?? '',
      ];
    }
    db.close();
    // warm the engine once so that opening it is not counted
    await (await SearchRepository.engineOperations()).toString();
  });

  test('engine-gap', () async {
    final ops = await SeforimBackend.instance.operations();
    final out = File(env['A8440_OUT']!);
    for (final (id, title) in _books) {
      final key = BookIdentity.indexedFilePath(catalog[id]!);
      final lines = contents[id]!.length;
      final anchor = lines ~/ 2;
      for (final q in (env['A8440_EQ'] ?? 'שבת,כתב,לא').split(',')) {
        for (final lim in [for (final l in (env['A8440_EL'] ?? '1000,3000,5000,10000,0').split(',')) l == '0' ? 1 << 30 : int.parse(l)]) {
          SearchEngineRequest req(int limit, {int offset = 0, int? end}) => SearchEngineRequest(
            query: q, facets: const ['/'], limit: limit, offset: offset,
            order: ResultsOrder.catalogue, searchMode: SearchMode.exact, distance: 0,
            lineRanges: [BookLineRange(filePath: key, start: 0, end: end)]);
          for (final run in ['cold', 'warm']) {
            final rss0 = ProcessInfo.currentRss;
            // the longest stretch in which this isolate (the UI isolate in the
            // app) ran no timer: a 1 ms periodic timer and the largest gap
            var gap = 0;
            final tick = Stopwatch()..start();
            var last = 0;
            final timer = Timer.periodic(const Duration(milliseconds: 1), (_) {
              final now = tick.elapsedMicroseconds;
              gap = max(gap, now - last);
              last = now;
            });
            final sw = Stopwatch()..start();
            final first = await ops.searchExact(req(lim + 1));
            final tFirst = sw.elapsedMicroseconds / 1000;
            timer.cancel();
            // the PR's window around the open line: count before, total, page
            sw.reset();
            var aroundN = -1;
            if (first.length > lim) {
              final before = await ops.searchAndCountExact(req(1, end: anchor));
              final total = (await ops.searchAndCountExact(req(1))).totalCount;
              final last = total > lim ? total - lim : 0;
              final page = await ops.searchExact(req(lim, offset: (before.totalCount - lim ~/ 2).clamp(0, last)));
              aroundN = page.length;
            }
            final tAround = sw.elapsedMicroseconds / 1000;
            sw.reset();
            final sorted = first.toList()..sort((a, b) => a.segment.compareTo(b.segment));
            final tSort = sw.elapsedMicroseconds / 1000;
            final chars = first.fold<int>(0, (a, r) => a + r.text.length + r.reference.length);
            final rss1 = ProcessInfo.currentRss;
            out.writeAsStringSync(mode: FileMode.append,
              '${lim == 1 << 30 ? 'ללא' : lim}\t$title\t$q\t$run\t${first.length}\t${tFirst.toStringAsFixed(1)}\t$aroundN\t${tAround.toStringAsFixed(1)}\t${tSort.toStringAsFixed(1)}\t$chars\t${((rss1 - rss0) / 1048576).toStringAsFixed(1)}\t${sorted.length}\t${(gap / 1000).toStringAsFixed(1)}\n');
          }
        }
      }
    }
  }, skip: !engineReady, timeout: Timeout.none);
}
