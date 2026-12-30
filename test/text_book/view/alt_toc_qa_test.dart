import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/constants/database_constants.dart';
import 'package:otzaria/data/data_providers/book_composite_key.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/alt_toc_sidebar_view.dart';
import 'package:otzaria/text_book/view/reading_viewport/line_scroll_controller.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import '../../helpers/seforim_fixture_db.dart';
import '../../test_helpers/memory_cache_provider.dart';

class _TestTextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _TestTextBookBloc(super.initialState) {
    on<TextBookEvent>((event, emit) {});
  }

  @override
  final TextBookRepository repository = TextBookRepository(
    fileSystem: FileSystemData.instance,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const _line = 'שורה';
const _count = 1000;

/// QA of #5994 (lazy alt-TOC rows): keyboard, children, a far child.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final provider = DatabaseLibraryProvider.instance;
  final previousDataRoot = AppPaths.cachedDataRootPath;
  late Directory tempDir;

  /// [_count] כותרות ראשיות; שורה 1 ממופה לראשונה, שורה 2 לאחת לפני האחרונה.
  Future<void> setUpDb({int roots = _count, int kids = 0, int targetRoot = _count - 2, int targetKid = -1}) async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    tempDir = await Directory.systemTemp.createTemp('otzaria_alt_toc_lazy');
    final libraryPath = p.join(tempDir.path, 'library');
    Directory(libraryPath).createSync();
    final dbPath = p.join(libraryPath, DatabaseConstants.databaseFileName);
    File(
      SeforimFixtureDb.create(
        Directory(libraryPath),
        SeforimFixtureVariant.full,
      ),
    ).renameSync(dbPath);
    final db = sqlite3.sqlite3.open(dbPath);
    db.execute('UPDATE alt_toc_structure SET key = ? WHERE id = 1', ['Book']);
    db.execute('DELETE FROM alt_toc_entry');
    db.execute('DELETE FROM line_alt_toc');
    db.execute('BEGIN');
    var next = 100 + roots;
    int? targetId;
    for (var i = 0; i < roots; i++) {
      db.execute('INSERT INTO tocText VALUES (?, ?)', [100 + i, 'סימן ${i + 1}']);
      db.execute(
        'INSERT INTO alt_toc_entry (id, structureId, parentId, textId, level, '
        'lineId, hasChildren) VALUES (?, 1, NULL, ?, 1, 2, ?)',
        [100 + i, 100 + i, kids > 0 ? 1 : 0],
      );
      if (i == targetRoot && targetKid < 0) targetId = 100 + i;
      for (var k = 0; k < kids; k++) {
        final id = next++;
        db.execute('INSERT INTO tocText VALUES (?, ?)', [id, 'סעיף ${i + 1}-${k + 1}']);
        db.execute(
          'INSERT INTO alt_toc_entry (id, structureId, parentId, textId, level, '
          'lineId, hasChildren) VALUES (?, 1, ?, ?, 2, 3, 0)',
          [id, 100 + i, id],
        );
        if (i == targetRoot && k == targetKid) targetId = id;
      }
    }
    db.execute('COMMIT');
    db.execute('INSERT INTO line_alt_toc VALUES (2, 1, 100), (3, 1, ?)', [targetId]);
    db.execute('UPDATE line SET content = ? WHERE id = 2', [_line]);
    db.close();

    AppPaths.debugOverrideDataRootPath(p.join(tempDir.path, 'data_root'));
    await Settings.setValue<String>(
      SettingsRepository.keyLibraryPath,
      libraryPath,
    );
    await Settings.setValue<String>(
      SettingsRepository.keyLibraryFolderName,
      '',
    );
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, '');
    await provider.sqliteProvider.dispose();
    provider.clearCache();
    LibraryProviderManager.instance.resetForTesting();
    await provider.initialize();
  }

  tearDown(() async {
    LibraryProviderManager.instance.resetForTesting();
    provider.clearCache();
    await provider.sqliteProvider.dispose();
    AppPaths.debugOverrideDataRootPath(previousDataRoot);
    try {
      await tempDir.delete(recursive: true);
    } catch (_) {}
  });

  Future<_TestTextBookBloc> pumpSidebar(
    WidgetTester tester, {
    int visibleLine = 1,
    bool rtl = false,
  }) async {
    final book = TextBook(
      title: SeforimFixtureIds.bereshitTitle,
      categoryId: SeforimFixtureIds.torahCategoryId,
    );
    LibraryProviderManager.instance.seedMappingsForTesting(
      mapping: {BookCompositeKey.fromBook(book)!: provider},
      providers: [provider],
    );
    final bloc = _TestTextBookBloc(
      _loadedState(book, visibleLine: visibleLine),
    );
    addTearDown(bloc.close);
    final lines = LineScrollController();
    addTearDown(lines.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider<TextBookBloc>.value(
            value: bloc,
            child: Directionality(
              textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
              child: SizedBox(
                width: 400,
                height: 800,
                child: AltTocSidebarView(
                  book: book,
                  closeLeftPaneCallback: () {},
                  lines: lines,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await _settleRealAsync(tester);
    await tester.pumpAndSettle();
    return bloc;
  }


  Future<void> moveTo(WidgetTester tester, _TestTextBookBloc bloc, int line) async {
    final book = (bloc.state as TextBookLoaded).book;
    // ignore: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
    bloc.emit(_loadedState(book, visibleLine: line));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await _settleRealAsync(tester);
    await tester.pumpAndSettle();
  }

  void expectSelectedVisible(WidgetTester tester, String text) {
    final target = find.text(text);
    expect(target, findsOneWidget);
    final tile = find.ancestor(of: target, matching: find.byType(NavTreeTile));
    expect(tester.widget<NavTreeTile>(tile).isSelected, isTrue);
    final rect = tester.getRect(tile);
    expect(rect.top, greaterThanOrEqualTo(0));
    expect(rect.bottom, lessThanOrEqualTo(800));
  }

  testWidgets('QA: far CHILD of a far root, every root has 3 children', (tester) async {
    await tester.runAsync(() => setUpDb(roots: 400, kids: 3, targetRoot: 397, targetKid: 1));
    final bloc = await pumpSidebar(tester);
    await moveTo(tester, bloc, 2);
    expectSelectedVisible(tester, 'סעיף 398-2');
    // and back to the first one
    await moveTo(tester, bloc, 1);
    expectSelectedVisible(tester, 'סימן 1');
  });

  testWidgets('QA: back and forth between far headings 5 times', (tester) async {
    await tester.runAsync(() => setUpDb(targetRoot: 700));
    final bloc = await pumpSidebar(tester);
    for (var i = 0; i < 5; i++) {
      await moveTo(tester, bloc, 2);
      expectSelectedVisible(tester, 'סימן 701');
      await moveTo(tester, bloc, 1);
      expectSelectedVisible(tester, 'סימן 1');
    }
  });

  testWidgets('QA: arrow down walks past the built rows', (tester) async {
    await tester.runAsync(() => setUpDb(roots: 200, targetRoot: 10));
    await pumpSidebar(tester);
    await tester.tap(find.text('סימן 1'));
    await tester.pumpAndSettle();
    final first = FocusManager.instance.primaryFocus;
    expect(first, isNotNull);
    for (var i = 0; i < 120; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
    }
    await tester.pumpAndSettle();
    final focused = FocusManager.instance.primaryFocus!;
    final ctx = focused.context!;
    final tile = ctx.findAncestorWidgetOfExactType<NavTreeTile>() ??
        (ctx.widget is NavTreeTile ? ctx.widget as NavTreeTile : null);
    // ignore: avoid_print
    print('QA focus after 120 downs: ${tile?.title} rect=${focused.rect}');
    expect(tile?.title, isNot('סימן 1'));
    expect(focused.rect.top, greaterThanOrEqualTo(0));
    expect(focused.rect.bottom, lessThanOrEqualTo(800));
  });

  testWidgets('QA: one root with 1000 children (single item, cost stays)', (tester) async {
    await tester.runAsync(() => setUpDb(roots: 1, kids: 1000, targetRoot: 0, targetKid: 998));
    final bloc = await pumpSidebar(tester);
    await moveTo(tester, bloc, 2);
    expectSelectedVisible(tester, 'סעיף 1-999');
    // ignore: avoid_print
    print('QA built tiles with one root of 1000: ${find.byType(NavTreeTile, skipOffstage: false).evaluate().length}');
  });

  void expectCentred(WidgetTester tester, String text) {
    final tile = find.ancestor(of: find.text(text), matching: find.byType(NavTreeTile));
    final rect = tester.getRect(tile);
    final list = tester.getRect(find.byType(ListView));
    // ignore: avoid_print
    print('QA centre $text: tile ${rect.center.dy} list ${list.center.dy}');
    expect((rect.center.dy - list.center.dy).abs(), lessThan(rect.height));
  }

  for (final rtl in [false, true]) {
    testWidgets('QA: far heading is centred, no frame left at rest (rtl $rtl)', (tester) async {
      await tester.runAsync(() => setUpDb(targetRoot: 699));
      final bloc = await pumpSidebar(tester, rtl: rtl);
      expect(tester.binding.hasScheduledFrame, isFalse);
      await moveTo(tester, bloc, 2);
      expectSelectedVisible(tester, 'סימן 700');
      expectCentred(tester, 'סימן 700');
      expect(tester.binding.hasScheduledFrame, isFalse);
      await tester.pump(const Duration(seconds: 2));
      expect(tester.binding.hasScheduledFrame, isFalse);
    });
  }

  testWidgets('QA: expand all, then a far child is centred and few rows are built', (tester) async {
    await tester.runAsync(() => setUpDb(roots: 300, kids: 3, targetRoot: 250, targetKid: 2));
    final bloc = await pumpSidebar(tester);
    await tester.tap(find.byTooltip('הרחב הכל'));
    await tester.pumpAndSettle();
    expect(find.text('סעיף 1-1'), findsOneWidget);
    final built = find.byType(NavTreeTile, skipOffstage: false).evaluate().length;
    // ignore: avoid_print
    print('QA built after expand all (300x3): $built');
    expect(built, lessThan(80));
    await moveTo(tester, bloc, 2);
    expectSelectedVisible(tester, 'סעיף 251-3');
    expectCentred(tester, 'סעיף 251-3');
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('QA: heading search finds a far heading and clearing returns the lazy list', (tester) async {
    await tester.runAsync(() => setUpDb(targetRoot: 10));
    await pumpSidebar(tester);
    final field = find.byType(TextField);
    // ignore: avoid_print
    print('QA text fields: ${field.evaluate().length}');
    await tester.enterText(field.first, 'סימן 999');
    await tester.pumpAndSettle();
    // ignore: avoid_print
    print('QA search hits: ${find.text('סימן 999').evaluate().length}');
    expect(find.text('סימן 999'), findsWidgets);
    await tester.enterText(field.first, '');
    await tester.pumpAndSettle();
    expect(find.text('סימן 1'), findsOneWidget);
    expect(find.byType(NavTreeTile, skipOffstage: false).evaluate().length, lessThan(60));
  });
}

/// שאילתות המסד רצות ב-isolate וזקוקות לזמן אמיתי, בזו אחר זו.
Future<void> _settleRealAsync(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pump();
  }
}

TextBookLoaded _loadedState(TextBook book, {required int visibleLine}) {
  return TextBookLoaded(
    book: book,
    showLeftPane: true,
    content: const ['בראשית א', _line, 'שורה ג', 'שורה ד'],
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
    visibleIndices: [visibleLine],
    selectedIndex: null,
    searchText: '',
  );
}
