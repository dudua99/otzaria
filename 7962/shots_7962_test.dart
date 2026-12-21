// Local-only harness for the #7962 real-app shots (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/book_common/utils/category_settings_utils.dart';
import 'package:otzaria/widgets/misc/commentators_filter_button.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/services/category_commentators_service.dart';
import 'package:otzaria/settings/services/per_book_settings_service.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tools/calendar/helpers/daf_yomi_navigation.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/lists/commentators_selection_panel.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
const _bases = ['רש"י', 'תוספות', 'רשב״א', 'שיטה מקובצת'];

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<bool> _waitUntil(WidgetTester tester, bool Function() ok, {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

String _cp(String s) => s.runes.where((r) => r == 0x22 || r == 0x5F4 || r == 0x27 || r == 0x5F3).map((r) => 'U+${r.toRadixString(16).toUpperCase().padLeft(4, '0')}').join(',');

TextBookTab? _currentTab(BuildContext ctx) {
  final t = ctx.read<TabsBloc>().state.currentTab;
  return t is TextBookTab ? t : null;
}

Future<TextBook> _book(String title) async {
  final library = await DataRepository.instance.library;
  return library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == title);
}

Future<TextBookTab> _open(WidgetTester tester, BuildContext ctx, TextBook book) async {
  final index = await findReference(book, 'דף ב.');
  _note('$_phase open "${book.title}" at "דף ב." index=$index');
  if (!ctx.mounted) throw StateError('ctx');
  openBook(ctx, book, index, '', ignoreHistory: true);
  await _waitUntil(tester, () {
    final t = _currentTab(ctx);
    return t != null && t.book.title == book.title && t.bloc.state is TextBookLoaded;
  }, timeout: const Duration(seconds: 60));
  await _pumpFor(tester, const Duration(seconds: 4));
  return _currentTab(ctx)!;
}

void _logState(TextBookTab tab, String tag) {
  final st = tab.bloc.state as TextBookLoaded;
  final rel = st.availableCommentators.where((c) => _bases.any((b) => c.startsWith(b.substring(0, 2)))).toList();
  _note('$tag: book="${tab.book.title}" available(${st.availableCommentators.length}) matching=${[for (final c in rel) '$c [${_cp(c)}]']}');
  _note('$tag: activeCommentators=${st.activeCommentators}');
}

Future<bool> _openPicker(WidgetTester tester, String tag, TextBookTab tab) async {
  if (find.byType(CommentatorsFilterButton).evaluate().isEmpty) {
    // פתיחת חלונית המפרשים במנגנון של הכרטיסייה (כמו כפתור הסרגל).
    tab.commentaryPaneRequest.value = false;
    tab.commentaryPaneRequest.value = true;
    await _pumpFor(tester, const Duration(seconds: 3));
  }
  final btn = find.byType(CommentatorsFilterButton);
  _note('$tag: commentators filter buttons=${btn.evaluate().length}');
  if (btn.evaluate().isEmpty) return false;
  await tester.tap(find.descendant(of: btn.first, matching: find.byType(InkWell)).first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(seconds: 2));
  final ok = find.byType(CommentatorsSelectionPanel).evaluate().isNotEmpty;
  _note('$tag: selection panel open=$ok');
  return ok;
}

Future<Finder> _row(WidgetTester tester, String title) async {
  final panel = find.byType(CommentatorsSelectionPanel);
  final row = find.descendant(of: panel, matching: find.byWidgetPredicate((w) => w is NavTreeTile && w.title == title));
  final scrollable = find.descendant(of: panel, matching: find.byType(Scrollable)).last;
  tester.state<ScrollableState>(scrollable).position.jumpTo(0);
  await _pumpFor(tester, const Duration(milliseconds: 300));
  if (row.evaluate().isEmpty) {
    try {
      await tester.scrollUntilVisible(row, 120, scrollable: scrollable, maxScrolls: 200);
    } catch (e) {
      _note('row "$title" not reachable (${e.runtimeType})');
    }
  }
  await tester.ensureVisible(row.first).catchError((_) {});
  await _pumpFor(tester, const Duration(milliseconds: 300));
  return row;
}

Future<void> _filter(WidgetTester tester, String text) async {
  final field = find.descendant(of: find.byType(CommentatorsSelectionPanel), matching: find.byType(TextField));
  await tester.enterText(field.first, text);
  await _pumpFor(tester, const Duration(milliseconds: 800));
}

Map<String, bool> _rows(String suffix) {
  final out = <String, bool>{};
  final panel = find.byType(CommentatorsSelectionPanel);
  for (final e in find.descendant(of: panel, matching: find.byType(NavTreeTile)).evaluate()) {
    final boxes = find.descendant(of: find.byElementPredicate((x) => identical(x, e)), matching: find.byType(Checkbox)).evaluate();
    if (boxes.isEmpty) continue;
    out[(e.widget as NavTreeTile).title] = (boxes.first.widget as Checkbox).value ?? false;
  }
  return out;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final texts = _texts();
  _note('$_phase/$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} dialogs=${find.byType(Dialog).evaluate().length} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  await _waitUntil(tester, () => File('$_dir/done_$name.txt').existsSync(), timeout: const Duration(seconds: 90));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('#7962 fixed commentators per category', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') exit(3);
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final ctx = tester.element(find.byType(App));
    ctx.read<TabsBloc>().add(CloseAllTabs());
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 2));

    final bm = await _book('בבא מציעא');
    final bk = await _book('בבא קמא');
    // מצב התחלתי זהה בשני הבנייה: בלי קביעה לקטגוריה ובלי בחירה פר-ספרית.
    final cats = {...parseBookCategories(bookCategoriesSource(bm)), ...parseBookCategories(bookCategoriesSource(bk))};
    for (final c in cats) {
      await CategoryCommentatorsService.reset(c);
    }
    await TextBookPerBookSettings.clearActiveCommentators(bm);
    await TextBookPerBookSettings.clearActiveCommentators(bk);
    _note('$_phase categories BM=${parseBookCategories(bookCategoriesSource(bm))} BK=${parseBookCategories(bookCategoriesSource(bk))}; reset all, cleared per-book selections');

    // 1. בבא מציעא ב. — בחירת 4 המפרשים בבוחר.
    var tab = await _open(tester, ctx, bm);
    _logState(tab, '$_phase/BM opened');
    if (!await _openPicker(tester, '$_phase/BM', tab)) {
      _note('ABORT no picker');
      exit(4);
    }
    // מנקים בחירה קיימת (ברירות מחדל) — רק 4 המפרשים יהיו מסומנים.
    final panel0 = tester.widget<CommentatorsSelectionPanel>(find.byType(CommentatorsSelectionPanel));
    _note('$_phase/BM picker selected before=${panel0.selectedCommentators}');
    for (final base in _bases) {
      final name = '$base על בבא מציעא';
      final row = await _row(tester, name);
      if (row.evaluate().isEmpty) {
        _note('$_phase/BM row "$name" [${_cp(name)}] NOT found');
        continue;
      }
      final box = find.descendant(of: row.first, matching: find.byType(Checkbox));
      final was = (box.evaluate().first.widget as Checkbox).value;
      if (was != true) {
        await tester.tap(box.first);
        await _pumpFor(tester, const Duration(milliseconds: 800));
      }
      _note('$_phase/BM row "$name" [${_cp(name)}] was=$was now=${(box.evaluate().first.widget as Checkbox).value}');
    }
    final panel1 = tester.widget<CommentatorsSelectionPanel>(find.byType(CommentatorsSelectionPanel));
    _note('$_phase/BM picker selected after clicks=${[for (final c in panel1.selectedCommentators) '$c [${_cp(c)}]']}');
    tester.state<ScrollableState>(find.descendant(of: find.byType(CommentatorsSelectionPanel), matching: find.byType(Scrollable)).last).position.jumpTo(0);
    await _pumpFor(tester, const Duration(seconds: 1));
    final save = find.byTooltip('קבע כמפרשים קבועים לקטגוריה');
    _note('$_phase/BM category button=${save.evaluate().length}');
    await tester.tap(save.first);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('$_phase/BM dialog texts=${_texts().where((t) => t.contains('קטגוריה') || t.contains('נזיקין') || t.contains('מפרשים')).toList()}');
    // הקטגוריה: "סדר נזיקין" בתיבת "בחר קטגוריה" (ברירת המחדל היא "תלמוד בבלי").
    final ddValue = find.descendant(of: find.byType(Dialog), matching: find.text('תלמוד בבלי'));
    _note('$_phase/BM dropdown current value texts=${ddValue.evaluate().length}');
    if (ddValue.evaluate().isNotEmpty) {
      await tester.tap(ddValue.first, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final entry = find.text('סדר נזיקין');
    _note('$_phase/BM menu entries "סדר נזיקין"=${entry.evaluate().length}');
    if (entry.evaluate().isNotEmpty) {
      await tester.tap(entry.last, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    _note('$_phase/BM dialog shows "סדר נזיקין"=${find.descendant(of: find.byType(Dialog), matching: find.text('סדר נזיקין')).evaluate().length}');
    await tester.tap(find.text('קבע').last);
    await _pumpFor(tester, const Duration(seconds: 2));
    for (final c in cats) {
      _note('$_phase saved category "$c": has=${CategoryCommentatorsService.hasCategorySettings(c)} baseNames=${CategoryCommentatorsService.loadBaseNames(c)}');
    }
    _note('$_phase BK active category=${CategoryCommentatorsService.getActiveCategory(bookCategoriesSource(bk))} '
        'baseNames=${[for (final n in CategoryCommentatorsService.loadBaseNames(bookCategoriesSource(bk)) ?? const <String>[]) '$n [${_cp(n)}]']}');

    // 2. בבא קמא ב. — בחירת מפרשים.
    ctx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    tab = await _open(tester, ctx, bk);
    _logState(tab, '$_phase/BK opened');
    if (!await _openPicker(tester, '$_phase/BK', tab)) exit(5);
    final panel2 = tester.widget<CommentatorsSelectionPanel>(find.byType(CommentatorsSelectionPanel));
    _note('$_phase/BK picker selected=${[for (final c in panel2.selectedCommentators) '$c [${_cp(c)}]']}');
    for (final base in ['רש"י', 'תוספות', 'רשב"א', 'שיטה מקובצת']) {
      final name = '$base על בבא קמא';
      _note('$_phase/BK row "$name" [${_cp(name)}] checked=${panel2.selectedCommentators.contains(name)}');
    }
    // גוללים את הרשימה עד שורת רשב"א על בבא קמא.
    final r = await _row(tester, 'רשב"א על בבא קמא');
    _note('$_phase/BK row רשב"א found=${r.evaluate().length} rows on screen=${_rows('')}');
    await _shot(tester, '1_commentator_picker');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
