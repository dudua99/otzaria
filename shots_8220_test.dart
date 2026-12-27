// Local-only helper for the 8220b screenshots (never committed).
// Real Otzaria Linux app with library v44. MODE=seed writes a saved window
// session (the app's own TabsRepository.importRaw, as a restored backup does)
// with two text tabs saved by an older version, then exits. MODE=shot starts
// the app normally: the tabs are restored from that session at startup by
// TabsBloc -> TabsRepository.loadTabs -> OpenedTab.fromJson.
//  tab 0: TextBook id 1984 'חידושי רמב"ן על בבא בתרא' (title before v43), line 416
//  tab 1: an official TextBook title that does not exist in the library.

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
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
import 'package:otzaria/tabs/tabs_repository.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _mode = String.fromEnvironment('MODE');
const _phase = String.fromEnvironment('PHASE');

const _oldTitle = 'חידושי רמב"ן על בבא בתרא';
const _missingTitle = 'חידושי רבינו פלוני על בבא בתרא';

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
    await tester.pump(const Duration(milliseconds: 50));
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
    await tester.pump(const Duration(milliseconds: 100));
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
  final prog =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note(
    '$label navRail he=$he en=$en '
    'hebrewUi=${he.values.where((c) => c > 0).length >= 5 && !en.values.any((c) => c > 0)} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=${find.byType(SnackBar).evaluate().length} '
    'dialogs=${find.byType(Dialog).evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  _uiCheck('pre-shot $name');
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${(view.physicalSize.width / view.devicePixelRatio).round()}x'
    '${(view.physicalSize.height / view.devicePixelRatio).round()} '
    'dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

Map<String, dynamic> _savedTab(TextBook book, int index) => {
  'type': 'TextBookTab',
  'title': book.title,
  'book': book.toJson(),
  'initalIndex': index,
  'commentators': <String>[],
  'splitedView': false,
};

void _logTab(String label, TextBookTab tab) {
  final s = tab.bloc.state;
  final extra = switch (s) {
    TextBookLoaded() =>
      'lines=${s.content.length} visible=${s.visibleIndices.take(3).toList()} '
          'currentTitle="${s.currentTitle}" '
          'firstVisibleLine="${s.content.isEmpty ? '' : s.content[s.visibleIndices.isEmpty ? 0 : s.visibleIndices.first].replaceAll(RegExp(r'<[^>]*>'), '').trim().characters.take(60)}"',
    TextBookError() => 'message="${s.message}"',
    _ => '',
  };
  _note(
    '[$label] tab.title="${tab.title}" book.id=${tab.book.id} '
    'book.title="${tab.book.title}" state=${s.runtimeType} $extra',
  );
  final texts = <String>[];
  for (final t in const [
    'הספר לא נמצא במסד הנתונים',
    'טעינה נכשלה',
    'טוען את הספר',
  ]) {
    texts.add('"$t"=${find.textContaining(t).evaluate().length}');
  }
  _note('[$label] onScreen ${texts.join(' ')}');
  for (final e in find.textContaining('הספר לא נמצא').evaluate()) {
    final w = e.widget;
    final shown = w is Text ? (w.data ?? w.textSpan?.toPlainText()) : w is RichText ? w.text.toPlainText() : '$w';
    _note('[$label] error text widget: "$shown"');
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('saved tab of a renamed book (8220)', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    _note('mode=$_mode phase=$_phase');
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    final libPath = await AppPaths.getLibraryPath();
    final home = Platform.environment['HOME'];
    final expected = '$home/.local/share/otzaria/books';
    _note('lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();

    if (_mode == 'seed') {
      await _pumpFor(tester, const Duration(seconds: 5));
      final session = {
        'tabs': [
          _savedTab(TextBook(id: 1984, title: _oldTitle, categoryId: 314), 416),
          _savedTab(TextBook(title: _missingTitle, categoryId: 314), 0),
        ],
        'currentTab': 0,
      };
      await TabsRepository().importRaw(session);
      final back = await TabsRepository().exportRaw();
      _note('seeded session: $back');
      File('$_dir/finished.txt').writeAsStringSync('ok');
      await _pumpFor(tester, const Duration(seconds: 2));
      exit(0);
    }

    final restored = [for (final t in tabs.state.tabs) t.runtimeType.toString()];
    _note('restored tabs at startup: $restored current=${tabs.state.currentTabIndex}');
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} '
      'platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode}',
    );

    final textTabs = tabs.state.tabs.whereType<TextBookTab>().toList();
    if (textTabs.length != 2) _abort('expected 2 restored text tabs, got $restored', 4);
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));

    for (final (i, name) in [(0, '1984'), (1, 'missing')]) {
      final tab = textTabs[i];
      tabs.add(SetCurrentTab(tabs.state.tabs.indexOf(tab)));
      await _pumpFor(tester, const Duration(seconds: 1));
      final settled = await _waitUntil(
        tester,
        () =>
            tab.bloc.state is TextBookLoaded || tab.bloc.state is TextBookError,
        timeout: const Duration(seconds: 60),
        throwOnTimeout: false,
      );
      await _pumpFor(tester, const Duration(seconds: 5));
      _note('[${_phase}_$name] settled=$settled');
      _logTab('${_phase}_$name', tab);
      await _shot(tester, '${_phase}_$name');
    }

    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
