// Local-only helper for the #8192 screenshots (never committed).
// Real Otzaria Linux app: בראשית with רש"י, a personal note on the words
// "בְּמִדַּת הַדִּין" in Rashi's comment "ברא אלהים" (Rashi line 7). (1) real
// mouse hover on the marked words in the commentary panel; (2) the links tab,
// the Rashi item of that comment opened by a real click, hover on the words.
// Run: flutter test integration_test/shots_8192_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/widgets/commentary/links_list_view.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _rashi = 'רש"י על בראשית';
const _noteWords = 'בְּמִדַּת הַדִּין';
const _noteText = 'הערה אישית לבדיקה: מידת הדין ומידת הרחמים';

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


String _lastSpan = '';
final _nikud = RegExp('[\u0591-\u05C7]');

/// Finds [words] (nikud ignored) inside a RenderParagraph under [root];
/// returns the global rect of the match, or null.
Rect? _findWords(Finder root, String words, {bool Function(Rect)? where}) {
  final want = words.replaceAll(_nikud, '');
  Rect? found;
  for (final el in root.evaluate()) {
    void visit(RenderObject r) {
      if (found != null) return;
      if (r is RenderParagraph && r.attached && r.hasSize) {
        final t = r.text.toPlainText();
        final map = <int>[];
        final sb = StringBuffer();
        for (var i = 0; i < t.length; i++) {
          if (_nikud.hasMatch(t[i])) continue;
          map.add(i);
          sb.write(t[i]);
        }
        final idx = sb.toString().indexOf(want);
        if (idx >= 0) {
          final s = map[idx];
          final e = map[idx + want.length - 1] + 1;
          final boxes = r.getBoxesForSelection(
            TextSelection(baseOffset: s, extentOffset: e),
          );
          if (boxes.isNotEmpty) {
            var rect = boxes.first.toRect();
            for (final b in boxes.skip(1)) {
              rect = rect.expandToInclude(b.toRect());
            }
            final tl = r.localToGlobal(rect.topLeft);
            final g = tl & rect.size;
            if (where == null || where(g)) {
              found = g;
              final sp = r.text.getSpanForPosition(TextPosition(offset: s + 1));
              _lastSpan = sp is TextSpan
                  ? 'decoration=${sp.style?.decoration} '
                        'decorationStyle=${sp.style?.decorationStyle} '
                        'hover=${sp.onEnter != null} '
                        'cursor=${sp.mouseCursor}'
                  : '${sp.runtimeType}';
            }
          }
        }
      }
      r.visitChildren(visit);
    }

    final ro = el.renderObject;
    if (ro != null) visit(ro);
  }
  return found;
}

/// Real mouse-wheel scrolling over [at] until [words] lie inside [view].
Future<Rect?> _wheelIntoView(
  WidgetTester tester,
  Finder root,
  String words,
  Rect view,
  Offset at, {
  bool Function(Rect)? where,
}) async {
  for (var i = 0; i < 120; i++) {
    final r = _findWords(root, words, where: where);
    if (r == null) return null;
    if (r.top >= view.top + 60 && r.bottom <= view.bottom - 160) return r;
    await _xMove(tester, at);
    await _x(['click', r.top < view.top + 60 ? '4' : '5']);
    await _pumpFor(tester, const Duration(milliseconds: 250));
  }
  return _findWords(root, words, where: where);
}

