DONE

# Real-app shots 7968 (settings search finds "פתיחת פאנל המפרשים בפתיחת ספר")

Env: fresh container, Ubuntu 24.04.5 LTS native (no chroot), 4 CPU, 15 GB RAM, Flutter 3.50.1, Rust via preinstalled rustup (toolchain 1.99.0 from rust-toolchain.toml), WPE runtime SDK 2.48.7 (sha-verified script, release-URL fallback after api 403) + lunar libicu72 72.1-3ubuntu2 / libavif15 0.11.1-1ubuntu2 (universe) / libdav1d6 1.0.0-2 + libjpeg.so.62 built from libjpeg-turbo 2.1.5 (WITH_SIMD=OFF), clang-14, he_IL.UTF-8 locale, Xvfb 1920x1080 + openbox, RUST_BACKTRACE unset. Font: NotoSansHebrew-Regular.ttf "Noto Sans Hebrew". Window 1400x900 at (0,0), DPR 1.0.
Library v41 (v41-20261126162443): DB parts + joined zst sha256 verified (9ab3a8f4…, ae0cd413…, f768b8f8…); search index parts + archive verified (7420c6d0…, bcaaf635…, 2f5dbbec…) installed in ~/.local/share/otzaria/index.
BEFORE = upstream/dev a1ec75174b27afac396722ee403d042d532c1434. AFTER = fix/settings-search-commentary-panel-7968 @ ce33d094cc83963b84c49b05748c0b81138e839e (2 commits directly on the same dev, checked out as is). No app code changed.

Flow (real UI): NavigateToScreen(Screen.settings) → tap the settings search field (SettingsSearchField) → type "מפרשים" → shot 1. AFTER only: tap the result "פתיחת פאנל המפרשים בפתיחת ספר" → ~0.8 s → shot 2.

## Result (from the widget tree, SettingsSearchResultsView.results + on-screen rects of the RichText titles)
| shot | BEFORE (dev) | AFTER (ce33d094c) |
|---|---|---|
| 1_search_results ("מפרשים") | 9 results, **"פתיחת פאנל המפרשים בפתיחת ספר" absent**; all 9 on screen (first: "הצגת המפרשים בחלונית בצד" at y=133) | 10 results, **"פתיחת פאנל המפרשים בפתיחת ספר" first** at (693,133), the other 9 unchanged below it (each moved down 68 px) |
| 2_after_tap | — | tab "מראה" open (title "מראה" at (404,68)), card title "חלוניות עזר" on screen at (888,588), switch "פתיחת פאנל המפרשים בפתיחת ספר" on screen at (224,701); flashNotifierFor('design.layout') = **true** when the shot was requested (flash 1.3 s; the capture followed ~0.2–0.7 s later, so the flash should be visible, not checked by eye) |

No scroll was needed in shot 1: all results fit in the 900 px window. No 'אינדוקס' text in any shot, nav labels Hebrew, 0 FLUTTER ERROR lines in both runs.

Images (pinned, qa-shots/7968-real @ 6ada9eb6d9b7381b4300de4b56576c64cdca0967):
- before_1_search_results: https://raw.githubusercontent.com/dudua99/otzaria/6ada9eb6d9b7381b4300de4b56576c64cdca0967/before_1_search_results.png
- after_1_search_results: https://raw.githubusercontent.com/dudua99/otzaria/6ada9eb6d9b7381b4300de4b56576c64cdca0967/after_1_search_results.png
- after_2_after_tap: https://raw.githubusercontent.com/dudua99/otzaria/6ada9eb6d9b7381b4300de4b56576c64cdca0967/after_2_after_tap.png
- compare_1_search_results: https://raw.githubusercontent.com/dudua99/otzaria/6ada9eb6d9b7381b4300de4b56576c64cdca0967/compare_1_search_results.png
- compare_1_search_results = crop 780x720+180+100 of the results list, LEFT = AFTER, RIGHT = BEFORE (pixel AE between the full shots: 94906).

