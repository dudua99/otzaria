// Local-only helper for the 8305b screenshots (never committed).
// Real Otzaria Linux app: a personal books folder with two .txt books and their
// '<name>.כותרות.csv' sidecars (one without a מבנה column, one with מבנה 'כותרות'
// written explicitly); the csv files are rewritten in every phase so the
// sidecar sync imports them again with the code of that phase;
// each book opened in the reader with the left pane on the 'כותרות' tab.

import 'dart:io';
import 'dart:ui';


import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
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
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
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
import 'package:otzaria/widgets/navigation/nav_tree_collapse_all_button.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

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


const _unnamedTitle = 'ספר בדיקה בלי מבנה';
const _namedTitle = 'ספר בדיקה מבנה כותרות';
final _bookLines = [
  'פתיחה לספר הבדיקה',
  'חלק ראשון',
  'פרק א של החלק הראשון',
  'סעיף א: טקסט לדוגמה בסעיף הראשון',
  'סעיף ב: טקסט לדוגמה בסעיף השני',
  'פרק ב של החלק הראשון',
  'סעיף א: טקסט לדוגמה',
  'חלק שני',
  'פרק א של החלק השני',
  'סעיף א: טקסט לדוגמה',
  'פרק ב של החלק השני',
  'סעיף א: טקסט לדוגמה',
  'סיום הספר',
];
const _unnamedCsv = 'רמה,כותרת,שורה\n'
    '1,חלק ראשון,2\n'
    '2,פרק א,3\n'
    '3,סעיף א,4\n'
    '3,סעיף ב,5\n'
    '2,פרק ב,6\n'
    '3,סעיף א,7\n'
    '1,חלק שני,8\n'
    '2,פרק א,9\n'
    '3,סעיף א,10\n'
    '2,פרק ב,11\n'
    '3,סעיף א,12\n';
