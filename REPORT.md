DONE

# Real-app screenshots for issue #6753 — REDO of the AFTER captures on fix 671097647 — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_6753_test.dart -d linux`, GTK runner on Xvfb :99 + openbox), window captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering. Hover = a real mouse pointer (TestGesture, PointerDeviceKind.mouse) moved to the tab center, then 2.5 s of pumped frames before the capture. Same pipeline, test helpers and window as `prbody/6753-shots`; BEFORE shots from that run were NOT redone (as instructed).

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
VERSION="24.04.5 LTS (Noble Numbat)"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0           4           0          11          14
/dev/vda        252G   26G   43G  38% /
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (3 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (19 days ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.100.1 (20ddd0171 2026-11-25)
cargo 1.100.1 (3acc79c0c 2026-11-05)
Ubuntu clang version 14.0.6
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Build host: NATIVE Ubuntu 24.04 (fresh machine; no chroot/docker); WPE SDK bookworm sonames supplied as in SHOTS.md
WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c…4bcaf verified; api.github.com 403 -> release-URL fallback) in /opt/wpe-sdk
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2, libavif15 0.11.1-1ubuntu2, libdav1d6 1.0.0-2 (old-releases lunar), libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF); apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
Locale: he_IL.UTF-8 generated; Xvfb/openbox/flutter run with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
RUST_BACKTRACE / RUST_LIB_BACKTRACE unset for the runs
```

## Code
- BEFORE (from the first run, not redone) = upstream/dev `5bebde0726cd09e6b9a7698b39dc20d9dff643aa`.
- AFTER (this run) = local branch `shots-after-6753b` `6d9ad5911fe17ab2b48ca80d1a169574636a877c` = current upstream/dev `80df44ceb5b851e761d169733287f9e6c08fb079` ("Update dependency python to 3.15") + clean cherry-picks (no conflicts) of 97a842595 -> d19bdb45b, 69dfe4f94 -> c613de8ff, 671097647 -> 6d9ad5911. Never pushed. `git diff upstream-dev` on lib/ = only reading_tab_strip.dart (+1, `selected:`) and tab_thumbnail_tooltip.dart (cache null for the selected tab).
- Note: upstream/dev moved 83 commits since the first run (5bebde072 -> 80df44ceb), so BEFORE and AFTER2 are on different dev bases, as the task asked (AFTER = upstream/dev + the 3 commits).
- Flutter 3.50.1, window 1280x800 at (0,0), DPR 1.0 (view 1280x800 physical), light theme — same as the first run.

## Library
- SeforimLibrary `v41-20261126162443`. DB parts sha256 9ab3a8f4…/ae0cd413… verified, whole f768b8f8… verified -> `/root/.local/share/otzaria/books/seforim.db`.
- Search index parts 7420c6d0…/bcaaf635… verified, whole 2f5dbbec… verified -> `/root/.local/share/otzaria/index/` (53 files). `library_loaded.marker` touched.
- Guard: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) — passed. 8270 text books.

## Hebrew UI / clean screen
- `keySettingsLanguage`=he, auto-index off, tour skipped, DEBUG banner off. Logged `platformLocale=he settingsLanguage=he autoIndex=false`.
- Before every shot: nav rail he={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות all 1}, en={all 0}, hebrewUi=true, indexingTexts=[], progressIndicators=0, snackbars=0, dialogs=0. 0 FLUTTER ERROR lines.

## What was captured (AFTER = dev + fix 671097647)
Tabs in the top strip (RTL, each 140 px): בראשית L1003–R1143 (inactive, visited), שמות L863–R1003 (active in shots 1 and 3), then a 3rd tab "שולחן ערוך, אורח חיים" L723–R863 opened and active for shot 2.

| file | hovered tab | thumbnail RawImage (width 240) | tooltip popup (`_TabThumbnailBody`) |
|---|---|---|---|
| hover_active_after2.png | ACTIVE שמות (title fully visible: 35.1 px in an 82 px slot) | **0** (RawImage total=0) | **shown**, title only: "שמות", popup rect L900 T44 R966 B80 |
| hover_active_long_after.png | ACTIVE "שולחן ערוך, אורח חיים" (title cut off in the tab: text 149.6 px, visible slot 82 px, faded) | **0** (RawImage total=0) | **shown**, full title "שולחן ערוך, אורח חיים" on one line (text rect L723 T52 R863 B72), popup rect L707 T44 R879 B80 |
| hover_inactive_after2.png | INACTIVE בראשית | **1**, rect L953 T80 R1193 B232, image 240x152 | shown: "בראשית" + thumbnail, popup rect L937 T44 R1209 B240 |

- What the code shows: inside the tab strip `TabTitleTooltip` always delegates to `TabThumbnailTooltip` (the "only if truncated" check applies only outside the strip), so the popup with the title appears on hover for every tab, short title or not. With 671097647 the active tab gets `cache: null`, so the popup has only the title and no image and no capture. This matches the log: on the active tab the popup is there (tooltipShown=true) with RawImage=0.
- Compared with the first run: the old AFTER (`hover_active_after.png`, fix 69dfe4f94) had no popup at all (_TabThumbnailBody=0); now the popup with the title is back (_TabThumbnailBody=1) and still no thumbnail.
- hover_inactive_after2.png vs hover_other_before.png (first run, dev 5bebde072): same popup and thumbnail rect; `compare -metric AE` = 19 px differ, all inside an 8x5 px box at about (1170,83) in the top corner of the thumbnail image (thumbnail content; different dev base). Not byte-identical, unlike the first run where both were on the same base.

## PNGs (branch qa-shots/6753-real, new commit b627735e44b10296bda46d9d8b1c1653f7cf19bf on top of 2d679f6ae, fast-forward, at root)
```
hover_active_after2.png 1280x800 143955B
hover_active_before_after2.png 888x270 33715B
hover_active_long_after.png 1280x800 186617B
hover_inactive_after2.png 1280x800 157277B
```
- `hover_active_before_after2.png`: crop 440x270+740+0 (tab strip + popup area; window coords = image coords) of hover_active_before (first run, left) | 8px grey divider | hover_active_after2 (right). `compare -metric AE` between the two crops: 23220 px differ.
- Older files on the branch kept as they were; `hover_active_after.png` and `hover_active_before_after.png` are from the old fix 69dfe4f94 and are superseded by the *_after2 files.

## [SHOTS] log — AFTER (this run)
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false
text books in library: 8270
book "בראשית" matches=1 chosen categories=null
book "שמות" matches=1 chosen categories=null
tab1 loaded: title="בראשית" state=TextBookLoaded
tabs open=2 titles=[בראשית, שמות] currentTabIndex=1 active="שמות" screen=Screen.reading
TabThumbnailScope widgets=2 tab1 "בראשית" rect=L1003 T0 R1143 B40 tab2 "שמות" (active) rect=L863 T0 R1003 B40
idle (mouse at 640,600): RawImage=0 bookTexts={בראשית: 1, שמות: 2}
tab title layout: tab1 "בראשית" paragraphWidth=47.6 fullTextWidth=47.6 visibleSlotWidth=92.0 didExceedMaxLines=false titleCutOff=false ; tab2 "שמות" paragraphWidth=35.1 fullTextWidth=35.1 visibleSlotWidth=82.0 didExceedMaxLines=false titleCutOff=false
hover_active_after2: hovering ACTIVE (שמות) tab at 933,20 (2.5s) -> RawImage total=0 thumbnailRawImage(width=240.0)=0 present=false _TabThumbnailBody=1
hover_active_after2:   tooltip popup (_TabThumbnailBody) rect=L900 T44 R966 B80 texts=["שמות" rect=L916 T52 R950 B72] tooltipShown=true
hover_active_after2:   tooltip texts (new RichText with a tab title vs idle)={שמות: 1} allBookTexts={בראשית: 1, שמות: 3} Tooltip widgets=32
pre-shot hover_active_after2 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_active_after2 window=1280x800 view=1280x800 dpr=1.0
hover_inactive_after2: hovering INACTIVE visited (בראשית) tab at 1073,20 (2.5s) -> RawImage total=1 thumbnailRawImage(width=240.0)=1 present=true _TabThumbnailBody=1
hover_inactive_after2:   tooltip popup (_TabThumbnailBody) rect=L937 T44 R1209 B240 texts=["בראשית" rect=L1049 T52 R1097 B72] tooltipShown=true
hover_inactive_after2:   thumbnail RawImage rect=L953 T80 R1193 B232 image=240x152
hover_inactive_after2:   tooltip texts (new RichText with a tab title vs idle)={בראשית: 1} allBookTexts={בראשית: 2, שמות: 2} Tooltip widgets=32
pre-shot hover_inactive_after2 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_inactive_after2 window=1280x800 view=1280x800 dpr=1.0
book "שולחן ערוך, אורח חיים" matches=1 chosen categories=null
tabs open=3 titles=[בראשית, שמות, שולחן ערוך, אורח חיים] currentTabIndex=2 active="שולחן ערוך, אורח חיים"
long tab "שולחן ערוך, אורח חיים" (active) rect=L723 T0 R863 B40 stripTabs: tab1 L1003 T0 R1143 B40 tab2 L863 T0 R1003 B40
tab title layout: long tab "שולחן ערוך, אורח חיים" paragraphWidth=149.6 fullTextWidth=149.6 visibleSlotWidth=82.0 didExceedMaxLines=false titleCutOff=true
idle (3 tabs): RawImage=0 bookTexts={בראשית: 1, שמות: 1, שולחן ערוך, אורח חיים: 2}
hover_active_long_after: hovering ACTIVE long-title (שולחן ערוך, אורח חיים) tab at 793,20 (2.5s) -> RawImage total=0 thumbnailRawImage(width=240.0)=0 present=false _TabThumbnailBody=1
hover_active_long_after:   tooltip popup (_TabThumbnailBody) rect=L707 T44 R879 B80 texts=["שולחן ערוך, אורח חיים" rect=L723 T52 R863 B72] tooltipShown=true
hover_active_long_after:   tooltip texts (new RichText with a tab title vs idle)={שולחן ערוך, אורח חיים: 1} allBookTexts={בראשית: 1, שמות: 1, שולחן ערוך, אורח חיים: 3} Tooltip widgets=33
pre-shot hover_active_long_after navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_active_long_after window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
09:56:23 watching /home/user/shots_after2
09:57:23 captured hover_active_after2 wid=8388611 size=1280x800
09:57:28 captured hover_inactive_after2 wid=8388611 size=1280x800
09:57:38 captured hover_active_long_after wid=8388611 size=1280x800
09:57:40 finished
```

