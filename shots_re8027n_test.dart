// Local-only helper for the re8027n screenshots (never committed).

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/title_bar_flyout/title_bar_flyout_controller.dart';
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/view/personal_notes_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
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
      if (RegExp('אינדוקס|Index').hasMatch((e.widget as RichText).text.toPlainText()))
        (e.widget as RichText).text.toPlainText().trim(),
  ];
  final prog =
      find.byType(CircularProgressIndicator).evaluate().length +
      find.byType(LinearProgressIndicator).evaluate().length;
  _note(
    '$label navRail he=$he en=$en '
    'englishUi=${en.values.where((c) => c > 0).length >= 5 && !he.values.any((c) => c > 0)} '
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






const _books = String.fromEnvironment('BOOKS'); // id:title:index,...
const _phase = String.fromEnvironment('PHASE');

String _rects() {
  final out = <String>[];
  for (final t in ['כותרת קצרה', 'הערה ארוכה על הפסוק', 'הערה בברכות', 'הערה בשמות']) {
    final f = find.textContaining(t);
    if (f.evaluate().isEmpty) {
      out.add('$t=none');
      continue;
    }
    out.add('$t@${tester_!.getRect(f.first)}');
  }
  return out.join(' ');
}

WidgetTester? tester_;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('notes screen rows (re8027)', timeout: Timeout.none, (
    tester,
  ) async {
    tester_ = tester;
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
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('lib=$libPath phase=$_phase');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final settings = tester.element(find.byType(App)).read<SettingsBloc>();
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.textContaining('דלג');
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
    await windowManager.setSize(const Size(1600, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));

    MainWindowScreenState win() =>
        tester.state<MainWindowScreenState>(find.byType(MainWindowScreen).first);

    // History: open the books (each with a line).
    final books = [
      for (final b in _books.split(','))
        (id: b.split(':')[0], title: b.split(':')[1], index: b.split(':')[2]),
    ];
    for (final b in books) {
      final ok = await win().handleInternalDeepLink(
        'otzaria://open/book/${b.id}?index=${b.index}',
      );
      _note('open ${b.title} (${b.id}) -> $ok');
      await _pumpFor(tester, const Duration(seconds: 4));
    }

    // Notes (the notes db was deleted before the run).
    final repo = PersonalNotesRepository();
    final long = List.filled(
      45,
      'מכאן למדו שכל מעשה בראשית נברא בקומתו ובדעתו ובצביונו',
    ).join(' ');
    Future<void> add(String book, int line, String text, {List<String> tags = const []}) async {
      try {
        await repo.createNote(
          bookId: book,
          lineNumber: line,
          content: text,
          contentPlain: text,
          contentFormat: PersonalNoteContentFormat.plain,
          tags: tags,
        );
        _note('note $book:$line ok');
      } catch (e) {
        _note('note $book:$line FAILED $e');
      }
    }
    final b0 = books[0].title, b1 = books[1].title, b2 = books[2].title;
    await add(b0, 2, 'כותרת קצרה: לבדוק את פירוש רש"י כאן');
    await add(b0, 5, 'הערה ארוכה על הפסוק. $long סוף ההערה הארוכה', tags: ['לימוד', 'חזרה']);
    await add(b0, 9, 'לעיין במדרש רבה על הפסוק');
    await add(b0, 14, 'קושיה: מדוע לא נאמר כי טוב ביום שני?');
    await add(b0, 20, 'עיין ברמב"ן שם');
    await add(b1, 3, 'הערה בברכות: $long', tags: ['שיעור']);
    await add(b2, 2, 'הערה בשמות: שמות השבטים');
    await add(b2, 6, 'הערה בשמות: וימת יוסף וכל אחיו');
    await _pumpFor(tester, const Duration(seconds: 2));

    // Notes tool.
    final okNotes = await win().handleInternalDeepLink('otzaria://open/notes');
    _note('open notes -> $okNotes');
    await _waitUntil(
      tester,
      () => find.byType(PersonalNotesManagerScreen).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 30),
      throwOnTimeout: false,
    );
    await _pumpFor(tester, const Duration(seconds: 6));
    final flyouts = TitleBarFlyoutController.of(
      tester.element(find.byType(PersonalNotesManagerScreen).first),
    );
    flyouts.open(TitleBarFlyout.history);
    if (!flyouts.isPinned) flyouts.togglePin();
    await _pumpFor(tester, const Duration(seconds: 3));
    await _xMove(tester, const Offset(1590, 890));

    void facts(String label) {
      _note('$label docked=${flyouts.isDocked} pinned=${flyouts.isPinned} '
          'flyout=${flyouts.flyout}');
      _note('$label rows ${_rects()}');
      final notesScreen = find.byType(PersonalNotesManagerScreen);
      _note('$label notesScreen=${notesScreen.evaluate().isEmpty ? 'none' : tester.getRect(notesScreen.first)}');
      _note('$label texts=${[for (final e in find.descendant(of: notesScreen, matching: find.byType(Text)).evaluate().take(40)) (e.widget as Text).data]}');
    }

    facts('light');
    await _shot(tester, '${_phase}_1_light');

    settings.add(const UpdateThemeMode(ThemeMode.dark));
    await _pumpFor(tester, const Duration(seconds: 3));
    facts('dark');
    await _shot(tester, '${_phase}_2_dark');

    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 3));
    // Hover the long note and open it (the button is there in AFTER only).
    final longRow = find.textContaining('הערה ארוכה על הפסוק');
    if (longRow.evaluate().isNotEmpty) {
      final r = tester.getRect(longRow.first);
      await _xMove(tester, Offset(r.center.dx, r.top + 4));
      await _pumpFor(tester, const Duration(seconds: 1));
      final open = find.byTooltip('פתח');
      _note('hover: open buttons=${open.evaluate().length} '
          'edit=${find.byTooltip('עריכה').evaluate().length}');
      if (open.evaluate().isNotEmpty) {
        final opens = open.evaluate().map((e) => find.byWidget(e.widget)).toList();
        Finder best = open.first;
        var bestD = double.infinity;
        for (final f in opens) {
          final rr = tester.getRect(f);
          final inCol = rr.center.dx >= r.left - 60 && rr.center.dx <= r.right + 60;
          final d = (rr.center.dy - r.top).abs() + (inCol ? 0 : 10000);
          if (d < bestD) { bestD = d; best = f; }
        }
        _note('open button chosen at ${tester.getRect(best)} for row $r');
        await tester.tap(best);
        await _pumpFor(tester, const Duration(seconds: 2));
        _note('expanded: tail visible=${find.textContaining('סוף ההערה הארוכה', findRichText: true).evaluate().length}');
      }
    }
    facts('hover');
    await _shot(tester, '${_phase}_3_hover_expanded');

    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
