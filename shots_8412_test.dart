// Local-only helper for the #8412 real-app shots (never committed).
// Real Otzaria Linux app, library v44: (1) ברכות in text view with the commentary
// pane, double click on a commentary item -> new tab; (2) ברכות in page-shape
// view, double click on a commentator column -> new tab. Logs whether the opened
// segment is selected (TextBookLoaded.selectedIndex) in the new tab.
// Run: flutter test integration_test/shots_8412_test.dart -d linux
//   --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/book_common/utils/commentary_type_filter.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/utils/view_mode_preferences.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/commentary/commentary_content.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 50));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

void _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final busy = [
    for (final e in find.byType(RichText).evaluate())
      if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
        (e.widget as RichText).text.toPlainText().trim(),
  ];
  final prog = find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note(
    '$label navRail he=$he en=$en indexingTexts=$busy progress=$prog '
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length} '
    'errorWidgets=${find.byType(ErrorWidget).evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  await _waitUntil(
    tester,
    () => File('$_dir/done_$name.txt').existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

String _tabState(TextBookTab tab) {
  final s = tab.bloc.state;
  if (s is! TextBookLoaded) return 'title="${tab.title}" state=${s.runtimeType}';
  return 'title="${tab.title}" index=${tab.index} linkSelectedLine=${tab.linkSelectedLine} '
      'selectedIndex=${s.selectedIndex} visible=${s.visibleIndices.take(4).toList()} '
      'active=${s.activeCommentators} pageShape=${s.showPageShapeView} split=${s.showSplitView} '
      'links=${s.links.length} linksLoading=${s.linksLoading} awaiting=${s.awaitingInitialLinks} '
      'linksByLine=${s.linksByLine.length} at41=${s.linksByLine[41]?.length}';
}

String _shortText(Element e, [int n = 40]) {
  final out = StringBuffer();
  void walk(RenderObject r) {
    if (out.length > n) return;
    if (r is RenderParagraph) {
      out.write(r.text.toPlainText().trim());
      out.write(' ');
      return;
    }
    r.visitChildren(walk);
  }
  final ro = e.renderObject;
  if (ro != null) walk(ro);
  final s = out.toString().replaceAll('\n', ' ');
  return s.length > n ? s.substring(0, n) : s;
}

