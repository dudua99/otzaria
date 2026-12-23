// Local-only harness for QA 8051r (never committed).
// Real X keyboard events through xdotool into the running Linux app.
// Run: flutter test integration_test/focus_8051_test.dart -d linux
//   --dart-define=OUT_DIR=<dir> --dart-define=ROUTE=<AB|C|D|setup>
//   --dart-define=QA_LOAD_DELAY_MS=<ms> --dart-define=BOOK=<title> --dart-define=REPS=<n>

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('OUT_DIR');
const _route = String.fromEnvironment('ROUTE');
const _bookTitle = String.fromEnvironment('BOOK', defaultValue: 'בראשית');
const _otherTitle = String.fromEnvironment(
  'OTHER',
  defaultValue: 'שמות',
);
const _reps = int.fromEnvironment('REPS', defaultValue: 3);
const _delay = int.fromEnvironment('QA_LOAD_DELAY_MS');
final _t0 = DateTime.now();

void _note(String s) {
  final ms = DateTime.now().difference(_t0).inMilliseconds;
  final line = '[8051r] +${ms}ms $s';
  // ignore: avoid_print
  print(line);
  File('$_out/log.txt').writeAsStringSync('$line\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 20));
  }
  return true;
}

String? _wid;

/// Real X input: xdotool sends key events to the focused X window (the app).
Future<void> _x(String args) async {
  _wid ??= ((await Process.run('bash', [
    '-c',
    'xdotool search --sync --onlyvisible --pid $pid | head -1',
  ])).stdout as String).trim();
  final r = await Process.run('bash', [
    '-c',
    'xdotool windowactivate --sync $_wid >/dev/null 2>&1; xdotool $args',
  ]);
  if (r.exitCode != 0) _note('xdotool $args exit=${r.exitCode} ${r.stderr}');
}

TabsBloc _tabs(WidgetTester tester) =>
    tester.element(find.byType(App)).read<TabsBloc>();

String _tabsDesc(WidgetTester tester) {
  final s = _tabs(tester).state;
  return [
    for (var i = 0; i < s.tabs.length; i++)
      '${i == s.currentTabIndex ? '*' : ''}${s.tabs[i].title}'
          '(${s.tabs[i] is TextBookTab ? (s.tabs[i] as TextBookTab).blocState.runtimeType : s.tabs[i].runtimeType})',
  ].join(', ');
}

bool _currentLoaded(WidgetTester tester) {
  final s = _tabs(tester).state;
  if (s.tabs.isEmpty) return false;
  final t = s.tabs[s.currentTabIndex];
  return t is TextBookTab && t.blocState is TextBookLoaded;
}

Finder _dialog(String kind) =>
    kind == 'search' ? find.byType(SearchDialog) : find.byType(FindRefDialog);

String _fieldText(String kind) {
  final f = find.descendant(
    of: _dialog(kind),
    matching: find.byType(EditableText),
  );
  if (f.evaluate().isEmpty) return '<no field>';
  return [
    for (final e in f.evaluate()) (e.widget as EditableText).controller.text,
  ].join('|');
}

String _focusDesc() {
  final node = FocusManager.instance.primaryFocus;
  final ctx = node?.context;
  if (ctx == null) return 'none';
  final chain = <String>[];
  ctx.visitAncestorElements((e) {
    final n = e.widget.runtimeType.toString();
    if (n.startsWith('_') ||
        n.contains('Focus') ||
        n.contains('Inherited') ||
        n.contains('Provider') ||
        n.contains('Builder') ||
        n.contains('Semantics') ||
        n.contains('Padding') ||
        n.contains('Listener') ||
        n.contains('Actions') ||
        n.contains('Shortcuts') ||
        n.contains('Notification')) {
      return true;
    }
    if (chain.isEmpty || chain.last != n) chain.add(n);
    return chain.length < 6;
  });
  final inFind = ctx.findAncestorWidgetOfExactType<FindRefDialog>() != null;
  final inSearch = ctx.findAncestorWidgetOfExactType<SearchDialog>() != null;
  final editable = ctx.widget is EditableText ||
      ctx.findAncestorWidgetOfExactType<EditableText>() != null;
  return 'label="${node!.debugLabel}" inFindRef=$inFind inSearch=$inSearch '
      'editable=$editable chain=${chain.join('<')}';
}

