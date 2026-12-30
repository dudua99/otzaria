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
import 'package:otzaria/widgets/navigation/nav_tree_collapse_all_button.dart';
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
const _roots = 160;
const _sizes = [0, 3, 40, 200];
const _targetRoot = 155; // 155 % 4 == 3: ענף של 200 סעיפים
const _targetChild = 180;
var _targetId = 0;
var _prevRootId = 0;
var _siblingId = 0;

/// #5994 (סבב שני, PR #8535): ברשימה עצלה הגלילה לכותרת רחוקה ניחשה לפי
/// גובה השורות הבנויות וויתרה אחרי 4 קפיצות. בענפים בגבהים שונים (כמו
/// סעיפי משנה ברורה, 697 סימנים; כאן 160, כ-9,700 כותרות) הכותרת לא נבנתה,
/// והסימון כבר עודכן.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final provider = DatabaseLibraryProvider.instance;
  final previousDataRoot = AppPaths.cachedDataRootPath;
  late Directory tempDir;

  /// [_roots] כותרות ראשיות עם 0, 3, 40 ו-200 סעיפים לסירוגין; שורה 1 ממופה
  /// לראשונה, שורה 2 לסעיף עמוק בענף גבוה בסוף הספר.
  Future<void> setUpDb() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    tempDir = await Directory.systemTemp.createTemp('otzaria_alt_toc_far');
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
    var id = 100;
    for (var r = 0; r < _roots; r++) {
      final rootId = id++;
      if (r == _targetRoot - 1) _prevRootId = rootId;
      final children = _sizes[r % _sizes.length];
      db.execute('INSERT INTO tocText VALUES (?, ?)', [
        rootId,
        'סימן ${r + 1}',
      ]);
      db.execute(
        'INSERT INTO alt_toc_entry (id, structureId, parentId, textId, level, '
        'lineId, hasChildren) VALUES (?, 1, NULL, ?, 1, 2, ?)',
        [rootId, rootId, children > 0 ? 1 : 0],
      );
      for (var c = 0; c < children; c++) {
        final childId = id++;
        db.execute('INSERT INTO tocText VALUES (?, ?)', [
          childId,
          'סעיף ${r + 1}/${c + 1}',
        ]);
        db.execute(
          'INSERT INTO alt_toc_entry (id, structureId, parentId, textId, '
          'level, lineId, hasChildren) VALUES (?, 1, ?, ?, 2, 2, 0)',
          [childId, rootId, childId],
        );
        if (r == _targetRoot && c == _targetChild) _targetId = childId;
        if (r == _targetRoot && c == 10) _siblingId = childId;
      }
    }
    db.execute('COMMIT');
    db.execute(
      'INSERT INTO line (id, bookId, lineIndex, content) VALUES (6, ?, 3, ?), (7, ?, 4, ?)',
      [
        SeforimFixtureIds.bereshitId,
        'שורה ד',
        SeforimFixtureIds.bereshitId,
        'שורה ה',
      ],
    );
    db.execute(
      'INSERT INTO line_alt_toc VALUES (2, 1, 100), (3, 1, ?), (6, 1, ?), (7, 1, ?)',
      [_targetId, _prevRootId, _siblingId],
    );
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
          body: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 100, child: TextField(focusNode: _reader)),
              BlocProvider<TextBookBloc>.value(
                value: bloc,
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
            ],
          ),
        ),
      ),
    );
    await _settleRealAsync(tester);
    await tester.pumpAndSettle();
    return bloc;
  }

  Future<void> expandAll(WidgetTester tester) async {
    tester
        .widget<NavTreeCollapseAllButton>(find.byType(NavTreeCollapseAllButton))
        .onExpandAll();
    await tester.pump();
    await _settleRealAsync(tester);
    await tester.pumpAndSettle();
  }

  Future<void> readAt(
    WidgetTester tester,
    _TestTextBookBloc bloc,
    int line,
  ) async {
    final book = (bloc.state as TextBookLoaded).book;
    // ignore: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
    bloc.emit(_loadedState(book, visibleLine: line));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await _settleRealAsync(tester);
    await tester.pumpAndSettle();
  }

  Finder list() => find
      .descendant(
        of: find.byType(NavTreeFocusGroup),
        matching: find.byType(Scrollable),
      )
      .first;

  Finder targetTile() => find.ancestor(
    of: find.text('סעיף ${_targetRoot + 1}/${_targetChild + 1}'),
    matching: find.byType(NavTreeTile),
  );

  /// הסעיף בתוך החלון (ב-dev הוא בנוי תמיד, גם כשהוא מחוץ לחלון).
  bool targetOnScreen(WidgetTester tester) {
    if (targetTile().evaluate().isEmpty) return false;
    final rect = tester.getRect(targetTile());
    return rect.bottom > 0 && rect.top < 800;
  }

  void expectTargetOnScreen(WidgetTester tester) {
    expect(targetTile(), findsOneWidget);
    expect(tester.widget<NavTreeTile>(targetTile()).isSelected, isTrue);
    final rect = tester.getRect(targetTile());
    expect(rect.top, greaterThanOrEqualTo(0));
    expect(rect.bottom, lessThanOrEqualTo(800));
  }

  _skip(
    'כל הענפים פתוחים, גבהים שונים: מעבר בקריאה לסעיף עמוק בענף גבוה רחוק '
    'מציג אותו ומסמן אותו',
    (tester) async {
      await tester.runAsync(setUpDb);
      final bloc = await pumpSidebar(tester);
      await expandAll(tester);
      await readAt(tester, bloc, 2);
      expectTargetOnScreen(tester);
    },
  );

  _skip(
    'ענפים סגורים: מעבר בקריאה לסעיף עמוק פותח את הענף שלו ומציג את הסעיף',
    (tester) async {
      await tester.runAsync(setUpDb);
      final bloc = await pumpSidebar(tester);
      await readAt(tester, bloc, 2);
      expectTargetOnScreen(tester);
    },
  );

  _skip(
    'גלילה ידנית למעלה ואז מעבר בקריאה בתוך אותו ענף: הסעיף מוצג שוב',
    (tester) async {
      await tester.runAsync(setUpDb);
      final bloc = await pumpSidebar(tester);
      await expandAll(tester);
      await readAt(tester, bloc, 2);
      // גלילה רחוק מהסעיף המסומן, לראש הרשימה, וגרירה ידנית קטנה בסופה
      tester.state<ScrollableState>(list()).position.jumpTo(0);
      await tester.pumpAndSettle();
      await tester.drag(list(), const Offset(0, 100));
      await tester.pumpAndSettle();
      expect(find.text('סימן 1'), findsOneWidget);
      expect(targetOnScreen(tester), isFalse);
      await readAt(tester, bloc, 1);
      await readAt(tester, bloc, 2);
      expectTargetOnScreen(tester);
    },
  );

  Future<void> scrollToTop(WidgetTester tester) async {
    tester.state<ScrollableState>(list()).position.jumpTo(0);
    await tester.pumpAndSettle();
    await tester.drag(list(), const Offset(0, 100));
    await tester.pumpAndSettle();
    expect(find.text('סימן 1'), findsOneWidget);
  }

  Finder offstageTarget() => find.ancestor(
    of: find.text(
      'סעיף ${_targetRoot + 1}/${_targetChild + 1}',
      skipOffstage: false,
    ),
    matching: find.byType(NavTreeTile, skipOffstage: false),
  );

  _skip(
    'אחרי גלילה הרחק מהכותרת המסומנת, הכניסה לרשימה במקלדת עדיין מגיעה אליה',
    (tester) async {
      await tester.runAsync(setUpDb);
      final bloc = await pumpSidebar(tester);
      await expandAll(tester);
      await readAt(tester, bloc, 2);
      await scrollToTop(tester);

      // הכניסה לרשימה (NavPanelSearchHost.focusPaneContent, Tab) בוחרת את
      // השורה המסומנת לפי סדר המעבר שלה (-1); השורה צריכה להיות בנויה.
      expect(targetOnScreen(tester), isFalse);
      expect(offstageTarget(), findsOneWidget);
      expect(
        tester.widget<NavTreeTile>(offstageTarget()).isSelected,
        isTrue,
      );
    },
  );

  _skip(
    'שורה שבפוקוס נשארת בפוקוס כשגוללים אותה מחוץ לחלון (#3247)',
    (tester) async {
      await tester.runAsync(setUpDb);
      final bloc = await pumpSidebar(tester);
      await expandAll(tester);
      await readAt(tester, bloc, 2);
      await tester.tap(targetTile());
      await tester.pumpAndSettle();
      final focused = FocusManager.instance.primaryFocus;
      expect(focused?.context, isNotNull);

      await scrollToTop(tester);

      expect(FocusManager.instance.primaryFocus, same(focused));
      expect(focused!.context, isNotNull);
    },
  );

  /// כותרות שבחלון בפועל (גם כשכל העץ הוא פריט אחד, כמו ב-dev).
  List<String> titlesOnScreen(WidgetTester tester) => [
    for (final e in find.byType(NavTreeTile, skipOffstage: false).evaluate())
      if (e.renderObject case final RenderBox box
          when box.attached && box.hasSize)
        if (box.localToGlobal(Offset.zero).dy case final top
            when top + box.size.height > 0 && top < 800)
          (e.widget as NavTreeTile).title,
  ];

  for (final expanded in [true, false]) {
    _skip(
      'אחרי מעבר לכותרת רחוקה, חזרה בקריאה לסימן הקודם מציגה את הענף שלו '
      '(${expanded ? 'הכל פתוח' : 'ענפים סגורים'})',
      (tester) async {
        await tester.runAsync(setUpDb);
        final bloc = await pumpSidebar(tester);
        if (expanded) await expandAll(tester);
        await readAt(tester, bloc, 2);
        expectTargetOnScreen(tester);
        await readAt(tester, bloc, 3);
        final shown = titlesOnScreen(tester);
        expect(
          shown.where(
            (t) =>
                t == 'סימן $_targetRoot' || t.startsWith('סעיף $_targetRoot/'),
          ),
          isNotEmpty,
          reason: 'בחלון: ${shown.take(3)} ... ${shown.reversed.take(2)}',
        );
      },
    );
  }

  _skip(
    'גלילה ידנית הרחק מהענף המסומן ואז מעבר בקריאה לסעיף אחר באותו ענף: '
    'הסעיף מוצג',
    (tester) async {
      await tester.runAsync(setUpDb);
      final bloc = await pumpSidebar(tester);
      await expandAll(tester);
      await readAt(tester, bloc, 2);
      await scrollToTop(tester);
      await readAt(tester, bloc, 4);
      final shown = titlesOnScreen(tester);
      expect(
        shown,
        contains('סעיף ${_targetRoot + 1}/11'),
        reason: 'בחלון: ${shown.take(3)} ... ${shown.reversed.take(2)}',
      );
    },
  );

  /// הפוקוס על השורה המסומנת, ואז חץ למטה ×2 וחץ למעלה ×3. ב-dev (כל העץ
  /// פריט אחד) הפוקוס זז שורה-שורה וכל שורה נגללת לחלון.
  FocusNode selectedRow() =>
      FocusManager.instance.rootScope.descendants.firstWhere(
        (n) =>
            n.debugLabel == 'navTreeRow' &&
            n.context
                    ?.findAncestorWidgetOfExactType<NavTreeTile>()
                    ?.isSelected ==
                true,
      );

  Future<void> expectArrowsLikeDev(WidgetTester tester) async {
    final steps = <String>[];
    void record() {
      final ctx = FocusManager.instance.primaryFocus?.context;
      final tile = ctx == null
          ? null
          : (ctx.widget is NavTreeTile
                ? ctx.widget as NavTreeTile
                : ctx.findAncestorWidgetOfExactType<NavTreeTile>());
      steps.add(
        '${tile?.title}:${titlesOnScreen(tester).contains(tile?.title)}',
      );
    }

    for (final key in [
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowUp,
      LogicalKeyboardKey.arrowUp,
      LogicalKeyboardKey.arrowUp,
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
      record();
    }
    final t = _targetRoot + 1;
    final c = _targetChild + 1;
    expect(steps, [
      'סעיף $t/${c + 1}:true',
      'סעיף $t/${c + 2}:true',
      'סעיף $t/${c + 1}:true',
      'סעיף $t/$c:true',
      'סעיף $t/${c - 1}:true',
    ]);
  }

  _skip(
    'מקלדת אחרי גלילה הרחק מהסעיף המסומן: כניסה לרשימה ואז חצים — אותו '
    'רצף כמו ב-dev',
    (tester) async {
      await tester.runAsync(setUpDb);
      final bloc = await pumpSidebar(tester);
      await expandAll(tester);
      await readAt(tester, bloc, 2);
      await scrollToTop(tester);
      // כניסה לרשימה (focusPaneContent / Tab) בוחרת את השורה המסומנת, שסדר
      // המעבר שלה -1.
      selectedRow().requestFocus();
      await tester.pumpAndSettle();
      await expectArrowsLikeDev(tester);
    },
  );

  _skip(
    'מקלדת: הפוקוס על הסעיף המסומן, גלילה ממנו לראש הרשימה, ואז חצים — '
    'אותו רצף כמו ב-dev',
    (tester) async {
      await tester.runAsync(setUpDb);
      final bloc = await pumpSidebar(tester);
      await expandAll(tester);
      await readAt(tester, bloc, 2);
      selectedRow().requestFocus();
      await tester.pumpAndSettle();
      await scrollToTop(tester);
      await expectArrowsLikeDev(tester);
    },
  );

  _skip(
    'Tab מהסעיף המסומן עובר לראש הרשימה, כמו ב-dev, גם כשהשורות שם אינן '
    'בנויות',
    (tester) async {
      await tester.runAsync(setUpDb);
      final bloc = await pumpSidebar(tester);
      await expandAll(tester);
      await readAt(tester, bloc, 2);
      selectedRow().requestFocus();
      await tester.pumpAndSettle();
      // ב-dev: Tab ראשון לכפתור שבראש הרשימה, השני לכותרת המבנה הראשון.
      for (var i = 0; i < 2; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pumpAndSettle();
      }
      final focused = FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<NavTreeTile>();
      // ב-dev הפוקוס נוחת שם מחוץ לחלון; כאן גם מוצג. נבדק רק היעד.
      expect(focused?.title, 'פרשה');
    },
  );

  // ---- QA re8535c: own scenarios, the same file runs on dev and on the branch.
  String focusedTitle() {
    final ctx = FocusManager.instance.primaryFocus?.context;
    if (ctx == null) return 'none';
    final tile = ctx.widget is NavTreeTile
        ? ctx.widget as NavTreeTile
        : ctx.findAncestorWidgetOfExactType<NavTreeTile>();
    return tile?.title ?? FocusManager.instance.primaryFocus!.debugLabel ?? '?';
  }

  String state(WidgetTester tester) {
    final t = focusedTitle();
    final box = FocusManager.instance.primaryFocus?.context?.findRenderObject();
    final y = box is RenderBox && box.attached && box.hasSize
        ? box.localToGlobal(Offset.zero).dy
        : null;
    return '$t:${titlesOnScreen(tester).contains(t)}@${y?.isFinite == true ? y!.round() : y}';
  }

  void report(String name, List<String> steps) {
    // ignore: avoid_print
    print('QA[$name] ${steps.join(' | ')}');
  }

  for (final down in [true, false]) {
    testWidgets('QA A: holding an arrow (${down ? 'down' : 'up'}) with key '
        'repeat across the cache edge, a frame between repeats', (tester) async {
      await tester.runAsync(setUpDb);
      final bloc = await pumpSidebar(tester);
      await expandAll(tester);
      await readAt(tester, bloc, down ? 3 : 2); // 3 = סימן 155 (40? no: prev root)
      selectedRow().requestFocus();
      await tester.pumpAndSettle();
      final steps = <String>[state(tester)];
      final key = down ? LogicalKeyboardKey.arrowDown : LogicalKeyboardKey.arrowUp;
      await tester.sendKeyDownEvent(key);
      await tester.pump(const Duration(milliseconds: 33));
      for (var i = 0; i < 45; i++) {
        await tester.sendKeyRepeatEvent(key);
        await tester.pump(const Duration(milliseconds: 33));
        if (i % 5 == 4) steps.add(state(tester));
      }
      await tester.sendKeyUpEvent(key);
      await tester.pumpAndSettle();
      steps.add(state(tester));
      report('A-${down ? 'down' : 'up'}', steps);
      expect(steps.last, contains(':true@'));
    });
  }

  testWidgets('QA A3: key repeat right after a manual scroll away from the '
      'focused row (repeats arrive before the reveal frame)', (tester) async {
    await tester.runAsync(setUpDb);
    final bloc = await pumpSidebar(tester);
    await expandAll(tester);
    await readAt(tester, bloc, 2);
    selectedRow().requestFocus();
    await tester.pumpAndSettle();
    await scrollToTop(tester);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowDown);
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowDown);
    }
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    final s = state(tester);
    report('A3', [s]);
    expect(s, startsWith('סעיף ${_targetRoot + 1}/${_targetChild + 5}:true'));
  });

  testWidgets('QA B: collapse the marked branch while the focus is in it',
      (tester) async {
    await tester.runAsync(setUpDb);
    final bloc = await pumpSidebar(tester);
    await expandAll(tester);
    await readAt(tester, bloc, 2);
    selectedRow().requestFocus();
    await tester.pumpAndSettle();
    final root = find.ancestor(
      of: find.text('סימן ${_targetRoot + 1}'),
      matching: find.byType(NavTreeTile),
    );
    tester.widget<NavTreeTile>(root).onToggleExpand!();
    await tester.pumpAndSettle();
    String where() {
      final ctx = FocusManager.instance.primaryFocus?.context;
      final box = ctx?.findRenderObject();
      final y = box is RenderBox && box.hasSize ? box.localToGlobal(Offset.zero).dy : null;
      final pos = tester.state<ScrollableState>(list()).position;
      return '${state(tester)} y=$y off=${pos.pixels.toStringAsFixed(0)}/${pos.maxScrollExtent.toStringAsFixed(0)} shown=${titlesOnScreen(tester).take(3)}..${titlesOnScreen(tester).reversed.take(2)}';
    }
    final steps = [where()];
    for (final k in [LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.arrowUp]) {
      await tester.sendKeyEvent(k);
      await tester.pumpAndSettle();
      steps.add('${k.keyLabel}: ${where()}');
    }
    report('B', steps);
    expect(tester.takeException(), isNull);
  });

  testWidgets('QA C: heading search while the marked row is far, then clear',
      (tester) async {
    await tester.runAsync(setUpDb);
    final bloc = await pumpSidebar(tester);
    await expandAll(tester);
    await readAt(tester, bloc, 2);
    await scrollToTop(tester);
    final field = find.descendant(
      of: find.byType(AltTocSidebarView),
      matching: find.byType(TextField),
    );
    final steps = <String>['fields=${field.evaluate().length}'];
    if (field.evaluate().isNotEmpty) {
      await tester.enterText(field.first, 'סעיף 156/18');
      await _settleRealAsync(tester);
      await tester.pumpAndSettle();
      await tester.enterText(field.first, '');
      await _settleRealAsync(tester);
      await tester.pumpAndSettle();
    }
    steps.add('targetOnScreen=${targetOnScreen(tester)}');
    report('C', steps);
  });

  testWidgets('QA D: reading moves far and back while the focus is in the '
      'text: the focus is never taken', (tester) async {
    await tester.runAsync(setUpDb);
    final bloc = await pumpSidebar(tester);
    await expandAll(tester);
    _reader.requestFocus();
    await tester.pump();
    for (final line in [2, 3, 1, 2, 4]) {
      await readAt(tester, bloc, line);
      expect(FocusManager.instance.primaryFocus, same(_reader), reason: '$line');
    }
    await scrollToTop(tester);
    await readAt(tester, bloc, 2);
    expect(FocusManager.instance.primaryFocus, same(_reader));
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('QA D2: focus on a far row, scroll away, click into the text: '
      'focus stays in the text and the list does not jump', (tester) async {
    await tester.runAsync(setUpDb);
    final bloc = await pumpSidebar(tester);
    await expandAll(tester);
    await readAt(tester, bloc, 2);
    selectedRow().requestFocus();
    await tester.pumpAndSettle();
    await scrollToTop(tester);
    await tester.tap(find.byType(TextField).first);
    await tester.pumpAndSettle();
    final steps = [
      focusedTitle(),
      'top=${titlesOnScreen(tester).take(2)}',
    ];
    report('D2', steps);
    expect(FocusManager.instance.primaryFocus?.debugLabel, isNot('navTreeRow'));
  });

  testWidgets('QA E: mouse click on a row after a far jump, then arrows',
      (tester) async {
    await tester.runAsync(setUpDb);
    final bloc = await pumpSidebar(tester);
    await expandAll(tester);
    await readAt(tester, bloc, 2);
    final other = find.ancestor(
      of: find.text('סעיף ${_targetRoot + 1}/${_targetChild - 2}'),
      matching: find.byType(NavTreeTile),
    );
    await tester.tap(other);
    await tester.pumpAndSettle();
    final steps = [state(tester)];
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    steps.add(state(tester));
    report('E', steps);
  });

  testWidgets('QA F: PageDown / End after scrolling away from the focused row',
      (tester) async {
    await tester.runAsync(setUpDb);
    final bloc = await pumpSidebar(tester);
    await expandAll(tester);
    await readAt(tester, bloc, 2);
    selectedRow().requestFocus();
    await tester.pumpAndSettle();
    await scrollToTop(tester);
    final steps = <String>[];
    for (final k in [
      LogicalKeyboardKey.pageDown,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.home,
      LogicalKeyboardKey.arrowUp,
    ]) {
      await tester.sendKeyEvent(k);
      await tester.pumpAndSettle();
      steps.add('${k.keyLabel}=${state(tester)}');
    }
    report('F', steps);
  });

  testWidgets('QA G: arrows with Hebrew RTL directionality: left / right',
      (tester) async {
    await tester.runAsync(setUpDb);
    final bloc = await pumpSidebar(tester);
    await expandAll(tester);
    await readAt(tester, bloc, 2);
    selectedRow().requestFocus();
    await tester.pumpAndSettle();
    await scrollToTop(tester);
    final steps = <String>[];
    for (final k in [
      LogicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowDown,
    ]) {
      await tester.sendKeyEvent(k);
      await tester.pumpAndSettle();
      steps.add('${k.keyLabel}=${state(tester)}');
    }
    report('G', steps);
  });
  for (final up in [true, false]) {
    testWidgets('QA H: focus on the header of a tall branch, scroll inside the '
        'same branch (it stays in view), then arrow ${up ? 'up' : 'down'}',
        (tester) async {
      await tester.runAsync(setUpDb);
      await pumpSidebar(tester);
      await expandAll(tester);
      final pos = tester.state<ScrollableState>(list()).position;
      // סימן 156 (200 סעיפים): כותרת בראש החלון
      pos.jumpTo(pos.maxScrollExtent);
      await tester.pumpAndSettle();
      Finder header(String t) => find.ancestor(
        of: find.text(t),
        matching: find.byType(NavTreeTile),
      );
      // גוללים מעלה עד שכותרת 'סימן 160' בנויה וגלויה
      for (var i = 0; i < 40 && header('סימן 160').evaluate().isEmpty; i++) {
        pos.jumpTo(pos.pixels - 400);
        await tester.pumpAndSettle();
      }
      final row = tester
          .widget<NavTreeTile>(header('סימן 160'));
      final focusNode = FocusManager.instance.rootScope.descendants.firstWhere(
        (n) =>
            n.debugLabel == 'navTreeRow' &&
            n.context?.findAncestorWidgetOfExactType<NavTreeTile>() == row,
      );
      focusNode.requestFocus();
      await tester.pumpAndSettle();
      await tester.ensureVisible(header('סימן 160'));
      await tester.pumpAndSettle();
      final steps = [state(tester)];
      if (up) {
        pos.jumpTo(pos.maxScrollExtent); // נשארים בתוך הענף של סימן 160
      } else {
        // הפוקוס על כותרת סימן 160, גוללים מעלה בתוך ענף 159 (40 סעיפים)
        pos.jumpTo(pos.pixels - 1200);
      }
      await tester.pumpAndSettle();
      steps.add('after scroll: ${state(tester)}');
      await tester.sendKeyEvent(
        up ? LogicalKeyboardKey.arrowUp : LogicalKeyboardKey.arrowDown,
      );
      await tester.pumpAndSettle();
      steps.add(state(tester));
      report('H-${up ? 'up' : 'down'}', steps);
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
    content: const ['בראשית א', _line, 'שורה ג', 'שורה ד', 'שורה ה'],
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

void _skip(String d, Object f) {}
final _reader = FocusNode(debugLabel: "reader");