Future<void> _doubleTapAt(WidgetTester tester, Offset p) async {
  final g = await tester.startGesture(p, kind: PointerDeviceKind.mouse);
  await g.up();
  await tester.pump(const Duration(milliseconds: 80));
  final g2 = await tester.startGesture(p, kind: PointerDeviceKind.mouse);
  await g2.up();
  await tester.pump(kDoubleTapMinTime);
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('8412 double click selects opened segment $_phase',
      timeout: Timeout.none, (tester) async {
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
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase portable=${AppPaths.isPortable} lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode}',
    );

    _note('awaiting library');
    final library = await DataRepository.instance.library;
    _note('library ok');
    final books = library.getAllBooks().whereType<TextBook>().toList();
    final book = books.firstWhere(
      (b) => b.title == 'ברכות',
      orElse: () => _abort('book ברכות not found', 4),
    );
    _note('book="${book.title}" cats=${book.heCategories}');

    Future<TextBookTab> openSource(ReaderViewKind kind, int index) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      ViewModePreferences.rememberKind(book, kind);
      openBook(ctx, book, index, '',
          explicitIndex: true, ignoreHistory: true, selectLine: true);
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await tester.pump();
      final tab = tabs.state.tabs.whereType<TextBookTab>().last;
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 6));
      _note('source ${_tabState(tab)}');
      final st = tab.bloc.state;
      if (kind == ReaderViewKind.text && st is TextBookLoaded && !st.showSplitView) {
        // the reader's "commentaries beside the text" button
        tab.bloc.add(const ToggleSplitView(true, remember: false));
        await _pumpFor(tester, const Duration(seconds: 6));
        _note('source after ToggleSplitView(true) ${_tabState(tab)}');
      }
      if (kind == ReaderViewKind.text) {
        // the app's own request to open the commentary pane (as its toolbar button)
        tab.commentaryPaneRequest.value = true;
        await _pumpFor(tester, const Duration(seconds: 6));
        _note('source pane requested: commentaryPaneOpen=${tab.commentaryPaneOpen}');
      }
      return tab;
    }

    Future<void> afterDoubleClick(String name, TextBookTab source) async {
      await _waitUntil(
        tester,
        () => tabs.state.tabs.whereType<TextBookTab>().any((t) => !identical(t, source)),
        timeout: const Duration(seconds: 20),
      );
      final opened = tabs.state.tabs.whereType<TextBookTab>().firstWhere((t) => !identical(t, source));
      await _waitUntil(tester, () => opened.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 6));
      _note('[$name] tabs=${tabs.state.tabs.map((t) => t.title).toList()} '
          'current=${tabs.state.currentTabIndex}');
      _note('[$name] opened ${_tabState(opened)}');
      final paneItems = find.byType(CommentaryContent).evaluate().map((e) {
        final l = (e.widget as CommentaryContent).link;
        return '${l.path2.split('/').last}#${l.index2}';
      }).toList();
      final pt = <String>[];
      for (final e in find.descendant(of: find.byWidgetPredicate((w) => w.runtimeType.toString() == 'TabbedCommentaryPanel'), matching: find.byType(RichText)).evaluate()) {
        final t = (e.widget as RichText).text.toPlainText().trim();
        if (t.isNotEmpty) pt.add(t.length > 30 ? t.substring(0, 30) : t);
      }
      _note('[$name] new tab commentaryPaneOpen=${opened.commentaryPaneOpen} '
          'paneItems=$paneItems paneTexts=${pt.take(12).toList()}');
      await _shot(tester, name);
    }

    Future<void> scenario1() async {
    // (1) text view with the commentary pane: double click on a commentary item.
    final src1 = await openSource(ReaderViewKind.text, 41);
    final types = <String, int>{};
    for (final e in find.byWidgetPredicate((w) => w.runtimeType.toString().contains('Comment') || w.runtimeType.toString().contains('Pane')).evaluate()) {
      types.update(e.widget.runtimeType.toString(), (v) => v + 1, ifAbsent: () => 1);
    }
    _note('[1] commentary-ish widgets: $types');
    await _pumpFor(tester, const Duration(seconds: 8));
    final paneTexts = <String>[];
    for (final e in find.descendant(of: find.byWidgetPredicate((w) => w.runtimeType.toString() == 'TabbedCommentaryPanel'), matching: find.byType(RichText)).evaluate()) {
      final t = (e.widget as RichText).text.toPlainText().trim();
      if (t.isNotEmpty) paneTexts.add(t.length > 40 ? t.substring(0, 40) : t);
    }
    _note('[1] source now ${_tabState(src1)}');
    final under = <String>{};
    for (final e in find.descendant(of: find.byWidgetPredicate((w) => w.runtimeType.toString() == 'CommentaryListBase'), matching: find.byWidgetPredicate((_) => true)).evaluate()) {
      under.add(e.widget.runtimeType.toString());
    }
    final lb = find.byWidgetPredicate((w) => w.runtimeType.toString() == 'CommentaryListBase').evaluate().first.renderObject as RenderBox?;
    _note('[1] list size=${lb?.size} types=${under.where((t) => !t.startsWith('_')).take(80).toList()}');
    {
      final st = src1.bloc.state as TextBookLoaded;
      _note('[1] diag chipKeys=${CommentaryTypeFilter.chipKeysForCommentators(links: st.links, selectedCommentators: st.activeCommentators)} '
          'line41=${(st.linksByLine[41] ?? const []).map((l) => '${l.path2.split('/').last}:${l.connectionType}').toList()}');
    }
    _note('[1] pane texts: ${paneTexts.take(20).toList()}');
    if (find.byType(CommentaryContent).evaluate().isEmpty) {
      _note('[1] side pane empty -> commentaries below the text (ToggleSplitView(false))');
      src1.bloc.add(const ToggleSplitView(false, remember: false));
      await _pumpFor(tester, const Duration(seconds: 8));
      _note('[1] source now ${_tabState(src1)}');
    }
    final items = find.byType(CommentaryContent).evaluate().toList();
    _note('[1] CommentaryContent on screen: ${items.length} '
        '${items.take(6).map((e) => (e.widget as CommentaryContent).link.path2.split('/').last).toList()}');
    Element? target;
    for (final e in items) {
      final box = e.renderObject;
      if (box is RenderBox && box.hasSize && box.size.height > 20) {
        final t = (e.widget as CommentaryContent).link.path2;
        if (t.contains('רש')) {
          target = e;
          break;
        }
        target ??= e;
      }
    }
    if (target == null) { _note('[1] SKIP: no commentary item'); return; }
    final link = (target.widget as CommentaryContent).link;
    _note('[1] double click on "${link.path2.split('/').last}" index2=${link.index2} text="${_shortText(target)}"');
    final box1 = target.renderObject! as RenderBox;
    await _doubleTapAt(tester, box1.localToGlobal(box1.size.center(Offset.zero)));
    await afterDoubleClick('1_commentary_pane_dblclick', src1);

    }
    await scenario1();

    // (2) page-shape view: double click on a commentator column.
    final src2 = await openSource(ReaderViewKind.columns, 41);
    final cols = find
        .byWidgetPredicate((w) => w is SimpleTextViewer && !w.isMainText && w.bookTitle != null)
        .evaluate()
        .toList();
    _note('[2] commentator columns: ${cols.map((e) => (e.widget as SimpleTextViewer).bookTitle).toList()}');
    if (cols.isEmpty) _abort('no page-shape commentator column', 6);
    Element col = cols.first;
    for (final e in cols) {
      if (((e.widget as SimpleTextViewer).bookTitle ?? '').contains('רש')) col = e;
    }
    final colBox = col.renderObject! as RenderBox;
    final top = colBox.localToGlobal(Offset.zero);
    Offset? at;
    String head = '';
    void walk(RenderObject r) {
      if (at != null) return;
      if (r is RenderParagraph && r.attached && r.hasSize) {
        final p = r.localToGlobal(r.size.center(Offset.zero));
        if (r.text.toPlainText().trim().length > 20 &&
            p.dy > top.dy + 10 && p.dy < top.dy + colBox.size.height - 10) {
          at = p;
          head = r.text.toPlainText().trim();
          head = head.length > 30 ? head.substring(0, 30) : head;
        }
        return;
      }
      r.visitChildren(walk);
    }
    walk(colBox);
    if (at == null) _abort('no paragraph in commentator column', 7);
    _note('[2] double click in column "${(col.widget as SimpleTextViewer).bookTitle}" at $at text="$head"');
    await _doubleTapAt(tester, at!);
    await afterDoubleClick('2_page_shape_dblclick', src2);

    ViewModePreferences.rememberKind(book, ReaderViewKind.text);
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