Future<Book> _book(String title) async {
  final library = await DataRepository.instance.library;
  return library.getAllBooks().firstWhere(
    (b) => b.title == title && b is TextBook,
  );
}

/// One measured attempt: dialog opened by a real shortcut while the current
/// tab is (expected to be) still loading.
Future<void> _attempt(WidgetTester tester, String tag, String kind) async {
  final key = kind == 'search' ? 'ctrl+shift+f' : 'ctrl+o';
  _note('$tag before $key: loaded=${_currentLoaded(tester)} tabs=[${_tabsDesc(tester)}]');
  await _x('key $key');
  final opened = await _waitUntil(
    tester,
    () => find
        .descendant(of: _dialog(kind), matching: find.byType(EditableText))
        .evaluate()
        .isNotEmpty,
    timeout: const Duration(seconds: 10),
  );
  await _pumpFor(tester, const Duration(milliseconds: 150));
  if (!opened) {
    final texts = [
      for (final e in find
          .descendant(of: find.byType(Dialog), matching: find.byType(Text))
          .evaluate()
          .take(12))
        (e.widget as Text).data,
    ];
    _note('$tag no field in dialog; dialogs=${find.byType(Dialog).evaluate().length} '
        'kindDialog=${_dialog(kind).evaluate().length} texts=$texts');
  }
  _note('$tag dialog=$opened loadedAtTyping=${_currentLoaded(tester)} '
      'focus: ${_focusDesc()}');
  await _x('type --delay 60 123');
  await _pumpFor(tester, const Duration(milliseconds: 300));
  _note('$tag after 123: field="${_fieldText(kind)}" loaded=${_currentLoaded(tester)} focus: ${_focusDesc()}');
  final loaded = await _waitUntil(
    tester,
    () => _currentLoaded(tester),
    timeout: const Duration(seconds: 60),
  );
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  _note('$tag book loaded=$loaded; focus after load: ${_focusDesc()}');
  await _x('type --delay 60 456');
  await _pumpFor(tester, const Duration(milliseconds: 500));
  final text = _fieldText(kind);
  final still = _dialog(kind).evaluate().isNotEmpty;
  _note('$tag RESULT field="$text" dialogOpen=$still '
      'focus: ${_focusDesc()} => ${text.contains('123456') ? 'KEPT' : 'LOST'}');
  // Close the dialog and check that the book gets the keyboard back.
  await _x('key Escape');
  await _pumpFor(tester, const Duration(milliseconds: 800));
  if (_dialog(kind).evaluate().isNotEmpty) {
    await _x('key Escape');
    await _pumpFor(tester, const Duration(milliseconds: 800));
  }
  final stuck = _dialog(kind).evaluate().isNotEmpty;
  _note('$tag after Escape: dialogOpen=$stuck focus: ${_focusDesc()}');
  if (stuck) {
    // Escape did not reach the dialog: close it by code for the next attempt.
    Navigator.of(_dialog(kind).evaluate().first).pop();
    await _pumpFor(tester, const Duration(milliseconds: 800));
    _note('$tag closed by code (Escape did not close it); focus: ${_focusDesc()}');
  }
}

