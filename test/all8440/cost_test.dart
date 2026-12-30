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
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/models/search_engine_types.dart';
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

const kLimit = int.fromEnvironment('INBOOK_LIMIT', defaultValue: 1000);

final _books = <(int, String)>[
  (3900, 'בית יוסף'),
  (382, 'שולחן ערוך, אורח חיים'),
  (103, 'ברכות'),
];
const _queries = <(String, String)>[('normal', 'שבת'), ('common', 'כתב')];

Future<void> main() async {
  final env = Platform.environment;
  final engineReady = await tryInitSearchEngine();
  TestWidgetsFlutterBinding.ensureInitialized();
  final outFile = File(env['A8440_OUT']!);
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

  testWidgets(
    'all',
    (tester) async {
      final only = env['A8440_ONLY'];
    final expectedN = <String, int>{};
      for (final (id, title) in _books) {
        for (final (kind, query) in env['A8440_QUERY'] == null
          ? _queries
          : [('extreme', env['A8440_QUERY']!)]) {
          for (final simple in [true, false]) {
            for (final typing in [false, true]) {
              final name =
                  '$title|$kind|$query|${simple ? 'worker' : 'engine'}|${typing ? 'type' : 'open'}';
              if (only != null && !name.contains(only)) continue;
              final lines = contents[id]!;
              final openLine = lines.length ~/ 2;
              final book = catalog[id]!;
              final bloc = StubTextBookBloc(_loaded(book, openLine));
              final settingsBloc = StubSettingsBloc(SettingsState.initial());
              final focus = FocusNode();
              final rss0 = ProcessInfo.currentRss;
              final wall = Stopwatch()..start();
              var maxPump = 0;
              Future<void> pumpTimed() async {
                final p = Stopwatch()..start();
                await tester.pump();
                maxPump = max(maxPump, p.elapsedMicroseconds);
              }

              var applied = 0;
            int? waitN;
            var lastN = -1;
              final probes = <String>[];
              final prevPrint = debugPrint;
              debugPrint = (String? m, {int? wrapWidth}) {
                if (m != null && m.startsWith('A8440T')) {
                  probes.add(m.substring(7));
                  if (m.startsWith('A8440T applyMs')) {
                  final n = int.parse(m.split('n=').last);
                  lastN = n;
                  if (waitN == null || n == waitN) applied++;
                }
                }
                prevPrint(m, wrapWidth: wrapWidth);
              };

              var need = 1;
              bool done() =>
                  applied >= need &&
                  find.byType(ScrollablePositionedList).evaluate().isNotEmpty;

              Future<int> waitDone() async {
                final t = Stopwatch()..start();
                while (t.elapsed.inSeconds < 60) {
                  await tester.runAsync(
                    () => Future<void>.delayed(const Duration(milliseconds: 2)),
                  );
                  await pumpTimed();
                  if (done()) return t.elapsedMicroseconds;
                  if (applied >= need && t.elapsed.inSeconds > 5) {
                    stdout.writeln(
                      'A8440S applied but no list: ${find.byType(ScrollablePositionedList).evaluate().length}',
                    );
                  }
                }
                return -1;
              }

              await tester.pumpWidget(
                MaterialApp(
                  home: MultiBlocProvider(
                    providers: [
                      BlocProvider<TextBookBloc>.value(value: bloc),
                      BlocProvider<SettingsBloc>.value(value: settingsBloc),
                    ],
                    child: Scaffold(
                      body: SizedBox(
                        width: 400,
                        height: 800,
                        child: TextBookSearchView(
                          contentLoader: () async => lines,
                          lines: LineScrollController(),
                          focusNode: focus,
                          closeLeftPaneCallback: () {},
                          initialQuery: typing
                              ? query.substring(0, query.length - 1)
                              : query,
                          // the engine path for one word: a word option, as a user sets it
                          initialSearchOptions: simple
                              ? const {}
                              : {
                                  for (final w in [query, query.substring(0, query.length - 1)])
                                    '${w}_0': const {'קידומות דקדוקיות': true},
                                },
                          searchRepository: _DirectRepository(),
                        ),
                      ),
                    ),
                  ),
                ),
              );
              var typeMs = -1.0;
              if (typing) {
                // the user types the last letter while the shorter query runs
                await tester.runAsync(
                  () => Future<void>.delayed(const Duration(milliseconds: 30)),
                );
                await pumpTimed();
                final t = Stopwatch()..start();
                need = applied + 1;
                tester.testTextInput.enterText(query);
                await tester.pump(const Duration(milliseconds: 250));
                waitN = expectedN[name.replaceAll('|type', '|open')];
                t.reset();
                await waitDone();
                typeMs = t.elapsedMicroseconds / 1000;
              }
              final firstUs = await waitDone();
              final firstMs = typing ? typeMs : wall.elapsedMicroseconds / 1000;
              stdout.writeln('A8440S waited $firstUs');
              final rss1 = ProcessInfo.currentRss;
            waitN = null;
              final list = tester.widget<ScrollablePositionedList>(
                find.byType(ScrollablePositionedList),
              );
              final items = list.itemCount;
              if (!typing) expectedN[name] = lastN;
              final count = find
                  .byWidgetPredicate(
                    (w) => w is Text && (w.data ?? '').contains('תוצאות'),
                  )
                  .evaluate()
                  .map((e) => (e.widget as Text).data)
                  .join(' / ');
              // scroll to the end of the list
              final s = Stopwatch()..start();
              list.itemScrollController!.jumpTo(index: items - 1);
              await tester.pump();
              await tester.pump();
              final scrollMs = s.elapsedMicroseconds / 1000;
              stdout.writeln('A8440S scrolled');
              // click a far result (the last row on screen after the jump)
              const clickMs = -1.0;
              outFile.writeAsStringSync(
                mode: FileMode.append,
                '${[
                  kLimit,
                  title,
                  kind,
                  query,
                  simple ? 'worker' : 'engine',
                  typing ? 'type' : 'open',
                  firstMs.toStringAsFixed(0),
                  (maxPump / 1000).toStringAsFixed(1),
                  items,
                  ((rss1 - rss0) / 1048576).toStringAsFixed(1),
                  scrollMs.toStringAsFixed(1),
                  clickMs.toStringAsFixed(1),
                  firstUs,
                  count,
                  probes.join(' ; '),
                ].join('\t')}\n',
              );
              debugPrint(
                'A8440R $name first=$firstMs maxPump=${maxPump / 1000} items=$items scroll=$scrollMs click=$clickMs | $count',
              );
              await tester.pumpWidget(const SizedBox.shrink());
              await tester.pump();
              focus.dispose();
              unawaited(bloc.close());
              unawaited(settingsBloc.close());
              debugPrint = prevPrint;
              stdout.writeln('A8440S end');
            }
          }
        }
      }
      stdout.writeln('A8440 ALL DONE');
    },
    skip: !engineReady,
    timeout: Timeout.none,
  );
}