## What did not go as planned
- 1st AFTER run: the result titles are RichText (query highlight), `find.text` without findRichText did not find them → the tap threw 'Bad state: No element' (no shot 2). Fixed the harness (findRichText: true) and re-ran BOTH phases; only the final BEFORE and AFTER runs are used.
- A watcher left from that aborted run also captured the final AFTER states (duplicate 'captured' lines in watch.log, one with empty size). Both PNGs of AFTER decode fine (`convert f null:` OK, 1400x900).
- libavif15 is in Ubuntu lunar 'universe', not 'main' (old-releases URL).

## BEFORE log
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
settings search fields=1
1_search_results: query="מפרשים" results(9)=[הצגת המפרשים בחלונית בצד, קיצור לפתח/סגור חלונית מפרשים, קיצור לפתיחת כרטיסיית מפרשים, קיצור להרחבת/כיווץ כל המפרשים, גודל גופן מפרשים, גופן מפרשים, מיון ספרים ומפרשים, תצוגת הטקסט, אינדקס קישורים]
1_search_results: contains target=false
1_search_results: anchor not in list, no scroll
1_search_results: "פתיחת פאנל המפרשים בפתיחת ספר" NOT on screen ; "פתיחת הערות אישיות במצב סגור" NOT on screen
1_search_results: on screen "הצגת המפרשים בחלונית בצד" (740,133 181x20)
1_search_results: on screen "קיצור לפתח/סגור חלונית מפרשים" (712,201 209x20)
1_search_results: on screen "קיצור לפתיחת כרטיסיית מפרשים" (716,269 206x20)
1_search_results: on screen "קיצור להרחבת/כיווץ כל המפרשים" (711,337 211x20)
1_search_results: on screen "גודל גופן מפרשים" (812,405 110x20)
1_search_results: on screen "גופן מפרשים" (842,473 80x20)
1_search_results: on screen "מיון ספרים ומפרשים" (793,541 129x20)
1_search_results: on screen "תצוגת הטקסט" (832,609 90x20)
1_search_results: on screen "אינדקס קישורים" (820,677 102x20)
1_search_results: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_search_results window=1400x900
finished
```
## AFTER log
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
settings search fields=1
1_search_results: query="מפרשים" results(10)=[פתיחת פאנל המפרשים בפתיחת ספר, הצגת המפרשים בחלונית בצד, קיצור לפתח/סגור חלונית מפרשים, קיצור לפתיחת כרטיסיית מפרשים, קיצור להרחבת/כיווץ כל המפרשים, גודל גופן מפרשים, גופן מפרשים, מיון ספרים ומפרשים, תצוגת הטקסט, אינדקס קישורים]
1_search_results: contains target=true
1_search_results: "פתיחת פאנל המפרשים בפתיחת ספר" (693,133 228x20) ; "פתיחת הערות אישיות במצב סגור" NOT on screen
1_search_results: on screen "פתיחת פאנל המפרשים בפתיחת ספר" (693,133 228x20)
1_search_results: on screen "הצגת המפרשים בחלונית בצד" (740,201 181x20)
1_search_results: on screen "קיצור לפתח/סגור חלונית מפרשים" (712,269 209x20)
1_search_results: on screen "קיצור לפתיחת כרטיסיית מפרשים" (716,337 206x20)
1_search_results: on screen "קיצור להרחבת/כיווץ כל המפרשים" (711,405 211x20)
1_search_results: on screen "גודל גופן מפרשים" (812,473 110x20)
1_search_results: on screen "גופן מפרשים" (842,541 80x20)
1_search_results: on screen "מיון ספרים ומפרשים" (793,609 129x20)
1_search_results: on screen "תצוגת הטקסט" (832,677 90x20)
1_search_results: on screen "אינדקס קישורים" (820,745 102x20)
1_search_results: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_search_results window=1400x900
2_after_tap: flashing(design.layout)=true
2_after_tap: "חלוניות עזר" (888,588 84x24) ; "פתיחת פאנל המפרשים בפתיחת ספר" (224,701 712x24) ; "מראה" (1139,131 132x16) (404,68 568x36)
2_after_tap: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 2_after_tap window=1400x900
2_after_tap (after shot): "חלוניות עזר" (888,588 84x24) ; "פתיחת פאנל המפרשים בפתיחת ספר" (224,701 712x24)
finished
```
## watch.log
```
20:52:12 watching /tmp/shots_before
20:53:06 captured 1_search_results wid=12582915 size=1400x900
20:53:06 finished
20:53:06 watching /tmp/shots_after
20:53:57 captured 1_search_results wid=12582915 size=
20:53:57 captured 1_search_results wid=12582915 size=1400x900
20:53:59 captured 2_after_tap wid=12582915 size=1400x900
20:53:59 captured 2_after_tap wid=12582915 size=1400x900
20:53:59 finished
20:54:00 finished
```
## PNGs (qa-shots/7968-real @ 6ada9eb6d9b7381b4300de4b56576c64cdca0967)
```
after_1_search_results.png 1400x900 101258B
after_2_after_tap.png 1400x900 99522B
before_1_search_results.png 1400x900 94081B
compare_1_search_results.png 1560x720 115860B
```