## What did not go as planned
1. Fresh machine again: everything installed from scratch per SHOTS.md (no new problems). `prepare_native_build_dependencies.py` wrote a CMakeCache without CMAKE_INSTALL_PREFIX; appended the bundle path before the first build. `flutter build linux --debug` ended with "File modified during build" but produced the bundle; `flutter test -d linux` rebuilt fine.
2. The tab strip fades long titles instead of eliding with "…", so `RenderParagraph.didExceedMaxLines` stays false; the test logs the paragraph width vs the narrowest ancestor box (visible slot) instead: 149.6 > 82 => titleCutOff=true. The tab width is capped at 140 px, so no window narrowing was needed.
3. The test ran twice: the first run (same results, same pictures) only had the weaker truncation log; the second run is the one reported and pushed.
4. App log line `[LibraryUpdate] ERROR in checkForUpdate: … 403` (api.github.com blocked) — console only, nothing on screen (snackbars=0, dialogs=0).

## Hebrew paragraph for the PR body
```markdown
## צילומים מהאפליקציה

צילומים מהאפליקציה האמיתית (בניית Linux על Xvfb, ספרייה v41, ממשק בעברית, חלון 1280×800). ריחוף עם עכבר אמיתי. שתי כרטיסיות: "בראשית" ו"שמות" (הפעילה).

**לפני** (upstream/dev): ריחוף על הכרטיסייה הפעילה מציג תמונה ממוזערת של התוכן שכבר על המסך.
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/hover_active_before.png)

**אחרי** (upstream/dev + שלושת הקומיטים, עד 671097647): ריחוף על הכרטיסייה הפעילה מציג רק את השם, בלי תמונה.
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/hover_active_after2.png)

השוואה מוגדלת (משמאל לפני, מימין אחרי):
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/hover_active_before_after2.png)

**אחרי**, כרטיסייה פעילה עם שם ארוך שנחתך בכרטיסייה ("שולחן ערוך, אורח חיים"): החלונית מציגה את השם המלא, בלי תמונה.
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/hover_active_long_after.png)

**אחרי**, ריחוף על כרטיסייה שאינה פעילה ("בראשית"): התמונה הממוזערת מוצגת כרגיל.
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/hover_inactive_after2.png)
```