const _namedCsv = 'מבנה,רמה,כותרת,שורה\n'
    'כותרות,1,חלק ראשון,2\n'
    'כותרות,2,פרק א,3\n'
    'כותרות,2,פרק ב,6\n'
    'כותרות,1,חלק שני,8\n'
    'כותרות,2,פרק א,9\n'
    'כותרות,2,פרק ב,11\n';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('explicit structure named כותרות (8305b)',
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
    final folders = ctx.read<CustomFoldersBloc>();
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

    // The personal books folder, exactly as a user keeps it: the book file and
    // its '<file name>.כותרות.csv' next to it.
    final dir = Directory('$home/otzaria-8305b-books');
    await dir.create(recursive: true);
    Future<void> writeIfChanged(String name, String text) async {
      // Always rewritten: a new mtime makes the sidecar sync import it again.
      await File('${dir.path}/$name').writeAsString(text, flush: true);
    }

    await writeIfChanged('$_unnamedTitle.txt', '${_bookLines.join('\n')}\n');
    await writeIfChanged('$_unnamedTitle.כותרות.csv', _unnamedCsv);
    await writeIfChanged('$_namedTitle.txt', '${_bookLines.join('\n')}\n');
    await writeIfChanged('$_namedTitle.כותרות.csv', _namedCsv);
    _note('folder ${dir.path}: ${dir.listSync().map((e) => e.path.split('/').last).toList()..sort()}');
    _note('unnamed csv:\n$_unnamedCsv');
    _note('named csv:\n$_namedCsv');

    final registered = folders.state.folders.any((f) => f.path == dir.path);
    _note('folder registered before=$registered '
        'folders=${folders.state.folders.map((f) => f.path).toList()}');
    folders.add(
      registered
          ? RescanCustomFolders(showNoChangesMessage: false, onlyFolderPath: dir.path)
          : AddCustomFolder(dir.path),
    );
    await _pumpFor(tester, const Duration(seconds: 2));
    await _waitUntil(tester, () => !folders.state.isSyncing,
        timeout: const Duration(minutes: 3));
    _note('scan done message=${folders.state.message} error=${folders.state.error}');

    Future<TextBook?> findUser(String title) async {
      final library = await DataRepository.instance.library;
      return library
          .getAllBooks()
          .whereType<TextBook>()
          .where((b) => b.title == title && b.isUserBook)
          .firstOrNull;
    }

    TextBook? unnamed;
    TextBook? named;
    final end = DateTime.now().add(const Duration(minutes: 2));
    while ((unnamed == null || named == null) && DateTime.now().isBefore(end)) {
      unnamed = await findUser(_unnamedTitle);
      named = await findUser(_namedTitle);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    if (unnamed == null || named == null) {
      _abort('user books not found unnamed=$unnamed named=$named', 4);
    }
    await _pumpFor(tester, const Duration(seconds: 6));
    ScaffoldMessenger.maybeOf(tester.element(find.byType(Scaffold).first))
        ?.clearSnackBars();
    await _pumpFor(tester, const Duration(seconds: 2));

    List<String> tiles() => [
      for (final e in find.byType(NavTreeTile).evaluate())
        if ((e.widget as NavTreeTile).title.isNotEmpty)
          '${(e.widget as NavTreeTile).title}'
              '(level=${(e.widget as NavTreeTile).level}'
              ',children=${(e.widget as NavTreeTile).hasChildren}'
              ',expanded=${(e.widget as NavTreeTile).isExpanded}'
              ',x=${tester.getRect(find.byElementPredicate((x) => x == e)).right.round()})',
    ];

    Future<void> captureBook(TextBook book, String shotBase, {bool expand = false}) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = TextBookTab(book: book, index: 0, openLeftPane: true);
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 4));
      final loaded = tab.bloc.state as TextBookLoaded;
      _note('[$shotBase] book "${book.title}" user=${book.isUserBook} '
          'source=${book.source.wireKey} lines=${loaded.content.length} '
          'leftPane=${loaded.showLeftPane}');
      final tabLabel = find.text('כותרות');
      _note('[$shotBase] "כותרות" texts=${tabLabel.evaluate().length}');
      if (tabLabel.evaluate().isEmpty) _abort('[$shotBase] no כותרות tab', 5);
      // The pane's tab header: the leftmost-top 'כותרות' label.
      final candidates = tabLabel.evaluate().toList()
        ..sort((a, b) => tester
            .getRect(find.byElementPredicate((x) => x == a))
            .top
            .compareTo(tester.getRect(find.byElementPredicate((x) => x == b)).top));
      final c = tester.getCenter(find.byElementPredicate((x) => x == candidates.first));
      _note('[$shotBase] click tab at $c');
      await _xClick(tester, c);
      await _pumpFor(tester, const Duration(seconds: 3));
      if (find.byType(NavTreeTile).evaluate().isEmpty) {
        await tester.tapAt(c);
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      _note('[$shotBase] tiles=${tiles()}');
      await _xMove(tester, const Offset(640, 790));
      await _pumpFor(tester, const Duration(seconds: 1));
      await _shot(tester, shotBase);
      if (expand) {
        final btn = find.byType(NavTreeCollapseAllButton);
        _note('[$shotBase] collapse-all buttons=${btn.evaluate().length}');
        if (btn.evaluate().isNotEmpty) {
          final w = btn.evaluate().first.widget as NavTreeCollapseAllButton;
          _note('[$shotBase] button isCollapsed=${w.isCollapsed}');
          if (w.isCollapsed) {
            await _xClick(tester, tester.getCenter(btn.first));
          }
          await _pumpFor(tester, const Duration(seconds: 2));
          await _xMove(tester, const Offset(640, 790));
          await _pumpFor(tester, const Duration(seconds: 1));
          _note('[${shotBase}_expanded] tiles=${tiles()}');
          await _shot(tester, '${shotBase}_expanded');
        }
      }
    }

    await captureBook(unnamed!, '${phase}_unnamed', expand: true);
    await captureBook(named!, '${phase}_named', expand: true);
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
