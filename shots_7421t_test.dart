// Local-only helper for the #7421 screenshots (never committed).
// Real Otzaria Linux app: commentators tab of רמב"ם הלכות יסודי התורה, hover on
// section rows of the navigation tree (very long section cut with "…", the
// longest not cut, a row near the bottom of the pane), at 1280x800 and 1024x700.
// Run: flutter test integration_test/shots_7421_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/gestures.dart' show PointerScrollEvent;

import 'package:flutter/material.dart';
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
import 'package:otzaria/tabs/models/commentators_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/commentators_tab_screen.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _bookTitle = 'טור';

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

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()} '
    '(${r.width.round()}x${r.height.round()})';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('section hover long text, Tur (#7421)', timeout: Timeout.none, (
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

    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere(
      (b) => b.title == _bookTitle,
    );
    Future<void> openAt(int index) async {
      tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
      await _pumpFor(tester, const Duration(seconds: 2));
      final source = TextBookTab(
        book: book,
        index: index,
        commentators: const [],
        splitedView: false,
      );
      tabs.add(AddTab(source));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => source.bloc.state is TextBookLoaded);
      final content = (source.bloc.state as TextBookLoaded).content;
      _note('open "${book.title}" at $index: lines=${content.length} line.len=${content[index].length}');
      await _pumpFor(tester, const Duration(seconds: 3));
      tabs.add(AddTab(CommentatorsTab(sourceTab: source)));
      await _waitUntil(
        tester,
        () => find.byType(CommentatorsTabScreen).evaluate().isNotEmpty,
      );
      await _pumpFor(tester, const Duration(seconds: 4));
    }

    final screen = find.byType(CommentatorsTabScreen);
    Finder tiles() => find.descendant(
      of: screen,
      matching: find.byType(NavTreeTile),
    );
    List<NavTreeTile> tipTiles() => [
      for (final e in tiles().evaluate())
        if ((e.widget as NavTreeTile).titleTooltip != null)
          e.widget as NavTreeTile,
    ];

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(2, 2));
    Future<void> ensureNavOpen() async {
      if (tiles().evaluate().isNotEmpty) return;
      final toggle = find.descendant(
        of: screen,
        matching: find.byType(NavPanelToggleButton),
      );
      _note('nav pane closed; toggles=${toggle.evaluate().length}');
      await tester.tap(toggle.first, kind: PointerDeviceKind.mouse);
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('nav pane opened: tiles=${tiles().evaluate().length}');
    }

    Future<void> openChapter(String name) async {
      await ensureNavOpen();
      final f = find.descendant(
        of: screen,
        matching: find.byWidgetPredicate(
          (w) => w is NavTreeTile && w.title.trim() == name,
        ),
      );
      for (var i = 0; i < 120 && f.evaluate().isEmpty; i++) {
        final list = find
            .ancestor(of: tiles().first, matching: find.byType(Scrollable))
            .evaluate()
            .first;
        final pos = (list as StatefulElement).state as ScrollableState;
        pos.position.jumpTo(
          math.min(pos.position.pixels + 400, pos.position.maxScrollExtent),
        );
        await _pumpFor(tester, const Duration(milliseconds: 400));
      }
      if (f.evaluate().isEmpty) {
        _note(
          'tile titles: ${tiles().evaluate().map((e) => (e.widget as NavTreeTile).title).toList()} '
          'screenTexts=${find.descendant(of: screen, matching: find.byType(Text)).evaluate().take(40).map((e) => (e.widget as Text).data).toList()}',
        );
        _abort('chapter tile $name not found', 5);
      }
      // Already expanded with sub rows of this chapter? Tap the body: it
      // selects the chapter and expands it (same as a user click).
      await tester.tap(f.first, kind: PointerDeviceKind.mouse);
      await _pumpFor(tester, const Duration(seconds: 3));
      _note(
        'opened $name: tiles=${tiles().evaluate().length} '
        'withTooltip=${tipTiles().length} '
        'tooltipLens=${tipTiles().map((t) => t.titleTooltip!.length).toList()}',
      );
    }

    Future<void> moveAway() async {
      await mouse.moveTo(const Offset(2, 2));
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    Future<void> hover(
      String name,
      NavTreeTile Function(List<NavTreeTile>) pick, {
      bool toBottom = false,
    }) async {
      await moveAway();
      var tile = pick(tipTiles());
      var tileFinder = find.byWidget(tile);
      if (toBottom) {
        for (var i = 0; i < 4; i++) {
          final tr = tester.getRect(tileFinder);
          final lr = tester.getRect(
            find
                .ancestor(of: tileFinder, matching: find.byType(Scrollable))
                .first,
          );
          final delta = tr.bottom - (lr.bottom - 6);
          _note('bottom scroll step $i row=${_r(tr)} list=${_r(lr)} delta=${delta.round()}');
          if (delta.abs() < 4) break;
          await mouse.moveTo(lr.center);
          await tester.sendEventToBinding(
            PointerScrollEvent(position: lr.center, scrollDelta: Offset(0, delta)),
          );
          await _pumpFor(tester, const Duration(milliseconds: 800));
          final again = tipTiles().where((t) => t.titleTooltip == tile.titleTooltip);
          if (again.isEmpty) break;
          tile = again.first;
          tileFinder = find.byWidget(tile);
        }
      }
      final view = tester.view;
      final w = view.physicalSize.width / view.devicePixelRatio;
      final h = view.physicalSize.height / view.devicePixelRatio;
      final tileRect = tester.getRect(tileFinder);
      final listRect = tester.getRect(
        find
            .ancestor(of: tileFinder, matching: find.byType(Scrollable))
            .first,
      );
      final msg = tile.titleTooltip!;
      _note(
        '$name row title="${tile.title.length > 60 ? '${tile.title.substring(0, 60)}…' : tile.title}" '
        'titleLen=${tile.title.length} tooltipLen=${msg.length} '
        'cut=${msg.endsWith('…')} tooltipLines=${'\n'.allMatches(msg).length + 1} '
        'rowRect=${_r(tileRect)} navListRect=${_r(listRect)} screen=${w.round()}x${h.round()}',
      );
      await mouse.moveTo(tileRect.center);
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      final rt = find.byWidgetPredicate(
        (wdg) => wdg is RichText && wdg.text.toPlainText() == msg,
      );
      if (rt.evaluate().isEmpty) {
        _note('$name TOOLTIP NOT SHOWN');
      } else {
        final textRect = tester.getRect(rt.first);
        final box = find.ancestor(
          of: rt.first,
          matching: find.byWidgetPredicate(
            (wdg) => wdg is Container && wdg.decoration != null,
          ),
        );
        final boxRect = box.evaluate().isEmpty
            ? textRect
            : tester.getRect(box.first);
        final screenRect = Rect.fromLTWH(0, 0, w, h);
        final visible = boxRect.intersect(screenRect);
        final overRow = boxRect.overlaps(tileRect);
        final cursor = tileRect.center;
        final overCursor = boxRect.contains(cursor);
        final area =
            math.max(0, visible.width) * math.max(0, visible.height) / (w * h);
        _note(
          '$name TOOLTIP rect=${_r(boxRect)} text=${_r(textRect)} '
          'insideScreen=${boxRect.top >= 0 && boxRect.left >= 0 && boxRect.bottom <= h && boxRect.right <= w} '
          'outTop=${(-boxRect.top).round()} outBottom=${(boxRect.bottom - h).round()} '
          'above=${boxRect.bottom <= tileRect.top} below=${boxRect.top >= tileRect.bottom} '
          'coversRow=$overRow coversCursor=$overCursor '
          'screenAreaCovered=${(area * 100).toStringAsFixed(1)}% '
          'heightOfScreen=${(boxRect.height / h * 100).toStringAsFixed(1)}%',
        );
      }
      await _shot(tester, name);
    }

    NavTreeTile cutTile(List<NavTreeTile> l) {
      final c = l.where((t) => t.titleTooltip!.endsWith('…')).toList();
      if (c.isEmpty) _abort('no cut tooltip row', 6);
      return c.first;
    }

    NavTreeTile longestTile(List<NavTreeTile> all) {
      final l = all.where((t) => !t.titleTooltip!.endsWith('…')).toList();
      if (l.isEmpty) _abort('no tooltip rows', 7);
      return l.reduce(
        (a, b) => a.titleTooltip!.length >= b.titleTooltip!.length ? a : b,
      );
    }

    NavTreeTile selectedTile(List<NavTreeTile> l) {
      final c = l.where((t) => t.isSelected).toList();
      _note('selected rows with tooltip: ${c.length} lens=${c.map((t) => t.titleTooltip!.length).toList()}');
      if (c.isEmpty) {
        _note('tiles: ${tiles().evaluate().map((e) { final t = e.widget as NavTreeTile; return '${t.title}${t.isSelected ? '[SEL]' : ''}${t.titleTooltip == null ? '' : '(tip ${t.titleTooltip!.length})'}'; }).toList()}');
        _abort('no selected tooltip row', 8);
      }
      return c.first;
    }

    for (final size in const [Size(1024, 700)]) {
      final tag = '${size.width.round()}x${size.height.round()}';
      await windowManager.setSize(size);
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 3));
      _uiCheck('window $tag');

      await openAt(633); // סימן שא, 9065 chars
      await openChapter('סימן שא');
      await hover('7421s_tur_${tag}_1_cut', cutTile);

      await openAt(1038); // סימן תקב, 1984 chars
      await openChapter('סימן תקב');
      await hover('7421s_tur_${tag}_2_longest_not_cut', longestTile);

      await openAt(633);
      await openChapter('סימן שא');
      await hover('7421s_tur_${tag}_3_bottom_row', cutTile, toBottom: true);
    }
    await moveAway();
    await mouse.removePointer();
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    exit(0);
  });
}