## Test file used (local only, integration_test/shots_6753_test.dart)
```dart
// Local-only helper for the #6753 screenshots, re-run on fix 671097647 (never committed).
// Drives the real Otzaria Linux app: two book tabs, real mouse hover on the
// active and on the other tab; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6753_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/windowing/tab_drag_preview.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/view/tab_thumbnail_tooltip.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'after');
const _longTitle = 'שולחן ערוך, אורח חיים';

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
    await tester.pump(const Duration(milliseconds: 100));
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
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains(
          'index',
        ))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 && dialogs == 0;
}

/// Captures without extra pumping (the hover state must stay as it is).
Future<void> _shot(WidgetTester tester, String name) async {
  var ok = _uiCheck('pre-shot $name');
  if (!ok) {
    final until = DateTime.now().add(const Duration(minutes: 2));
    while (!ok && DateTime.now().isBefore(until)) {
      await _pumpFor(tester, const Duration(seconds: 2));
      ok = _uiCheck('pre-shot $name (waiting)');
    }
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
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
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

Map<String, int> _bookTexts(List<String> titles) {
  final m = <String, int>{};
  for (final e in find.byType(RichText).evaluate()) {
    final t = (e.widget as RichText).text.toPlainText().trim();
    if (t.isEmpty || t.length > 80) continue;
    if (titles.any(t.contains)) m[t] = (m[t] ?? 0) + 1;
  }
  return m;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('tab thumbnail on active tab (#6753) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    _note('blocs ok');
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
      'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );
    _uiCheck('$_phase/startup');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs closed; open=${tabs.state.tabs.length} dark=${settings.state.isDarkMode}');

    final library = await DataRepository.instance.library;
    final texts = library.getAllBooks().whereType<TextBook>().toList();
    _note('text books in library: ${texts.length}');
    TextBook pick(String title) {
      final m = texts.where((b) => b.title == title).toList();
      if (m.isEmpty) _abort('book $title not found', 4);
      _note('book "$title" matches=${m.length} chosen categories=${m.first.heCategories}');
      return m.first;
    }

    final b1 = pick('בראשית');
    final b2 = pick('שמות');
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    final t1 = TextBookTab(book: b1, index: 0);
    tabs.add(AddTab(t1));
    await _waitUntil(
      tester,
      () => t1.bloc.state is TextBookLoaded,
      timeout: const Duration(minutes: 2),
    );
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('tab1 loaded: title="${t1.title}" state=${t1.bloc.state.runtimeType}');
    final t2 = TextBookTab(book: b2, index: 0);
    tabs.add(AddTab(t2));
    await _waitUntil(
      tester,
      () => t2.bloc.state is TextBookLoaded,
      timeout: const Duration(minutes: 2),
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    final st = tabs.state;
    _note(
      'tabs open=${st.tabs.length} titles=${st.tabs.map((t) => t.title).toList()} '
      'currentTabIndex=${st.currentTabIndex} active="${st.tabs[st.currentTabIndex].title}" '
      'screen=${ctx.read<NavigationBloc>().state.currentScreen}',
    );
    if (st.tabs.length != 2 || st.currentTabIndex != 1) {
      _abort('unexpected tab state', 6);
    }
    final titles = <String>[t1.title, t2.title];

    Rect? stripRectOf(Object tab) {
      for (final e in find.byType(TabThumbnailScope).evaluate()) {
        if (identical((e.widget as TabThumbnailScope).tab, tab)) {
          return _rectOf(e);
        }
      }
      return null;
    }

    final scopes = find.byType(TabThumbnailScope).evaluate().length;
    final r1 = stripRectOf(t1);
    final r2 = stripRectOf(t2);
    _note(
      'TabThumbnailScope widgets=$scopes tab1 "${t1.title}" rect=${r1 == null ? '-' : _r(r1)} '
      'tab2 "${t2.title}" (active) rect=${r2 == null ? '-' : _r(r2)}',
    );
    if (r1 == null || r2 == null) _abort('tab rects not found', 7);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    final rest = Offset(640, 600);
    await gesture.addPointer(location: rest);
    await _pumpFor(tester, const Duration(seconds: 2));
    final baseTexts = _bookTexts(titles);
    final baseRaw = find.byType(RawImage).evaluate().length;
    _note('idle (mouse at ${rest.dx.round()},${rest.dy.round()}): RawImage=$baseRaw bookTexts=$baseTexts');

    String tabTitleInfo(Object tab) {
      for (final e in find.byType(TabThumbnailScope).evaluate()) {
        if (!identical((e.widget as TabThumbnailScope).tab, tab)) continue;
        final out = <String>[];
        void visit(RenderObject ro) {
          if (ro is RenderParagraph) {
            final t = ro.text.toPlainText().trim();
            if (t.length > 1) {
              final full = ro.getMaxIntrinsicWidth(double.infinity);
              // The visible slot = the narrowest ancestor box up to the tab.
              var slot = double.infinity;
              RenderObject? a = ro.parent;
              while (a != null && !identical(a, e.renderObject)) {
                if (a is RenderBox && a.hasSize) {
                  slot = slot < a.size.width ? slot : a.size.width;
                }
                a = a.parent;
              }
              final clipped = ro.didExceedMaxLines || full > slot + 0.5;
              out.add(
                '"$t" paragraphWidth=${ro.size.width.toStringAsFixed(1)} '
                'fullTextWidth=${full.toStringAsFixed(1)} '
                'visibleSlotWidth=${slot.toStringAsFixed(1)} '
                'didExceedMaxLines=${ro.didExceedMaxLines} '
                'titleCutOff=$clipped',
              );
            }
          }
          ro.visitChildren(visit);
        }
        final ro = e.renderObject;
        if (ro != null) visit(ro);
        return out.join(' | ');
      }
      return '-';
    }

    Future<void> hover(String name, Rect r, String which) async {
      await gesture.moveTo(rest);
      await _pumpFor(tester, const Duration(seconds: 2));
      final c = r.center;
      await gesture.moveTo(c);
      await _pumpFor(tester, const Duration(milliseconds: 2500));
      final raws = find.byType(RawImage).evaluate().toList();
      final thumbs = [
        for (final e in raws)
          if ((e.widget as RawImage).width == kMiniPreviewWidth) e,
      ];
      final bodyFinder = find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == '_TabThumbnailBody',
      );
      final bodies = bodyFinder.evaluate().toList();
      final tooltips = find.byType(Tooltip).evaluate().length;
      final now = _bookTexts(titles);
      final extra = <String, int>{
        for (final k in now.keys)
          if ((now[k] ?? 0) > (baseTexts[k] ?? 0)) k: now[k]! - (baseTexts[k] ?? 0),
      };
      _note(
        '$name: hovering $which tab at ${c.dx.round()},${c.dy.round()} (2.5s) -> '
        'RawImage total=${raws.length} thumbnailRawImage(width=$kMiniPreviewWidth)=${thumbs.length} '
        'present=${thumbs.isNotEmpty} _TabThumbnailBody=${bodies.length}',
      );
      for (final b in bodies) {
        final br = _rectOf(b);
        final bodyTexts = [
          for (final t in find
              .descendant(of: find.byWidget(b.widget), matching: find.byType(RichText))
              .evaluate())
            '"${(t.widget as RichText).text.toPlainText()}"'
              ' rect=${_rectOf(t) == null ? '-' : _r(_rectOf(t)!)}',
        ];
        _note(
          '$name:   tooltip popup (_TabThumbnailBody) rect=${br == null ? '-' : _r(br)} '
          'texts=$bodyTexts tooltipShown=${bodyTexts.isNotEmpty}',
        );
      }
      for (final e in thumbs) {
        final img = (e.widget as RawImage).image;
        final rr = _rectOf(e);
        _note(
          '$name:   thumbnail RawImage rect=${rr == null ? '-' : _r(rr)} '
          'image=${img == null ? 'null' : '${img.width}x${img.height}'}',
        );
      }
      _note(
        '$name:   tooltip texts (new RichText with a tab title vs idle)=$extra '
        'allBookTexts=$now Tooltip widgets=$tooltips',
      );
      await _shot(tester, name);
    }

    _note('tab title layout: tab1 ${tabTitleInfo(t1)} ; tab2 ${tabTitleInfo(t2)}');
    await hover('hover_active_after2', r2, 'ACTIVE (${t2.title})');
    await hover('hover_inactive_after2', r1, 'INACTIVE visited (${t1.title})');

    // 3rd tab with a long title -> becomes the active tab; its title elides.
    final b3 = pick(_longTitle);
    final t3 = TextBookTab(book: b3, index: 0);
    tabs.add(AddTab(t3));
    await _waitUntil(
      tester,
      () => t3.bloc.state is TextBookLoaded,
      timeout: const Duration(minutes: 2),
    );
    await gesture.moveTo(rest);
    await _pumpFor(tester, const Duration(seconds: 4));
    final st3 = tabs.state;
    _note(
      'tabs open=${st3.tabs.length} titles=${st3.tabs.map((t) => t.title).toList()} '
      'currentTabIndex=${st3.currentTabIndex} active="${st3.tabs[st3.currentTabIndex].title}"',
    );
    if (st3.tabs.length != 3 || st3.currentTabIndex != 2) {
      _abort('unexpected tab state (long)', 8);
    }
    titles.add(t3.title);
    final r3 = stripRectOf(t3);
    if (r3 == null) _abort('long tab rect not found', 9);
    _note(
      'long tab "${t3.title}" (active) rect=${_r(r3)} '
      'stripTabs: tab1 ${_r(stripRectOf(t1)!)} tab2 ${_r(stripRectOf(t2)!)}',
    );
    _note('tab title layout: long tab ${tabTitleInfo(t3)}');
    final base3 = _bookTexts(titles);
    baseTexts
      ..clear()
      ..addAll(base3);
    _note('idle (3 tabs): RawImage=${find.byType(RawImage).evaluate().length} bookTexts=$base3');
    await hover('hover_active_long_after', r3, 'ACTIVE long-title (${t3.title})');
    await gesture.moveTo(rest);
    await _pumpFor(tester, const Duration(seconds: 1));
    await gesture.removePointer();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