Future<void> _afterCloseBookKeys(WidgetTester tester, String tag) async {
  await _x('key Down');
  await _pumpFor(tester, const Duration(milliseconds: 400));
  _note('$tag after Down: focus: ${_focusDesc()}');
  await _x('key ctrl+f');
  await _pumpFor(tester, const Duration(milliseconds: 1000));
  _note('$tag after Ctrl+F: focus: ${_focusDesc()}');
  await _x('key Escape');
  await _pumpFor(tester, const Duration(milliseconds: 600));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('8051r real keyboard focus', timeout: Timeout.none,
      (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString().split('\n').first}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    _note('route=$_route delay=$_delay book=$_bookTitle reps=$_reps');
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    _note('App up; tabs=[${_tabsDesc(tester)}]');
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path $libPath');
      exit(3);
    }

    if (_route == 'C') {
      // The app starts with a saved last tab: Ctrl+O at once.
      await _waitUntil(
        tester,
        () => _tabs(tester).state.tabs.isNotEmpty,
        timeout: const Duration(seconds: 60),
      );
      await _pumpFor(tester, const Duration(milliseconds: 300));
      await _attempt(tester, 'C', 'findref');
      await _afterCloseBookKeys(tester, 'C');
      _note('finished');
      return;
    }

    if (_route == 'D') {
      // Wait for the active restored tab, then switch to the other saved tab
      // (never shown yet in this run) and press Ctrl+O at once.
      await _waitUntil(
        tester,
        () => _currentLoaded(tester),
        timeout: const Duration(seconds: 90),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('D restored: tabs=[${_tabsDesc(tester)}] focus: ${_focusDesc()}');
      // Same event as a click on the other tab in the tab bar.
      final st = _tabs(tester).state;
      final other = st.tabs.indexWhere((t) =>
          t is TextBookTab && t.blocState is! TextBookLoaded);
      const viaKey = bool.fromEnvironment('D_KEY');
      _note('D switching to tab $other via ${viaKey ? 'Ctrl+Tab' : 'tab-bar event'}');
      if (viaKey) {
        await _x('key ctrl+Tab');
        final ok = await _waitUntil(
          tester,
          () => _tabs(tester).state.currentTabIndex == other,
          timeout: const Duration(milliseconds: 800),
        );
        if (!ok) {
          _note('D INVALID: Ctrl+Tab did not switch');
          _note('finished');
          return;
        }
      } else {
        _tabs(tester).add(SetCurrentTab(other));
        await tester.pump();
      }
      await _attempt(tester, 'D', 'findref');
      await _afterCloseBookKeys(tester, 'D');
      _note('finished');
      return;
    }

    // Routes A/B and setup start from no open tabs.
    await _pumpFor(tester, const Duration(seconds: 8));
    for (var i = 0; i < 3; i++) {
      await _x('key Escape');
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    await windowManager.setSize(const Size(1280, 900));
    await windowManager.setPosition(Offset.zero);
    _tabs(tester).add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    final rail = [
      for (final l in ['ספרייה', 'איתור', 'חיפוש'])
        '$l=${find.text(l).evaluate().length}',
    ];
    _note('rail labels $rail focus: ${_focusDesc()}');
    final ctx = tester.element(find.byType(App));
    final book = await _book(_bookTitle);

    if (_route == 'setup') {
      // Leave two saved tabs for C and D: other (inactive), book (active).
      final other = await _book(_otherTitle);
      // ignore: use_build_context_synchronously
      openBook(ctx, other, 0, '');
      await _waitUntil(tester, () => _currentLoaded(tester));
      // ignore: use_build_context_synchronously
      openBook(ctx, book, 0, '');
      await _waitUntil(tester, () => _currentLoaded(tester));
      await _pumpFor(tester, const Duration(seconds: 4));
      _note('setup tabs=[${_tabsDesc(tester)}]');
      _note('finished');
      return;
    }

    if (_route == 'N') {
      // No dialog: the book must still take the keyboard after it loads.
      for (var r = 1; r <= _reps; r++) {
        _tabs(tester).add(CloseAllTabs());
        await _pumpFor(tester, const Duration(seconds: 1));
        // ignore: use_build_context_synchronously
        bookOpenCoordinatorOf(ctx, fromLibrary: true).openBook(book, 0, '');
        await _waitUntil(tester, () => _currentLoaded(tester));
        await _pumpFor(tester, const Duration(milliseconds: 1500));
        final inReader = _focusDesc();
        _note('N$r after load (no dialog): focus: $inReader => '
            '${inReader.contains('ProgressiveScroll') || inReader.contains('TextBookBloc') ? 'READER' : 'NOT-READER'}');
        await _afterCloseBookKeys(tester, 'N$r');
      }
      _note('finished');
      return;
    }
    for (final kind in const String.fromEnvironment('KINDS', defaultValue: 'findref,search').split(',')) {
      for (var r = 1; r <= _reps; r++) {
        final tag = '${kind == 'search' ? 'B' : 'A'}$r';
        _tabs(tester).add(CloseAllTabs());
        await _pumpFor(tester, const Duration(seconds: 1));
        // Same call the library uses when a book is chosen there.
        // ignore: use_build_context_synchronously
        bookOpenCoordinatorOf(ctx, fromLibrary: true).openBook(book, 0, '');
        await _attempt(tester, tag, kind);
        await _afterCloseBookKeys(tester, tag);
      }
    }
    _note('finished');
  });
}