/// The app's repository minus the gateway's holy-name rewrite, which turns the
/// requests of this harness into empty ones (measured: 0 hits through the
/// gateway, 27 for the same request on the engine operations), and with the
/// root facet for a request without facets (no facet = no book in this
/// harness's catalogue; the engine's answer for the book is the same).
class _DirectRepository extends SearchRepository {
  @override
  Future<List<SearchResult>> searchTexts(SearchEngineRequest r) async {
    if (r.facets.isEmpty) r = r.copyWith(facets: const ['/']);
    final e = await SearchRepository.engineOperations();
    return switch (r.searchMode) {
      SearchMode.exact => e.searchExact(r),
      SearchMode.advanced => e.searchAdvanced(r),
      SearchMode.fuzzy => e.searchFuzzy(r),
    };
  }

  @override
  Future<SearchPageResult> searchTextsAndCount(SearchEngineRequest r) async {
    if (r.facets.isEmpty) r = r.copyWith(facets: const ['/']);
    final e = await SearchRepository.engineOperations();
    return switch (r.searchMode) {
      SearchMode.exact => e.searchAndCountExact(r),
      SearchMode.advanced => e.searchAndCountAdvanced(r),
      SearchMode.fuzzy => e.searchAndCountFuzzy(r),
    };
  }
}

TextBookLoaded _loaded(TextBook book, int openLine) => TextBookLoaded(
  book: book,
  showLeftPane: true,
  content: const ['שורה א'],
  fontSize: 18,
  showSplitView: false,
  activeCommentators: const [],
  commentatorGroups: const [],
  availableCommentators: const [],
  links: const [],
  visibleLinks: const [],
  linksByLine: const {},
  tableOfContents: const [],
  removeNikud: false,
  visibleIndices: [openLine],
  selectedIndex: openLine,
  searchText: '',
);
