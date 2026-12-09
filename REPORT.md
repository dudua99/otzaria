DONE

# Real-app shots #7004 — Linux
Ubuntu 24.04, native build, Flutter 3.50.1, WPE 2.48.7 + lunar libs + libjpeg62; Xvfb :99 1280x800 DPR1, he_IL, light, library v41-20261126162443 (DB only).
BEFORE = upstream/dev ea86a4da06db67a4069b173c30a8f0d9d0a2db33; AFTER = local shots-after-7004 7b90380bf023256bebe0d050d2a0e1383bdca42e (cherry-picks of 0bf505ede 2e988ff57 9adf85174 1f5be0e5a).
PDF: generated 14-page ברכות.pdf (pypdf, outline ברכות/דף ב.…דף ח:) placed in books/תלמוד בבלי/ (bundled Talmud location); page map matched 14/14.
PNGs (qa-shots/7004-real 33ca0992fb): before_pdf_links_menu.png 1280x800, after_pdf_links_menu.png 1280x800, links_menu_before_after.png 720x400 (crop 360x400+240+10 before|after).
Note: BEFORE shot shows an indexing toast (indexingTexts=2); AFTER clean.

## [SHOTS] before
```
[SHOTS] phase=before portable=false lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 1
[SHOTS] nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] pdf books named ברכות: [/root/.local/share/otzaria/books/תלמוד בבלי/ברכות.pdf]
[SHOTS] page=1 textRange=1..16 tab.links=3253 inRange=456
[SHOTS]   loaded link line=3 type=EIN_MISHPAT heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=3 type=OTHER heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=4 type=EIN_MISHPAT heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=4 type=OTHER heRef="ספר מצוות גדול, עשין,  קפג, ג" index2=1904
[SHOTS]   loaded link line=5 type=EIN_MISHPAT heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=7 type=OTHER heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=7 type=EIN_MISHPAT heRef="ספר מצוות גדול, עשין,  קפג, א" index2=1902
[SHOTS]   loaded link line=7 type=OTHER heRef="ספר מצוות גדול, עשין,  קפג, ג" index2=1904
[SHOTS]   loaded link line=12 type=EIN_MISHPAT heRef="ספר מצוות גדול, עשין,  יט, א" index2=1473
[SHOTS]   loaded link line=14 type=OTHER heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=15 type=EIN_MISHPAT heRef="ספר מצוות גדול, לאוין,  רנז, א" index2=928
[SHOTS]   loaded link line=15 type=OTHER heRef="ספר מצוות גדול, לאוין,  רנז, א" index2=928
[SHOTS] context regions=2
[SHOTS] menu "קישורים" found=1
[SHOTS] before SMaG entries in submenu: 12 {ספר מצוות גדול, לאוין, מצות לא תעשה רנז: 2, ספר מצוות גדול, עשין, מצות עשה יח: 6, ספר מצוות גדול, עשין, מצות עשה יט: 1, ספר מצוות גדול, עשין, מצות עשה קפג: 3}
[SHOTS] before duplicated labels: [MapEntry(ספר מצוות גדול, לאוין, מצות לא תעשה רנז: 2), MapEntry(ספר מצוות גדול, עשין, מצות עשה יח: 6), MapEntry(ספר מצוות גדול, עשין, מצות עשה קפג: 3)]
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה יח" at L343 T24 R561 B40
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה יח" at L343 T60 R561 B76
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה יח" at L343 T96 R561 B112
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה יח" at L343 T132 R561 B148
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה יח" at L343 T168 R561 B184
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה יח" at L343 T204 R561 B220
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה יט" at L343 T240 R561 B256
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה קפג" at L331 T276 R561 B292
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה קפג" at L331 T312 R561 B328
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה קפג" at L331 T348 R561 B364
[SHOTS] pre-shot indexingTexts=2 progressIndicators=1 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] ready before_pdf_links_menu window=1280x800
[SHOTS] finished
```
## [SHOTS] after
```
[SHOTS] phase=after portable=false lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] pdf books named ברכות: [/root/.local/share/otzaria/books/תלמוד בבלי/ברכות.pdf]
[SHOTS] page=1 textRange=1..16 tab.links=2185 inRange=456
[SHOTS]   loaded link line=3 type=EIN_MISHPAT heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=3 type=OTHER heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=4 type=EIN_MISHPAT heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=4 type=OTHER heRef="ספר מצוות גדול, עשין,  קפג, ג" index2=1904
[SHOTS]   loaded link line=5 type=EIN_MISHPAT heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=7 type=OTHER heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=7 type=EIN_MISHPAT heRef="ספר מצוות גדול, עשין,  קפג, א" index2=1902
[SHOTS]   loaded link line=7 type=OTHER heRef="ספר מצוות גדול, עשין,  קפג, ג" index2=1904
[SHOTS]   loaded link line=12 type=EIN_MISHPAT heRef="ספר מצוות גדול, עשין,  יט, א" index2=1473
[SHOTS]   loaded link line=14 type=OTHER heRef="ספר מצוות גדול, עשין,  יח, א" index2=1471
[SHOTS]   loaded link line=15 type=OTHER heRef="ספר מצוות גדול, לאוין,  רנז, א" index2=928
[SHOTS]   loaded link line=15 type=EIN_MISHPAT heRef="ספר מצוות גדול, לאוין,  רנז, א" index2=928
[SHOTS] context regions=2
[SHOTS] menu "קישורים" found=1
[SHOTS] after SMaG entries in submenu: 4 {ספר מצוות גדול, לאוין, מצות לא תעשה רנז: 1, ספר מצוות גדול, עשין, מצות עשה יח: 1, ספר מצוות גדול, עשין, מצות עשה יט: 1, ספר מצוות גדול, עשין, מצות עשה קפג: 1}
[SHOTS] after duplicated labels: []
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה יח" at L343 T24 R561 B40
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה יט" at L343 T60 R561 B76
[SHOTS]   visible "ספר מצוות גדול, עשין, מצות עשה קפג" at L331 T96 R561 B112
[SHOTS] pre-shot indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] ready after_pdf_links_menu window=1280x800
[SHOTS] finished
```
## watch.log
```
18:47:21 watching /tmp/shots_before
18:50:05 captured before_pdf_links_menu wid=8388611 size=1280x800
18:50:05 finished
18:50:53 watching /tmp/shots_after
18:52:44 captured after_pdf_links_menu wid=8388611 size=1280x800
18:52:44 finished
```
## shots_7004_test.dart
```dart
// Local-only helper for the #7004 real-app screenshots (never committed).
import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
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
import 'package:otzaria/pdf_book/view/pdf_book_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/misc/app_context_menu.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

List<String> _navLabels() {
  final rail = find.byType(NavRailColumn);
  if (rail.evaluate().isEmpty) return const ['<no NavRailColumn>'];
  return [
    for (final e in find
        .descendant(of: rail.first, matching: find.byType(Text))
        .evaluate())
      ((e.widget as Text).data ?? '').trim(),
  ].where((t) => _letters.hasMatch(t)).toList();
}

String _noise() {
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final prog =
      find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  return 'indexingTexts=$idx progressIndicators=$prog snackbars=$snacks '
      'dialogs=${find.byType(Dialog).evaluate().length}';
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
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

  testWidgets('pdf links menu duplicates (#7004) $_phase', timeout: Timeout.none, (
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
    final libPath = await AppPaths.getLibraryPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase portable=${AppPaths.isPortable} lib=$libPath');
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    await _pumpFor(tester, const Duration(seconds: 1));
    var nav = _navLabels();
    _note('nav rail labels: $nav');
    if (!nav.contains('ספרייה')) {
      settings.add(const UpdateSettingsLanguageCode('he'));
      await _pumpFor(tester, const Duration(seconds: 2));
      nav = _navLabels();
      _note('forced language he; nav rail labels: $nav');
    }
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final pdf = library
        .getAllBooks()
        .whereType<PdfBook>()
        .where((b) => b.title == 'ברכות')
        .toList();
    _note('pdf books named ברכות: ${pdf.map((b) => b.path).toList()}');
    final tab = PdfBookTab(book: pdf.first, pageNumber: 1);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _waitUntil(
      tester,
      () => tab.links.isNotEmpty && tab.currentTextLineNumber != null,
      timeout: const Duration(minutes: 2),
    );
    await _pumpFor(tester, const Duration(seconds: 8));
    final start = tab.currentTextLineNumber!;
    final end = tab.currentTextLineNumberEnd;
    final inRange = tab.links
        .where((l) => l.index1 >= start && l.index1 <= (end ?? start + 10))
        .toList();
    _note(
      'page=1 textRange=$start..$end tab.links=${tab.links.length} '
      'inRange=${inRange.length}',
    );
    for (final l in inRange.where((l) => l.path2.contains('מצוות גדול'))) {
      _note(
        '  loaded link line=${l.index1} type=${l.connectionType} '
        'heRef="${l.heRef}" index2=${l.index2}',
      );
    }
    final region = find.descendant(
      of: find.byType(PdfBookScreen),
      matching: find.byType(AppContextMenuRegion),
    );
    _note('context regions=${region.evaluate().length}');
    final box = region.evaluate().first.renderObject! as RenderBox;
    final center = box.localToGlobal(box.size.center(Offset.zero));
    await tester
        .state<AppContextMenuRegionState>(region.first)
        .openMenuAt(center + const Offset(200, -250), kind: PointerDeviceKind.mouse);
    await _pumpFor(tester, const Duration(seconds: 2));
    final linksEntry = find.text('קישורים');
    _note('menu "קישורים" found=${linksEntry.evaluate().length}');
    await tester.tap(linksEntry.last);
    await _pumpFor(tester, const Duration(seconds: 4));
    final labels = [
      for (final e in find.textContaining('מצוות גדול').evaluate())
        ((e.widget as Text).data ?? ''),
    ];
    final counts = <String, int>{};
    for (final t in labels) {
      counts[t] = (counts[t] ?? 0) + 1;
    }
    _note('$_phase SMaG entries in submenu: ${labels.length} $counts');
    _note(
      '$_phase duplicated labels: '
      '${counts.entries.where((e) => e.value > 1).toList()}',
    );
    final smag = find.byWidgetPredicate(
      (w) =>
          w is Text &&
          (w.data ?? '').contains('מצוות גדול') &&
          (w.data ?? '').contains('עשין'),
    );
    if (smag.evaluate().isNotEmpty) {
      await tester.ensureVisible(smag.first);
      await _pumpFor(tester, const Duration(seconds: 1));
      for (final e in smag.evaluate()) {
        final r = _rectOf(e);
        _note(
          '  visible "${(e.widget as Text).data}" at ${r == null ? '-' : _r(r)}',
        );
      }
    }
    _note('pre-shot ${_noise()} nav=${_navLabels()}');
    await _shot(tester, '${_phase}_pdf_links_menu');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
