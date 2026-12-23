// Local-only helper for the #8088 screenshots (never committed).
// Real Otzaria Linux app: commentators tab of רמב"ם הלכות יסודי התורה, hover on
// section rows of the navigation tree (very long section cut with "…", the
// longest not cut, a row near the bottom of the pane), at 1280x800 and 1024x700.
// Run: flutter test integration_test/shots_7421_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';
import 'dart:ui';


import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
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
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _bookTitle = 'כלי יקר על נביאים';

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


void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('toc levels menu wording (#8088)', timeout: Timeout.none, (
    tester,
  ) async {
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
    await Settings.setValue<String>(
      SettingsRepository.keySettingsLanguage,
      'he',
    );
    final libPath = await AppPaths.getLibraryPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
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
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} '
      'platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode}',
    );
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs at start: ${tabs.state.tabs.length}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));

    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == _bookTitle,
    );
    final source = TextBookTab(
      book: book,
      index: 0,
      openLeftPane: true,
      splitedView: false,
    );
    tabs.add(AddTab(source));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => source.bloc.state is TextBookLoaded);
    final loaded = source.bloc.state as TextBookLoaded;
    _note(
      'book "${book.title}" lines=${loaded.content.length} '
      'tocRoots=${loaded.tableOfContents.length} '
      'showLeftPane=${loaded.showLeftPane}',
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    _uiCheck('book open');

    void visibleLevels(String label) {
      final tiles = find.byType(NavTreeTile).evaluate().map(
        (e) => e.widget as NavTreeTile,
      );
      final byLevel = <int, int>{};
      for (final t in tiles) {
        byLevel[t.level] = (byLevel[t.level] ?? 0) + 1;
      }
      _note(
        '$label visible tiles by level=$byLevel '
        'first=${tiles.take(6).map((t) => '${t.level}:${t.title}').toList()}',
      );
    }

    Future<void> openMenu(String tooltip, String label) async {
      final btn = find.byTooltip(tooltip);
      _note('$label menu buttons=${btn.evaluate().length}');
      if (btn.evaluate().isEmpty) _abort('menu button "$tooltip" not found', 4);
      await tester.tap(btn.first);
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      final texts = [
        for (final e in find.byType(Text).evaluate())
          if ((e.widget as Text).data case final d?)
            if (RegExp(r'רמ|כווץ|הרחב|פתיחה|level|Collapse|Expand|Auto|Show')
                .hasMatch(d))
              d,
      ];
      _note('$label menu texts=$texts');
      for (final t in texts) {
        final f = find.text(t);
        if (f.evaluate().isEmpty) continue;
        final r = tester.getRect(f.last);
        final rt = tester.renderObject<RenderParagraph>(
          find.descendant(of: f.last, matching: find.byType(RichText)).first,
        );
        _note(
          '$label item "$t" rect=${r.width.round()}x${r.height.round()} '
          'overflow=${rt.didExceedMaxLines}',
        );
      }
    }

    visibleLevels('initial');
    await openMenu('הרחבה וכיווץ של הכותרות', 'he');
    await _shot(tester, '8088_he_menu');

    final two = [
      'הצג שתי רמות של כותרות',
      'הצג עד רמה 2',
    ].firstWhere((t) => find.text(t).evaluate().isNotEmpty, orElse: () => '');
    _note('choose "$two"');
    if (two.isEmpty) _abort('level-2 entry not found', 5);
    await tester.tap(find.text(two).last);
    await _pumpFor(tester, const Duration(seconds: 2));
    visibleLevels('after "$two"');
    await _shot(tester, '8088_he_tree_two_levels');

    settings.add(const UpdateSettingsLanguageCode('en'));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('settingsLanguage=${settings.state.settingsLanguageCode}');
    await openMenu('Expand and collapse headings', 'en');
    await _shot(tester, '8088_en_menu');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 1));

    settings.add(const UpdateSettingsLanguageCode('he'));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
