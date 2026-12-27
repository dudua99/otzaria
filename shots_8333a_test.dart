// Local-only helper for the 8333a screenshots (never committed).

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/attached_libraries/bloc/attached_libraries_bloc.dart';
import 'package:otzaria/attached_libraries/repository/attached_libraries_repository.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/layout/meta_chip.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite3;
import 'package:window_manager/window_manager.dart';

import '../test/helpers/seforim_fixture_db.dart';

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




String _makeDb(Directory dir, String file, String name) {
  dir.createSync(recursive: true);
  final created = SeforimFixtureDb.create(dir, SeforimFixtureVariant.full);
  final path = p.join(dir.path, file);
  if (File(path).existsSync()) File(path).deleteSync();
  File(created).renameSync(path);
  final db = sqlite3.sqlite3.open(path);
  db.execute("INSERT INTO schema_meta VALUES ('library_id', 'mylib-mjq3k2a8')");
  db.execute("INSERT INTO schema_meta VALUES ('library_name', ?)", [name]);
  db.close();
  return path;
}

Future<void> _clearAttached(WidgetTester tester) async {
  final repo = AttachedLibrariesRepository.instance;
  for (final f in List.of(repo.folders)) {
    await repo.removeFolder(f);
  }
  for (final l in List.of(repo.libraries)) {
    await repo.remove(l, deleteCopy: true);
  }
  await _pumpFor(tester, const Duration(seconds: 2));
  _note('attached after clear: ${repo.libraries.length} folders=${repo.folders.length}');
}

void _logCards(String label) {
  final repo = AttachedLibrariesRepository.instance;
  _note('$label libraries=${[for (final l in repo.libraries) '${l.displayName}|${l.slug}|${l.status.name}']}');
}

Future<void> _scrollToCard(WidgetTester tester) async {
  final title = find.text('מסדי ספרים אישיים');
  await _waitUntil(tester, () => title.evaluate().isNotEmpty,
      timeout: const Duration(seconds: 20), throwOnTimeout: false);
  if (title.evaluate().isNotEmpty) {
    await tester.ensureVisible(title.first);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('card title rect=${tester.getRect(title.first)}');
  } else {
    _note('card title NOT found');
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('duplicate library id message (8333a)', timeout: Timeout.none,
      (tester) async {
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
    final home = Platform.environment['HOME'];
    final expected = '$home/.local/share/otzaria/books';
    _note('lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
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
    _note('env LANG=${Platform.environment['LANG']} '
        'platformLocale=${PlatformDispatcher.instance.locale} '
        'settingsLanguage=${settings.state.settingsLanguageCode}');
    const phase = String.fromEnvironment('PHASE');
    _note('phase=$phase');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);

    final base = Directory('/tmp/env/dbs');
    if (base.existsSync()) base.deleteSync(recursive: true);
    final mir = _makeDb(Directory('${base.path}/one'), 'ספרי מיר.db', 'ספרי מיר');
    final other = _makeDb(
        Directory('${base.path}/two'), 'ספרים לא רשמיים.db', 'ספרים לא רשמיים');
    final folder = Directory('${base.path}/folder');
    _makeDb(folder, 'א ספרי מיר.db', 'ספרי מיר');
    _makeDb(folder, 'ב ספרים לא רשמיים.db', 'ספרים לא רשמיים');

    await _clearAttached(tester);
    final screen = tester.state<MainWindowScreenState>(
        find.byType(MainWindowScreen).first);
    final opened = await screen.handleInternalDeepLink(
        'otzaria://open/settings/library/attached-databases');
    _note('deep link handled=$opened');
    await _pumpFor(tester, const Duration(seconds: 4));
    final bloc = tester
        .element(find.text('מסדי ספרים אישיים').first)
        .read<AttachedLibrariesBloc>();

    // 1. Import message: the first library, then the second with the same id.
    bloc.add(ImportAttachedLibraryFile(mir));
    await _pumpFor(tester, const Duration(seconds: 6));
    _logCards('[import] after first');
    // let the first snackbar go away
    await _pumpFor(tester, const Duration(seconds: 6));
    await _scrollToCard(tester);
    bloc.add(ImportAttachedLibraryFile(other));
    await _pumpFor(tester, const Duration(milliseconds: 1200));
    _logCards('[import] after second');
    final snackTexts = [
      for (final e in find
          .descendant(of: find.byType(SnackBar), matching: find.byType(Text))
          .evaluate())
        (e.widget as Text).data
    ];
    _note('[import] snackbar texts=$snackTexts');
    final toast = [
      for (final e in find.byType(Text).evaluate())
        if (((e.widget as Text).data ?? '').contains('מזהה'))
          '${(e.widget as Text).data} @${tester.getRect(find.byWidget(e.widget)).toString()}'
    ];
    _note('[import] texts with מזהה=$toast');
    _note('[import] close buttons=${find.byTooltip('סגור').evaluate().length}');
    await _xMove(tester, const Offset(640, 120));
    await _shot(tester, '${phase}_import_message');
    final close = find.byTooltip('סגור');
    if (toast.any((t) => t.contains('\n'))) {
      await tester.tap(close.last);
      _note('[import] closed the message');
    }
    await _pumpFor(tester, const Duration(seconds: 5));

    // 2. Folder with both: the second is marked "duplicate id".
    await _clearAttached(tester);
    bloc.add(AddAttachedLibraryFolder(folder.path));
    await _pumpFor(tester, const Duration(seconds: 8));
    _logCards('[folder]');
    await _pumpFor(tester, const Duration(seconds: 6));
    final chip = find.widgetWithText(MetaChip, 'מזהה כפול');
    _note('[folder] duplicate chips=${chip.evaluate().length}');
    if (chip.evaluate().isNotEmpty) {
      await tester.ensureVisible(chip.first);
      await _pumpFor(tester, const Duration(seconds: 1));
      final w = tester.widget<MetaChip>(chip.first);
      _note('[folder] chip tooltip=${w.tooltip}');
      final c = tester.getCenter(chip.first);
      _note('[folder] chip center=$c');
      await _xMove(tester, c);
      await _pumpFor(tester, const Duration(seconds: 3));
      final tips = [
        for (final e in find.byType(Tooltip).evaluate())
          if ((e.widget as Tooltip).message != null &&
              (e.widget as Tooltip).message!.contains('מזהה'))
            (e.widget as Tooltip).message
      ];
      _note('[folder] tooltip widgets with מזהה=$tips');
      final shown = [
        for (final e in find.byType(RichText).evaluate())
          if ((e.widget as RichText).text.toPlainText().contains('ולכן ספריו'))
            tester.getRect(find.byWidget(e.widget)).toString()
      ];
      _note('[folder] tooltip overlay shown at=$shown');
    }
    await _shot(tester, '${phase}_duplicate_chip');
    await _clearAttached(tester);
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
