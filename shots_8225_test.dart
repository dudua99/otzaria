// Local-only helper for the #8225 screenshots (never committed).
// Real Otzaria Linux app: a PDF with a nested outline (3 levels), the
// navigation pane open; BEFORE: header has only the search toggle; AFTER: the
// collapse-all button, its tooltip, and the tree after a real click on it.
// Run: flutter test integration_test/shots_8225_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/pdf_book/view/pdf_outlines_screen.dart';
import 'package:otzaria/widgets/navigation/nav_tree_collapse_all_button.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _pdfPath = '/root/w/pdf/outline8225.pdf';
const _pdfTitle = 'בדיקת תוכן עניינים מקונן';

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



Offset? _winOrigin;
Future<void> _x(List<String> args) async {
  final r = await Process.run('xdotool', args);
  if (r.exitCode != 0) _note('xdotool $args -> ${r.exitCode} ${r.stderr}');
}

Future<Offset> _origin() async {
  if (_winOrigin != null) return _winOrigin!;
  final r = await Process.run('bash', [
    '-c',
    'for w in \$(xdotool search --onlyvisible --classname otzaria); do '
        'xwininfo -id \$w | grep -E "Absolute|Width|Height" | tr "\\n" " "; echo; done',
  ]);
  final out = r.stdout as String;
  _note('xwininfo: ${out.replaceAll(RegExp(r'\s+'), ' ')}');
  // The largest window is the app's client area.
  var best = 0;
  var x = 0, y = 0;
  for (final line in out.split('\n')) {
    final ax = RegExp(r'Absolute upper-left X:\s+(-?\d+)').firstMatch(line);
    final ay = RegExp(r'Absolute upper-left Y:\s+(-?\d+)').firstMatch(line);
    final w = RegExp(r'Width:\s+(\d+)').firstMatch(line);
    final h = RegExp(r'Height:\s+(\d+)').firstMatch(line);
    if (ax == null || ay == null || w == null || h == null) continue;
    final area = int.parse(w.group(1)!) * int.parse(h.group(1)!);
    if (area > best) {
      best = area;
      x = int.parse(ax.group(1)!);
      y = int.parse(ay.group(1)!);
    }
  }
  _note('window origin x=$x y=$y');
  return _winOrigin = Offset(x.toDouble(), y.toDouble());
}

Future<void> _xMove(WidgetTester tester, Offset p) async {
  final o = await _origin();
  await _x(['mousemove', '${(o.dx + p.dx).round()}', '${(o.dy + p.dy).round()}']);
  await _pumpFor(tester, const Duration(milliseconds: 250));
}

Future<void> _xClick(WidgetTester tester, Offset p, {int button = 1}) async {
  await _xMove(tester, p);
  await _x(['click', '$button']);
  await _pumpFor(tester, const Duration(milliseconds: 400));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('PDF outline collapse all (#8225)', timeout: Timeout.none, (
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

    final phase = const String.fromEnvironment('PHASE');
    _note('phase=$phase');


    if (!File(_pdfPath).existsSync()) _abort('pdf missing', 4);
    final book = PdfBook(title: _pdfTitle, path: _pdfPath);
    final tab = PdfBookTab(book: book, pageNumber: 1, openLeftPane: true);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final outlineView = find.byType(OutlineView);
    await _waitUntil(
      tester,
      () =>
          outlineView.evaluate().isNotEmpty &&
          find
              .descendant(of: outlineView, matching: find.text('מסכת ראשונה'))
              .evaluate()
              .isNotEmpty,
      timeout: const Duration(minutes: 2),
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('tab open: title="${tab.title}" showLeftPane=${tab.showLeftPane.value} '
        'outline roots=${tab.outline.value?.map((n) => n.title).toList()} '
        'outlineViews=${outlineView.evaluate().length}');

    List<String> rowsText() => [
      for (final e in find
          .descendant(of: outlineView.first, matching: find.byType(Text))
          .evaluate())
        if ((e.widget as Text).data != null) (e.widget as Text).data!,
    ];
    List<String> headerTooltips() => [
      for (final e in find
          .descendant(of: outlineView.first, matching: find.byType(Tooltip))
          .evaluate())
        if ((e.widget as Tooltip).message != null &&
            tester.getRect(find.byElementPredicate((x) => x == e)).top <
                tester.getRect(outlineView.first).top + 60)
          (e.widget as Tooltip).message!,
    ];
    void state(String label) {
      final rows = rowsText();
      final btn = find.descendant(
        of: outlineView.first,
        matching: find.byType(NavTreeCollapseAllButton),
      );
      _note('[$label] outlineRect=${tester.getRect(outlineView.first)} '
          'collapseAllButtons=${btn.evaluate().length}'
          '${btn.evaluate().isEmpty ? '' : ' isCollapsed=${(btn.evaluate().first.widget as NavTreeCollapseAllButton).isCollapsed} rect=${tester.getRect(btn.first)}'} '
          'headerTooltips=${headerTooltips()} '
          'visibleTexts(${rows.length})=$rows '
          'tooltipOverlayKollapse=${find.text('כווץ הכל').evaluate().length} '
          'tooltipOverlayExpand=${find.text('הרחב הכל').evaluate().length}');
    }

    state('${phase}_outline');
    await _shot(tester, '${phase}_outline');

    if (phase == 'after') {
      final btn = find.descendant(
        of: outlineView.first,
        matching: find.byType(NavTreeCollapseAllButton),
      );
      if (btn.evaluate().isEmpty) _abort('no collapse-all button in after', 6);
      final c = tester.getCenter(btn.first);
      await _xMove(tester, c + const Offset(0, 8));
      await _xMove(tester, c);
      await _pumpFor(tester, const Duration(seconds: 2));
      state('after_tooltip');
      await _shot(tester, 'after_tooltip');
      await _xClick(tester, c);
      await _xMove(tester, c + const Offset(0, 200));
      await _pumpFor(tester, const Duration(seconds: 2));
      state('after_collapsed');
      await _xMove(tester, c);
      await _pumpFor(tester, const Duration(seconds: 2));
      state('after_collapsed_tooltip');
      await _shot(tester, 'after_collapsed');
      await _xClick(tester, c);
      await _xMove(tester, c + const Offset(0, 200));
      await _pumpFor(tester, const Duration(seconds: 2));
      state('after_expanded');
      await _shot(tester, 'after_expanded');
    }
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