## Harness (integration_test/shots_7968_test.dart, local only; flutter test integration_test/shots_7968_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=... --dart-define=PHASE=before|after)
```dart
// Local-only helper for the #7968 screenshots (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/search/settings_search_field.dart';
import 'package:otzaria/settings/search/settings_search_registry.dart';
import 'package:otzaria/settings/search/settings_search_results_view.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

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

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

/// טקסטים שנראים בתוך החלון, עם המיקום.
String _where(String text) {
  final out = <String>[];
  for (final e in find.text(text, findRichText: true).evaluate()) {
    final ro = e.renderObject;
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) continue;
    final r = ro.localToGlobal(Offset.zero) & ro.size;
    if (!r.left.isFinite || r.width <= 0) continue;
    out.add('(${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()})');
  }
  return '"$text" ${out.isEmpty ? 'NOT on screen' : out.join(' ')}';
}

Future<void> _shot(
  WidgetTester tester,
  String name, {
  Duration settle = const Duration(seconds: 2),
}) async {
  await _pumpFor(tester, settle);
  final texts = _texts();
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

const _target = 'פתיחת פאנל המפרשים בפתיחת ספר';
const _neighbour = 'פתיחת הערות אישיות במצב סגור';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('settings search commentary panel (#7968)', timeout: Timeout.none, (tester) async {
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
    _note('phase=$_phase paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1400, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final appCtx = tester.element(find.byType(App));
    appCtx.read<NavigationBloc>().add(NavigateToScreen(Screen.settings));
    await _pumpFor(tester, const Duration(seconds: 4));

    final field = find.descendant(
      of: find.byType(SettingsSearchField),
      matching: find.byType(TextField),
    );
    _note('settings search fields=${field.evaluate().length}');
    await tester.tap(field.first);
    await tester.enterText(field.first, 'מפרשים');
    await _pumpFor(tester, const Duration(seconds: 2));
    final view = tester.widget<SettingsSearchResultsView>(find.byType(SettingsSearchResultsView));
    _note('1_search_results: query="${view.query}" results(${view.results.length})='
        '${view.results.map((e) => e.title).toList()}');
    final hasTarget = view.results.any((e) => e.title == _target);
    _note('1_search_results: contains target=$hasTarget');
    final anchor = find.text(hasTarget ? _target : _neighbour, findRichText: true);
    if (anchor.evaluate().isEmpty) {
      // התוצאה הסמוכה לא ברשימה: גוללים לתחילת קבוצת "מראה".
      _note('1_search_results: anchor not in list, no scroll');
    } else {
      await tester.ensureVisible(anchor.first);
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    _note('1_search_results: ${_where(_target)} ; ${_where(_neighbour)}');
    for (final e in view.results) {
      _note('1_search_results: on screen ${_where(e.title)}');
    }
    await _shot(tester, '1_search_results');

    if (hasTarget) {
      await tester.tap(find.text(_target, findRichText: true).first);
      await _pumpFor(tester, const Duration(milliseconds: 600));
      _note('2_after_tap: flashing(design.layout)='
          '${SettingsSearchRegistry.instance.flashNotifierFor('design.layout').value}');
      _note('2_after_tap: ${_where('חלוניות עזר')} ; ${_where(_target)} ; ${_where('מראה')}');
      await _shot(tester, '2_after_tap', settle: const Duration(milliseconds: 200));
      _note('2_after_tap (after shot): ${_where('חלוניות עזר')} ; ${_where(_target)}');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
