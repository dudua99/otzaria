import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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

import '../helpers/seforim_fixture_db.dart';
import '../test_helpers/memory_cache_provider.dart';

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


const _sharedLine = 'א ב ג';
int countNodes(SemanticsNode n) { var c = 1; n.visitChildren((ch) { c += countNodes(ch); return true; }); return c; }

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final provider = DatabaseLibraryProvider.instance;
  final previousDataRoot = AppPaths.cachedDataRootPath;
  late Directory tempDir;
  final out = <String>[];
  tearDownAll(() { for (final l in out) print('SEM\t$l'); });

  Future<void> setUpDb(int n, int kids) async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    tempDir = await Directory.systemTemp.createTemp('otzaria_semtoc');
    final libraryPath = p.join(tempDir.path, 'library');
    Directory(libraryPath).createSync();
    final dbPath = p.join(libraryPath, DatabaseConstants.databaseFileName);
    File(SeforimFixtureDb.create(Directory(libraryPath), SeforimFixtureVariant.full)).renameSync(dbPath);
    final db = sqlite3.sqlite3.open(dbPath);
    db.execute('UPDATE alt_toc_structure SET key = ? WHERE id = 1', ['Book']);
    db.execute('DELETE FROM alt_toc_entry');
    db.execute('DELETE FROM line_alt_toc');
    var id = 100;
    db.execute('BEGIN');
    for (var i = 0; i < n; i++) {
      final rid = id++;
      db.execute('INSERT INTO tocText VALUES (?, ?)', [rid, 'סימן ${i + 1}']);
      db.execute('INSERT INTO alt_toc_entry (id, structureId, parentId, textId, level, lineId, hasChildren) VALUES (?, 1, NULL, ?, 1, 2, ?)', [rid, rid, kids > 0 ? 1 : 0]);
      for (var k = 0; k < kids; k++) {
        final cid = id++;
        db.execute('INSERT INTO tocText VALUES (?, ?)', [cid, 'סעיף ${k + 1} של ${i + 1}']);
        db.execute('INSERT INTO alt_toc_entry (id, structureId, parentId, textId, level, lineId, hasChildren) VALUES (?, 1, ?, ?, 2, 2, 0)', [cid, rid, cid]);
      }
    }
    db.execute('COMMIT');
    db.execute('INSERT INTO line_alt_toc VALUES (2, 1, 100), (3, 1, ?)', [100 + (kids + 1) * (n ~/ 2)]);
    db.execute('UPDATE line SET content = ? WHERE id = 2', [_sharedLine]);
    db.close();
    AppPaths.debugOverrideDataRootPath(p.join(tempDir.path, 'data_root'));
    await Settings.setValue<String>(SettingsRepository.keyLibraryPath, libraryPath);
    await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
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
    try { await tempDir.delete(recursive: true); } catch (_) {}
  });

  for (final (n, kids) in [(250, 0), (500, 0), (1000, 0), (250, 3)]) {
    testWidgets('alt toc n=$n kids=$kids', (tester) async {
      await tester.runAsync(() => setUpDb(n, kids));
      final book = TextBook(title: SeforimFixtureIds.bereshitTitle, categoryId: SeforimFixtureIds.torahCategoryId);
      LibraryProviderManager.instance.seedMappingsForTesting(mapping: {BookCompositeKey.fromBook(book)!: provider}, providers: [provider]);
      final bloc = _TestTextBookBloc(_loadedState(book, visibleLine: 0));
      addTearDown(bloc.close);
      final lines = LineScrollController();
      addTearDown(lines.dispose);
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: BlocProvider<TextBookBloc>.value(value: bloc,
        child: SizedBox(width: 400, height: 800, child: AltTocSidebarView(book: book, closeLeftPaneCallback: () {}, lines: lines))))));
      await _settleRealAsync(tester);
      await tester.pumpAndSettle();
      if (kids > 0) {
        // expand all, if offered
        final btn = find.byTooltip('הרחב הכל');
        if (btn.evaluate().isNotEmpty) { await tester.tap(btn.first); await tester.pumpAndSettle(); }
      }
      final tiles = find.byType(NavTreeTile, skipOffstage: false).evaluate().length;
      final root = tester.binding.pipelineOwner.semanticsOwner!.rootSemanticsNode!;
      final nodes = countNodes(root);
      final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await g.addPointer(location: const Offset(390, 790));
      await tester.pump();
      var c0 = debugSemUpdateChildrenCalls;
      var sw = Stopwatch()..start();
      for (var y = 100.0; y < 700; y += 60) { await g.moveTo(Offset(200, y)); await tester.pump(); }
      sw.stop();
      final hover = debugSemUpdateChildrenCalls - c0; final hoverMs = sw.elapsedMilliseconds;
      await g.moveTo(const Offset(390, 790)); await tester.pump(const Duration(seconds: 2));
      c0 = debugSemUpdateChildrenCalls;
      sw = Stopwatch()..start();
      // ignore: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
      bloc.emit(_loadedState(book, visibleLine: 2));
      for (var i = 0; i < 5; i++) { await tester.pump(const Duration(milliseconds: 100)); }
      sw.stop();
      final sel = debugSemUpdateChildrenCalls - c0; final selMs = sw.elapsedMilliseconds;
      c0 = debugSemUpdateChildrenCalls;
      sw = Stopwatch()..start();
      await g.removePointer();
      await tester.drag(find.byType(ListView).first, const Offset(0, -40));
      await tester.pump();
      sw.stop();
      final scroll = debugSemUpdateChildrenCalls - c0;
      final hoverRoots = <String>[];
      debugSemRoots = hoverRoots;
      final g2 = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await g2.addPointer(location: const Offset(200, 300));
      await tester.pump();
      await g2.moveTo(const Offset(200, 340));
      await tester.pump();
      debugSemRoots = null;
      await g2.removePointer();
      out.add('alttoc\tn=$n\tkids=$kids\ttiles=$tiles\tnodes=$nodes\thover10Calls=$hover\thoverMs=$hoverMs\tselectCalls=$sel\tselectMs=$selMs\tscrollCalls=$scroll\tscrollMs=${sw.elapsedMilliseconds}\troots=${hoverRoots.join(' ')}');
    });
  }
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
    content: const ['בראשית א', _sharedLine, 'שורה ג', 'ד'],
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
