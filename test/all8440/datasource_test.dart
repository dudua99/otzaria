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
import 'package:otzaria/search/seforim/app_seforim_db.dart';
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

  test('datasource', () async {
    await SeforimBackend.instance.operations();
    final ds = await openAppSeforimDataSource();
    final db = sq.sqlite3.open('${env['A8440_LIBDIR']}/seforim.db', mode: sq.OpenMode.readOnly);
    final all = [for (final r in db.select('SELECT id FROM line WHERE bookId = 3900 ORDER BY lineIndex')) r.columnAt(0) as int];
    db.close();
    final out = File(env['A8440_OUT']!);
    for (final n in [1000, 5000]) {
      // every 7th line, as hits are spread over the book
      final ids = [for (var i = 0; i < n; i++) all[(i * 7) % all.length]];
      for (final run in ['cold', 'warm']) {
        final t = <String, double>{};
        Future<void> time(String k, FutureOr<Object?> Function() f) async {
          final sw = Stopwatch()..start();
          await f();
          t[k] = sw.elapsedMicroseconds / 1000;
        }
        await time('lineTexts', () => ds.lineTexts(ids));
        final viaReaders = await ds.lineTexts(ids);
        final here = ds.sql.lineTexts(ids);
        stdout.writeln('A8440DS n=$n readers=${viaReaders.length} here=${here.length} unreadable=${ds.sql.unreadableLineIds.length}');
        await time('sqlHere', () => ds.sql.lineTexts(ids));
        await time('heRefs', () => ds.heRefs(ids));
        await time('sectionsOf', () => ds.sectionsOf(ids));
        await time('snippetTexts', () => ds.snippetTexts(ids, const []));
        await time('lineLocations', () => ds.lineLocations(ids));
        out.writeAsStringSync(mode: FileMode.append, '$n\t$run\t${t.entries.map((e) => '${e.key}=${e.value.toStringAsFixed(1)}').join(' ')}\n');
      }
    }
  }, skip: !engineReady, timeout: Timeout.none);
}
