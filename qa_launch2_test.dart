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
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:flutter/gestures.dart';
import 'package:otzaria/data/repository/data_repository.dart';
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

  testWidgets('QA btn-launch2 title bar settings click', timeout: Timeout.none, (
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



    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().where((b) => b.title == 'בראשית' && !b.isUserBook).first;
    final tab = TextBookTab(book: book, index: 0);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 8));
    final btn = find.byTooltip('הגדרות תצוגת הספרים');
    await _waitUntil(tester, () => btn.evaluate().isNotEmpty, timeout: const Duration(seconds: 30));
    final r = tester.getRect(btn.first);
    _note('[$phase] button rect=$r count=${btn.evaluate().length}');
    int dialogs() => (find.byType(CustomTitleBar).evaluate().first.widget as CustomTitleBar).isReadingSettingsPanelOpen ? 1 : 0;
    final downs = <String>[];
    GestureBinding.instance.pointerRouter.addGlobalRoute((e) {
      if (e is PointerDownEvent) downs.add('${e.position.dx.round()},${e.position.dy.round()}');
    });
    String takeDowns() { final s = downs.join(' '); downs.clear(); return s; }
    Future<void> closeAll() async {
      for (var i = 0; i < 4 && dialogs() > 0; i++) {
        await _x(['key', 'Escape']);
        await _pumpFor(tester, const Duration(milliseconds: 900));
      }
      if (dialogs() > 0) _note('closeAll: dialogs still open=${dialogs()}');
      _uiCheck('after closeAll');
      if (await windowManager.isMaximized()) {
        await windowManager.unmaximize();
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      await windowManager.setSize(const Size(1280, 800));
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 1));
    }

    // 1. single clicks: time from the X click to the dialog in the tree
    final single = <int>[];
    for (var k = 0; k < 7; k++) {
      await _xMove(tester, r.center);
      if (dialogs() > 0) _note('dialog already open before click $k');
      final sw = Stopwatch()..start();
      await _x(['click', '1']);
      while (dialogs() == 0 && sw.elapsedMilliseconds < 3000) {
        await tester.pump(const Duration(milliseconds: 5));
      }
      final ms = sw.elapsedMilliseconds;
      single.add(ms);
      await _pumpFor(tester, const Duration(milliseconds: 800));
      _note('[$phase] single click $k: dialog after $ms ms dialogs=${dialogs()} maximized=${await windowManager.isMaximized()} downs=[${takeDowns()}]');
      await closeAll();
    }
    single.sort();
    _note('[$phase] single click median=${single[3]} ms all=$single');

    // 2. quick double clicks on the button (100 ms between clicks, like a real double click)
    for (final delay in [80, 150, 250]) {
      await closeAll();
      await _xMove(tester, r.center);
      await _x(['click', '--repeat', '2', '--delay', '$delay', '1']);
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      _note('[$phase] double click on button (delay $delay ms): dialogs=${dialogs()} maximized=${await windowManager.isMaximized()} downs=[${takeDowns()}]');
      await closeAll();
    }

    // 3. double click on the 4px padding beside the button (drag area)
    for (final dx in [r.left - 2, r.right + 2]) {
      await closeAll();
      final p = Offset(dx, r.center.dy);
      await _xMove(tester, p);
      await _x(['click', '--repeat', '2', '--delay', '80', '1']);
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      _note('[$phase] double click beside button at $p: dialogs=${dialogs()} maximized=${await windowManager.isMaximized()} downs=[${takeDowns()}]');
    }
    await closeAll();
    // 4. click while the dialog is open: second click on the button after it opened
    await _xMove(tester, r.center);
    await _x(['click', '1']);
    await _pumpFor(tester, const Duration(milliseconds: 1200));
    final d1 = dialogs();
    await _x(['click', '1']);
    await _pumpFor(tester, const Duration(milliseconds: 1200));
    _note('[$phase] click, wait 1.2 s, click again: dialogs after first=$d1 after second=${dialogs()} maximized=${await windowManager.isMaximized()} downs=[${takeDowns()}]');
    await closeAll();
    _uiCheck('[$phase] end');
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