int _popups() => find.byType(PersonalNotesListView).evaluate().length;
bool _popupHasNote() => find.textContaining('מידת הדין ומידת הרחמים').evaluate().isNotEmpty;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('personal note in panels (#8192)', timeout: Timeout.none, (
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

    // The same personal note in both phases: remove old ones, create one.
    final repo = PersonalNotesRepository();
    final old = await repo.loadStoredNotes(_rashi);
    for (final n in old) {
      await repo.removeNote(noteId: n.id);
    }
    final note = await repo.createNote(
      bookId: _rashi,
      lineNumber: 7,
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
      book: TextBook(title: 'בראשית'),
      index: 2,
      commentators: const [_rashi],
      splitedView: true,
      openCommentaryPane: true,
    );
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    final panel = find.byType(TabbedCommentaryPanel);
    final ok = await _waitUntil(
      tester,
      () => panel.evaluate().isNotEmpty && _findWords(panel, _noteWords) != null,
      timeout: const Duration(minutes: 2),
      throwOnTimeout: false,
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('book open: title="${tab.title}" panels=${panel.evaluate().length} '
        'wordsFound=$ok tabs=${tabs.state.tabs.length}');
    if (!ok) {
      final texts = [
        for (final e in find.descendant(of: panel, matching: find.byType(RichText)).evaluate())
          (e.widget as RichText).text.toPlainText().replaceAll('\n', ' '),
      ];
      _note('panel texts: ${texts.take(40).map((t) => t.length > 80 ? t.substring(0, 80) : t).toList()}');
      _abort('note words not found in commentary panel', 5);
    }

    void state(String label, Finder root) {
      final r = _findWords(root, _noteWords);
      _note('[$label] wordsRect=$r span($_lastSpan) panelRect=${tester.getRect(panel.first)} '
          'notePopups=${_popups()} popupShowsNote=${_popupHasNote()} '
          'linksViews=${find.byType(LinksListView).evaluate().length}');
    }

    // (1) commentary panel hover.
    final panelRect = tester.getRect(panel.first);
    var r = (await _wheelIntoView(
      tester, panel, _noteWords, panelRect, panelRect.center,
    ))!;
    await _pumpFor(tester, const Duration(seconds: 1));
    r = _findWords(panel, _noteWords)!;
    state('${phase}_commentary_before_hover', panel);
    await _xMove(tester, r.center + const Offset(0, 40));
    await _xMove(tester, r.center);
    await _pumpFor(tester, const Duration(seconds: 2));
    state('${phase}_commentary_hover', panel);
    await _shot(tester, '${phase}_commentary_hover');
    await _xMove(tester, Offset(r.center.dx, 30));
    await _pumpFor(tester, const Duration(seconds: 1));

    // (2) select בראשית ב, ד (line 38, 1-based) by a real click: it has a
    // REFERENCE link to the same Rashi line (רש"י על בראשית, line 7).
    const verse = 'אלה תולדות השמים והארץ בהבראם';
    bool outsidePanel(Rect g) => g.left > panelRect.right;
    final app0 = find.byType(App);
    final mainAt = Offset((panelRect.right + 1400) / 2, 500);
    final vr = await _wheelIntoView(
      tester, app0, verse, Rect.fromLTRB(panelRect.right, 140, 1400, 880),
      mainAt, where: outsidePanel,
    );
    _note('verse 2:4 rect=$vr');
    if (vr == null) _abort('verse 2:4 not found', 9);
    int? sel() {
      final st = tab.bloc.state;
      return st is TextBookLoaded ? st.selectedIndex : null;
    }
    for (var attempt = 1; attempt <= 3 && sel() == null; attempt++) {
      await _xMove(tester, vr.center);
      await _x(['mousedown', '1']);
      await _pumpFor(tester, const Duration(milliseconds: 120));
      await _x(['mouseup', '1']);
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      _note('select click attempt $attempt -> selectedIndex=${sel()}');
    }
    await _pumpFor(tester, const Duration(seconds: 2));
    final bs = tab.bloc.state;
    _note('selected: ${bs is TextBookLoaded ? 'selectedIndex=${bs.selectedIndex} selectedIndices=${bs.selectedIndices} visibleLinks=${bs.visibleLinks.length}' : bs.runtimeType}');

    // links tab.
    final linksTab = find.descendant(of: panel, matching: find.text('קישורים'));
    _note('links tab labels: ${linksTab.evaluate().length}');
    if (linksTab.evaluate().isEmpty) _abort('no links tab', 6);
    await _xClick(tester, tester.getCenter(linksTab.first));
    await _pumpFor(tester, const Duration(seconds: 3));
    final links = find.byType(LinksListView);
    // Narrow the 494 links of the verse with the list's own search field.
    final field = find.descendant(of: links, matching: find.byType(TextField));
    _note('links search fields: ${field.evaluate().length}');
    if (field.evaluate().isNotEmpty) {
      await _xClick(tester, tester.getCenter(field.first));
      // xdotool's Hebrew typing has no physical key (debug assertion in
      // HardwareKeyboard), so the text goes in through the text input.
      await tester.enterText(field.first, _rashi);
      await _pumpFor(tester, const Duration(seconds: 2));
      final typed = (field.evaluate().first.widget as TextField).controller?.text;
      _note('typed via enterText: "$typed"');
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    final tiles = find.descendant(of: links, matching: find.byType(ExpansionTile));
    final keys = <String>[];
    Element? target;
    for (final e in tiles.evaluate()) {
      final k = e.widget.key;
      final s = k is ValueKey ? '${k.value}' : '$k';
      keys.add(s.length > 90 ? s.substring(0, 90) : s);
      final parts = s.split('_');
      if (target == null && s.contains(_rashi) && parts.length > 2 && parts[2] == '7') {
        target = e;
      }
    }
    _note('links: views=${links.evaluate().length} tiles=${keys.length} keys=$keys');
    if (target == null) _abort('no Rashi tile for line 7', 7);
    final titleText = find.descendant(
      of: find.byElementPredicate((x) => x == target),
      matching: find.text(_rashi),
    );
    await tester.ensureVisible(titleText.first);
    await _pumpFor(tester, const Duration(seconds: 1));
    await _xClick(tester, tester.getCenter(titleText.first));
    final opened = await _waitUntil(
      tester,
      () => _findWords(links, _noteWords) != null,
      timeout: const Duration(seconds: 30),
      throwOnTimeout: false,
    );
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('rashi tile opened: wordsVisible=$opened');
    if (!opened) _abort('note words not visible in the opened link', 8);
    final linksRect = tester.getRect(links.first);
    r = (await _wheelIntoView(
      tester, links, _noteWords, linksRect, linksRect.center,
    ))!;
    await _pumpFor(tester, const Duration(seconds: 1));
    r = _findWords(links, _noteWords)!;
    await _xMove(tester, Offset(r.center.dx, r.center.dy + 60));
    await _pumpFor(tester, const Duration(seconds: 1));
    state('${phase}_links_open', links);
    await _shot(tester, '${phase}_links_open');
    await _xMove(tester, r.center);
    await _pumpFor(tester, const Duration(seconds: 2));
    state('${phase}_links_hover', links);
    await _shot(tester, '${phase}_links_hover');

    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
    await _pumpFor(tester, const Duration(seconds: 2));
    exit(0);
  });
}
