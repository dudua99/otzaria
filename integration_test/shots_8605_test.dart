// Local-only helper for the #8605 screenshots (never committed).
// Real Otzaria Linux app: ברכות in the fixed page (tzurat hadaf), a personal
// note on words of the first mishna; real mouse hover (xdotool) on the marked
// words on the page.
// Run: flutter test integration_test/shots_8605_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:flutter/rendering.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/widgets/personal_note_content_view.dart';
import 'package:tzurat_hadaf/tzurat_hadaf.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _book = 'ברכות';
const _noteWords = 'קורין את שמע';
const _noteText = 'הערה אישית לבדיקה: זמן קריאת שמע של ערבית';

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


final _nikud = RegExp('[\u0591-\u05C7]');

int _popups() => find.byType(PersonalNotesListView).evaluate().length;
bool _popupHasNote() =>
    find.textContaining('זמן קריאת שמע של ערבית').evaluate().isNotEmpty;

/// The global rect of the first underline decoration (= personal note) on a
/// visible daf page, from the page's own decorations and layout.
Rect? _noteRect(WidgetTester tester) {
  for (final e in find.byType(DafPageView).evaluate()) {
    final w = e.widget as DafPageView;
    final box = e.renderObject as RenderBox?;
    if (box == null || !box.hasSize || !box.attached) continue;
    for (final d in w.decorations) {
      if (d.style != DafDecorationStyle.underline) continue;
      final boxes =
          w.page.boxesForRange(d.range.element, d.range.start, d.range.end);
      if (boxes.isEmpty) continue;
      var r = boxes.first;
      for (final b in boxes.skip(1)) {
        r = r.expandToInclude(b);
      }
      final tl = box.localToGlobal(w.page.fromPage(r.topLeft, box.size));
      final br = box.localToGlobal(w.page.fromPage(r.bottomRight, box.size));
      return Rect.fromPoints(tl, br);
    }
  }
  return null;
}

String _decos() => [
  for (final e in find.byType(DafPageView).evaluate())
    '${(e.widget as DafPageView).decorations.where((d) => d.style == DafDecorationStyle.underline).length}u/${(e.widget as DafPageView).decorations.length}',
].toString();

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('personal note hover in tzurat hadaf (#8605)', timeout: Timeout.none, (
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
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));

    final phase = const String.fromEnvironment('PHASE');
    _note('phase=$phase');

    // Find the line of the first mishna in the text first.
    final probe = TextBookTab(book: TextBook(title: _book), index: 0);
    tabs.add(AddTab(probe));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _waitUntil(
      tester,
      () => probe.bloc.state is TextBookLoaded,
      timeout: const Duration(minutes: 2),
    );
    final content = (probe.bloc.state as TextBookLoaded).content;
    final idx = content.indexWhere(
      (l) => l.replaceAll(RegExp('<[^>]*>'), '').replaceAll(_nikud, '').contains('מאימתי קורין את שמע'),
    );
    _note('book lines=${content.length} mishna line index=$idx');
    if (idx < 0) _abort('mishna line not found', 4);
    tabs.add(RemoveTabs([probe]));
    await _pumpFor(tester, const Duration(seconds: 2));

    // The same personal note in both phases: remove old ones, create one.
    final repo = PersonalNotesRepository();
    final old = await repo.loadStoredNotes(_book);
    for (final n in old) {
      await repo.removeNote(noteId: n.id);
    }
    final note = await repo.createNote(
      bookId: _book,
      lineNumber: idx + 1,
      content: _noteText,
      contentPlain: _noteText,
      contentFormat: PersonalNoteContentFormat.plain,
      selectedText: _noteWords,
      requireWordAnchor: true,
    );
    _note('note: removed ${old.length} old; created id=${note.id} book=${note.bookId} '
        'line=${note.lineNumber} anchorText="${note.anchorText}" '
        'wordAnchored=${note.isWordAnchored} status=${note.status}');
    await _pumpFor(tester, const Duration(seconds: 1));

    final tab = TextBookTab(
      book: TextBook(title: _book),
      index: idx,
      showFixedPageView: true,
    );
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final ok = await _waitUntil(
      tester,
      () => _noteRect(tester) != null,
      timeout: const Duration(minutes: 3),
      throwOnTimeout: false,
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    final st = tab.bloc.state;
    _note('book open: title="${tab.title}" fixed=${st is TextBookLoaded ? st.showFixedPageView : st.runtimeType} '
        'pages=${find.byType(DafPageView).evaluate().length} decorations=${_decos()} noteFound=$ok tabs=${tabs.state.tabs.length}');
    if (!ok) _abort('note decoration not found on the daf page', 5);

    void state(String label) {
      _note('[$label] noteRect=${_noteRect(tester)} decorations=${_decos()} '
          'notePopups=${_popups()} popupShowsNote=${_popupHasNote()}');
    }

    var r = _noteRect(tester)!;
    await _xMove(tester, Offset(r.center.dx, r.bottom + 120));
    await _pumpFor(tester, const Duration(seconds: 1));
    state('${phase}_before_hover');
    await _shot(tester, '${phase}_no_hover');
    r = _noteRect(tester)!;
    await _xMove(tester, Offset(r.center.dx, r.bottom + 40));
    await _xMove(tester, r.center);
    await _pumpFor(tester, const Duration(seconds: 2));
    state('${phase}_hover');
    await _shot(tester, '${phase}_hover');

    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
