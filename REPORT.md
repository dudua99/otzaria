DONE

# Real-app screenshots for issue #6753 (PR Otzaria/otzaria#6823), run 3: DRAGGING the ACTIVE tab still shows its content image

Captured from the real Otzaria Linux desktop app (`flutter test integration_test/shots_6753_test.dart -d linux`, GTK runner on Xvfb :99 + openbox). shot_watch.sh grabbed the window with ImageMagick `import -window`. No widget-test rendering. The drag uses a real mouse pointer (TestGesture, PointerDeviceKind.mouse): press on the tab, move down in 34 steps out of the tab strip into the content area, keep the button held, pump 1.5 s, capture while still dragging, then cancel the pointer.

## Result
- **The drag preview of the ACTIVE tab "שמות" shows its content image in BEFORE and in AFTER.** In both phases `_MiniWindow`=1 and its `RawImage` holds a 1205x760 capture of the "שמות" content. Mean pixel difference against a fresh capture of the "שמות" content boundary is **0.00**. Against "בראשית" it is 9.70, and against the placeholder mock for "שמות" it is 8.35 (the mock has 0.02% ink pixels; the preview has 2.51%). So the preview is the real "שמות" text, not a mock.
- **BEFORE and AFTER are pixel-identical:** `compare -metric AE` gives 0 for the full windows, 0 for the preview crop, and 0 for the saved preview images. This fits the code: the fix only changes the HOVER tooltip of the selected tab (`TabThumbnailScope.selected` -> `cache: null`). The drag preview is built separately (`_DraggableTab._buildPreview` -> `_captureContent` -> `AppWindowKeys.tabContentBoundaries` -> `captureBoundary` -> `_setContentImage`) and never reads `TabThumbnailCache`.
- Sanity check (AFTER only): dragging the INACTIVE tab "בראשית" also shows its content image (diff 0.00 against "בראשית", 21.42 against "שמות"). Over the "שמות" content the split-pane drop highlight shows (`_DropPreview`=1). That highlight does not show when the active tab is dragged over its own content.
- `onTabSnapshot`: wired on the ReadingTabStrip (`onTabSnapshot != null` = true). On Linux, `RunnerWindowChannel.canDragTabsOut` is false: the native out-of-window preview and detaching into a new window are Windows multi-view only, so `crossWindowDrag.applySnapshot` throws the snapshot away. Without changing app code I could not check whether the callback was actually called. The in-window preview (`_setContentImage`) runs before it and does not depend on it.
- Every drag was cancelled with a pointer cancel. Afterwards there were still 2 tabs ([בראשית, שמות]), "שמות" was still active, and there was no detach, reorder or split (`detached=false`).

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0          12           0           3          15
/dev/vda        252G   26G   43G  38% /
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (3 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (19 days ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.100.1 (20ddd0171 2026-11-25)
cargo 1.100.1 (3acc79c0c 2026-11-05)
Ubuntu clang version 14.0.6
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
```
- Build host: NATIVE Ubuntu 24.04 (fresh machine, no chroot or docker), set up exactly as in SHOTS.md and prbody/6753-shots2. All CI "Build (Linux)" apt packages, clang/clang++ pointing to clang-14, and the CI env vars (CC/CXX/CFLAGS/CXXFLAGS/JAVA_HOME/WPE_SDK/PKG_CONFIG_PATH/LD_LIBRARY_PATH/LIBRARY_PATH).
- WPE runtime SDK 2.48.7 x86_64 in /opt/wpe-sdk (sha256 ca7e706c…4bcaf verified). api.github.com returned 403, so the script used its release-URL fallback. Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2, libavif15 0.11.1-1ubuntu2 and libdav1d6 1.0.0-2 from old-releases (lunar), plus libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF). From apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0. \`pkg-config --exists wpe-platform-2.0 wpe-webkit-2.0\` passed.
- \`rustup update stable\`. CMAKE_INSTALL_PREFIX set to the bundle in the CMakeCache that prepare_native_build_dependencies.py pre-creates.
- Locale he_IL.UTF-8 generated. Xvfb, openbox and flutter ran with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he. RUST_BACKTRACE and RUST_LIB_BACKTRACE were unset.

## Code
- BEFORE = upstream/dev `f4d9656d7a9dceb541d46d864c7f62bcd66972f7` ("Merge pull request #6366 …").
- AFTER = local branch `shots-after` `71fad68799a3425551b397aa92a3c68e8aef56bf`: the same upstream/dev plus clean cherry-picks (no conflicts) of 97a842595 -> 2b2cf466a, 69dfe4f94 -> 3491d5d44 and 671097647 -> 71fad6879 (branch fix/tab-thumbnail-skip-active-6753 @ 671097647). Never pushed. `git diff upstream-dev -- lib`: only reading_tab_strip.dart (+1) and tab_thumbnail_tooltip.dart.
- Same Flutter 3.50.1, same library and same window for both builds: 1280x800 at (0,0), DPR 1.0 (view 1280x800 physical), light theme.

## Library
- SeforimLibrary `v41-20261126162443`. DB parts sha256 9ab3a8f4…/ae0cd413… verified, whole file f768b8f8… verified -> `/root/.local/share/otzaria/books/seforim.db`. Index parts 7420c6d0…/bcaaf635… verified, whole file 2f5dbbec… verified -> `/root/.local/share/otzaria/index/` (53 files). `library_loaded.marker` touched.
- Guard: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) passed. 8270 text books.

## Hebrew UI / clean screen
- `keySettingsLanguage`=he, auto-index off, tour skipped (it was visible and was skipped), DEBUG banner off, light theme.
- Before every shot the log shows: nav rail he={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות all 1}, en={all 0}, hebrewUi=true, indexingTexts=[], progressIndicators=0, snackbars=0, dialogs=0. No FLUTTER ERROR lines. Both runs: "All tests passed!", rc=0.

## Geometry
- Tabs (RTL, 140 px each): בראשית L1003–R1143 (inactive), שמות L863–R1003 (ACTIVE). Press at the tab center (y=20), pointer held at (x, 380).
- The feedback layout box starts at the pointer (L933 T380 R1173 B571). It is drawn shifted by -0.5 of its width (FractionalTranslation), so on screen the mini window is about L813–R1053, T380–B571. It is a real tab head ("שמות") above the content RawImage (L813 T420 R1053 B571, 240 px wide, BoxFit.cover).

## PNGs (branch qa-shots/6753-real, new commit 6fcf0fc0107b540775a1fb210b58fb399837faa4 on top of b627735e4, fast-forward, at root)
```
drag_active_before.png          1280x800 143331B  window while dragging the ACTIVE tab "שמות", upstream/dev
drag_active_after.png           1280x800 143331B  same, upstream/dev + fix 671097647
drag_inactive_after.png         1280x800 146423B  AFTER, dragging the INACTIVE tab "בראשית" (sanity)
drag_active_before_after.png     608x230  23191B  crop 300x230+783+360 (preview area): BEFORE | 8px grey | AFTER
drag_active_before_content.png  1205x760 143835B  the exact ui.Image in the drag preview's RawImage (BEFORE)
drag_active_after_content.png   1205x760 143835B  same (AFTER)
drag_inactive_after_content.png 1205x760 169116B  same for the inactive-tab drag (AFTER)
```
`compare -metric AE`: drag_active_before vs drag_active_after = 0. Crop = 0. Content images = 0.
Older hover_* files on the branch were left as they were.

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
blocs ok
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false
text books in library: 8270
book "בראשית" matches=1 chosen categories=null
book "שמות" matches=1 chosen categories=null
tab1 loaded: title="בראשית" state=TextBookLoaded
tabs open=2 titles=[בראשית, שמות] currentTabIndex=1 active="שמות" screen=Screen.reading
TabThumbnailScope widgets=2 tab1 "בראשית" rect=L1003 T0 R1143 B40 tab2 "שמות" (active) rect=L863 T0 R1003 B40
ReadingTabStrip widgets=1 onTabSnapshot wired=true RunnerWindowChannel.canDragTabsOut=false (cross-window snapshot/detach is Windows multi-view only)
content boundary tab1 "בראשית": key=yes RenderTabContentBoundary attached=true size=1205x760 canCapture=false rect=non-finite(offscreen)
content boundary tab2 "שמות": key=yes RenderTabContentBoundary attached=true size=1205x760 canCapture=true rect=L0 T40 R1205 B800
drag_active_before: press on ACTIVE (שמות) tab at 933,20 currentTabIndex=1 active="שמות"
drag_active_before: dragging, pointer held at 933,380 (1.5s) -> _TabDragFeedback=1 _MiniWindow=1 paneDropPreview(split highlight)=0 tabs=2 currentTabIndex=1
drag_active_before:   drag preview rect=L933 T380 R1173 B571 texts=[שמות, ]
drag_active_before:   preview content RawImage rect=L813 T420 R1053 B571 image=1205x760
drag_active_before:   preview content pixels: meanLuma=241.8 inkPixels=2.51% colours4bit=56
drag_active_before:   vs fresh capture of "בראשית" content (1205x760): meanAbsDiff=9.70
drag_active_before:   vs fresh capture of "שמות" content (1205x760): meanAbsDiff=0.00
drag_active_before:   vs placeholder mock for "שמות" (1205x760): meanAbsDiff=8.35 placeholderPixels: meanLuma=249.3 inkPixels=0.02% colours4bit=32
pre-shot drag_active_before navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready drag_active_before window=1280x800 view=1280x800 dpr=1.0
drag_active_before: drag cancelled -> _TabDragFeedback=0 tabs=2 titles=[בראשית, שמות] currentTabIndex=1 active="שמות" detached=false
finished
```
watch.log (before):
```
11:18:31 watching /home/user/shots_before
11:19:52 captured drag_active_before wid=8388611 size=1280x800
11:19:55 finished
```

## [SHOTS] log — AFTER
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
ReadingTabStrip widgets=1 onTabSnapshot wired=true RunnerWindowChannel.canDragTabsOut=false (cross-window snapshot/detach is Windows multi-view only)
content boundary tab1 "בראשית": key=yes RenderTabContentBoundary attached=true size=1205x760 canCapture=false rect=non-finite(offscreen)
content boundary tab2 "שמות": key=yes RenderTabContentBoundary attached=true size=1205x760 canCapture=true rect=L0 T40 R1205 B800
drag_active_after: press on ACTIVE (שמות) tab at 933,20 currentTabIndex=1 active="שמות"
drag_active_after: dragging, pointer held at 933,380 (1.5s) -> _TabDragFeedback=1 _MiniWindow=1 paneDropPreview(split highlight)=0 tabs=2 currentTabIndex=1
drag_active_after:   drag preview rect=L933 T380 R1173 B571 texts=[שמות, ]
drag_active_after:   preview content RawImage rect=L813 T420 R1053 B571 image=1205x760
drag_active_after:   preview content pixels: meanLuma=241.8 inkPixels=2.51% colours4bit=56
drag_active_after:   vs fresh capture of "בראשית" content (1205x760): meanAbsDiff=9.70
drag_active_after:   vs fresh capture of "שמות" content (1205x760): meanAbsDiff=0.00
drag_active_after:   vs placeholder mock for "שמות" (1205x760): meanAbsDiff=8.35 placeholderPixels: meanLuma=249.3 inkPixels=0.02% colours4bit=32
pre-shot drag_active_after navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready drag_active_after window=1280x800 view=1280x800 dpr=1.0
drag_active_after: drag cancelled -> _TabDragFeedback=0 tabs=2 titles=[בראשית, שמות] currentTabIndex=1 active="שמות" detached=false
drag_inactive_after: press on INACTIVE (בראשית) tab at 1073,20 currentTabIndex=1 active="שמות"
drag_inactive_after: dragging, pointer held at 1073,380 (1.5s) -> _TabDragFeedback=1 _MiniWindow=1 paneDropPreview(split highlight)=1 tabs=2 currentTabIndex=1
drag_inactive_after:   drag preview rect=L1073 T380 R1313 B571 texts=[בראשית, ]
drag_inactive_after:   preview content RawImage rect=L953 T420 R1193 B571 image=1205x760
drag_inactive_after:   preview content pixels: meanLuma=240.0 inkPixels=3.19% colours4bit=57
drag_inactive_after:   vs fresh capture of "בראשית" content (1205x760): meanAbsDiff=0.00
drag_inactive_after:   vs fresh capture of "שמות" content (1205x760): meanAbsDiff=21.42
drag_inactive_after:   vs placeholder mock for "בראשית" (1205x760): meanAbsDiff=10.17 placeholderPixels: meanLuma=249.3 inkPixels=0.03% colours4bit=32
pre-shot drag_inactive_after navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready drag_inactive_after window=1280x800 view=1280x800 dpr=1.0
drag_inactive_after: drag cancelled -> _TabDragFeedback=0 tabs=2 titles=[בראשית, שמות] currentTabIndex=1 active="שמות" detached=false
finished
```
watch.log (after):
```
11:20:03 watching /home/user/shots_after
11:22:15 captured drag_active_after wid=8388611 size=1280x800
11:22:24 captured drag_inactive_after wid=8388611 size=1280x800
11:22:27 finished
```

## What did not go as planned
1. Fresh machine: everything was installed from scratch as described in SHOTS.md. No new problems. lunar .debs: the first URL (pool/main) gave 404 for two packages, and pool/universe worked. `flutter build linux --debug` ended with "File modified during build" (I wrote the test file while it was building), but it produced the bundle, and `flutter test -d linux` built fine afterwards.
2. First BEFORE attempt: the test crashed in its own logging helper (`_r` on a non-finite rect). The content boundary of the inactive tab is laid out offscreen, so `localToGlobal` is infinite. Nothing was captured. I fixed the helper (it now prints `non-finite(offscreen)`) and re-ran. The runs reported above are clean.
3. Linux has no cross-window tab drag (`canDragTabsOut` = false), so a tab dropped outside the window cannot detach here. The drag was cancelled with a pointer cancel instead of being released over the content area. Releasing there could have dropped the tab on a split-pane target.
4. App console line `[LibraryUpdate] … 403` (api.github.com is blocked). It appears only in the console; nothing showed on screen.

## Hebrew paragraph for a PR reply
```markdown
בדקתי את הגרירה באפליקציה האמיתית (בניית Linux על Xvfb, ספרייה v41, ממשק בעברית, חלון 1280×800). גררתי עם עכבר אמיתי את הכרטיסייה הפעילה ("שמות") מהרצועה אל אזור התוכן, וצילמתי בזמן שהכפתור עדיין לחוץ.

גם אחרי התיקון התמונה מופיעה בגרירה של הכרטיסייה הנוכחית. התיקון משנה רק את חלונית הריחוף (`TabThumbnailScope.selected`). תצוגת הגרירה מצלמת את התוכן בעצמה (`_captureContent` → `captureBoundary`) ולא קוראת מ-`TabThumbnailCache`. הצילומים לפני ואחרי זהים לגמרי, פיקסל בפיקסל, והתמונה בגרירה זהה לתוכן של "שמות" (לא מוק).

**לפני** (upstream/dev):
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/drag_active_before.png)

**אחרי** (upstream/dev + שלושת הקומיטים, עד 671097647):
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/drag_active_after.png)

השוואה מוגדלת של אזור הגרירה (משמאל לפני, מימין אחרי):
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/drag_active_before_after.png)

**אחרי**, גרירת כרטיסייה שאינה פעילה ("בראשית"), לבדיקה: גם כאן התמונה מוצגת.
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6753-real/drag_inactive_after.png)
```

## Test file used (local only, integration_test/shots_6753_test.dart)
```dart
// Local-only helper for the #6753 screenshots, run 3 (never committed).
// Drives the real Otzaria Linux app: two book tabs, a real mouse DRAG of the
// active tab (and, in AFTER, of the inactive tab) out of the strip into the
// content area; shot_watch.sh captures the window while the pointer is held.
// Run: flutter test integration_test/shots_6753_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'dart:ui' show PlatformDispatcher, PointerDeviceKind;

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
import 'package:otzaria/navigation/view/reading_tab_strip.dart';
import 'package:otzaria/core/windowing/runner_window_channel.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/tabs/models/tab.dart';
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

String _r(Rect r) => !(r.left.isFinite && r.top.isFinite && r.right.isFinite && r.bottom.isFinite)
    ? 'non-finite(offscreen)'
    : 'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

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

  testWidgets('drag preview of the active tab (#6753) $_phase', timeout: Timeout.none, (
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

    const rest = Offset(640, 600);
    final strips = find.byType(ReadingTabStrip).evaluate().toList();
    final snapWired = strips.isNotEmpty &&
        (strips.first.widget as ReadingTabStrip).onTabSnapshot != null;
    _note(
      'ReadingTabStrip widgets=${strips.length} onTabSnapshot wired=$snapWired '
      'RunnerWindowChannel.canDragTabsOut=${RunnerWindowChannel.canDragTabsOut} '
      '(cross-window snapshot/detach is Windows multi-view only)',
    );

    final boundaries = AppWindowKeys.of(ctx).tabContentBoundaries;
    String boundaryInfo(Object tab) {
      final key = boundaries.maybeKeyFor(tab);
      final ro = key?.currentContext?.findRenderObject();
      if (key == null) return 'key=none';
      if (ro is! RenderRepaintBoundary) return 'key=yes renderObject=${ro?.runtimeType}';
      final can = ro is RenderTabContentBoundary ? ro.canCapture : null;
      return 'key=yes ${ro.runtimeType} attached=${ro.attached} '
          'size=${ro.hasSize ? '${ro.size.width.round()}x${ro.size.height.round()}' : '-'} '
          'canCapture=$can rect=${ro.hasSize ? _r(ro.localToGlobal(Offset.zero) & ro.size) : '-'}';
    }

    _note('content boundary tab1 "${t1.title}": ${boundaryInfo(t1)}');
    _note('content boundary tab2 "${t2.title}": ${boundaryInfo(t2)}');

    Future<Uint8List?> rgba(ui.Image img) async {
      final bd = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
      return bd?.buffer.asUint8List();
    }

    // Stats of an RGBA buffer: mean luminance, share of "ink" pixels
    // (much darker than the page), number of distinct 4-bit colours.
    String stats(Uint8List px) {
      var sum = 0.0;
      var ink = 0;
      final colors = <int>{};
      final n = px.length ~/ 4;
      for (var i = 0; i < n; i++) {
        final r = px[i * 4], g = px[i * 4 + 1], b = px[i * 4 + 2];
        final l = 0.299 * r + 0.587 * g + 0.114 * b;
        sum += l;
        if (l < 110) ink++;
        colors.add(((r >> 4) << 8) | ((g >> 4) << 4) | (b >> 4));
      }
      return 'meanLuma=${(sum / n).toStringAsFixed(1)} '
          'inkPixels=${(100 * ink / n).toStringAsFixed(2)}% colours4bit=${colors.length}';
    }

    // Mean absolute RGB difference (0..255) over the common area.
    double diff(Uint8List a, int aw, int ah, Uint8List b, int bw, int bh) {
      final w = aw < bw ? aw : bw;
      final h = ah < bh ? ah : bh;
      var s = 0;
      for (var y = 0; y < h; y++) {
        for (var x = 0; x < w; x++) {
          final i = (y * aw + x) * 4, j = (y * bw + x) * 4;
          s += (a[i] - b[j]).abs() + (a[i + 1] - b[j + 1]).abs() + (a[i + 2] - b[j + 2]).abs();
        }
      }
      return s / (w * h * 3);
    }

    Future<void> drag(String name, Rect r, OpenedTab tab, String which) async {
      final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
      final start = r.center;
      await g.addPointer(location: rest);
      await _pumpFor(tester, const Duration(milliseconds: 500));
      await g.moveTo(start);
      await _pumpFor(tester, const Duration(milliseconds: 800));
      final before = tabs.state;
      _note(
        '$name: press on $which tab at ${start.dx.round()},${start.dy.round()} '
        'currentTabIndex=${before.currentTabIndex} active="${before.tabs[before.currentTabIndex].title}"',
      );
      await g.down(start);
      await tester.pump(const Duration(milliseconds: 50));
      // Move down out of the strip into the content area, in small steps.
      final end = Offset(start.dx, 380);
      const steps = 34;
      for (var i = 1; i <= steps; i++) {
        await g.moveTo(Offset.lerp(start, end, i / steps)!);
        await tester.pump(const Duration(milliseconds: 30));
      }
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      final feedbacks = find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == '_TabDragFeedback',
      );
      final minis = find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == '_MiniWindow',
      );
      final fb = feedbacks.evaluate().toList();
      final mw = minis.evaluate().toList();
      final dropPreviews = find
          .byWidgetPredicate((w) => w.runtimeType.toString() == '_DropPreview')
          .evaluate()
          .length;
      final st = tabs.state;
      _note(
        '$name: dragging, pointer held at ${end.dx.round()},${end.dy.round()} (1.5s) -> '
        '_TabDragFeedback=${fb.length} _MiniWindow=${mw.length} '
        'paneDropPreview(split highlight)=$dropPreviews tabs=${st.tabs.length} '
        'currentTabIndex=${st.currentTabIndex}',
      );
      for (final f in fb) {
        final fr = _rectOf(f);
        final texts = [
          for (final t in find
              .descendant(of: find.byWidget(f.widget), matching: find.byType(RichText))
              .evaluate())
            (t.widget as RichText).text.toPlainText().trim(),
        ]..removeWhere((t) => t.isEmpty);
        _note('$name:   drag preview rect=${fr == null ? '-' : _r(fr)} texts=$texts');
      }
      if (mw.isEmpty) {
        _note('$name:   NO content image in the drag preview (tab head only)');
      }
      for (final m in mw) {
        final raws = find
            .descendant(of: find.byWidget(m.widget), matching: find.byType(RawImage))
            .evaluate()
            .toList();
        for (final e in raws) {
          final img = (e.widget as RawImage).image;
          final rr = _rectOf(e);
          _note(
            '$name:   preview content RawImage rect=${rr == null ? '-' : _r(rr)} '
            'image=${img == null ? 'null' : '${img.width}x${img.height}'}',
          );
          if (img == null) continue;
          final px = await rgba(img);
          if (px == null) continue;
          _note('$name:   preview content pixels: ${stats(px)}');
          // Save the exact image the drag preview shows.
          final png = await img.toByteData(format: ui.ImageByteFormat.png);
          if (png != null) {
            File('$_dir/${name}_content.png').writeAsBytesSync(png.buffer.asUint8List());
          }
          // Compare with a fresh capture of each tab's content boundary and
          // with the placeholder mock the code would draw instead.
          for (final other in [t1, t2]) {
            final key = boundaries.maybeKeyFor(other);
            final ro = key?.currentContext?.findRenderObject();
            if (key == null || ro is! RenderRepaintBoundary || !ro.hasSize) {
              _note('$name:   vs fresh capture of "${other.title}": no boundary');
              continue;
            }
            final ratio = img.width / ro.size.width;
            final fresh = await captureBoundary(key, ratio);
            if (fresh == null) {
              _note('$name:   vs fresh capture of "${other.title}": capture failed');
              continue;
            }
            final fp = await rgba(fresh);
            final d = fp == null ? -1 : diff(px, img.width, img.height, fp, fresh.width, fresh.height);
            _note(
              '$name:   vs fresh capture of "${other.title}" content (${fresh.width}x${fresh.height}): '
              'meanAbsDiff=${d.toStringAsFixed(2)}',
            );
            fresh.dispose();
          }
          final theme = Theme.of(strips.first);
          final ph = await composeTabContentPlaceholder(
            title: tab.title,
            icon: Icons.menu_book,
            background: theme.colorScheme.surface,
            foreground: theme.colorScheme.onSurface,
            logicalSize: Size(img.width.toDouble(), img.height.toDouble()),
            captureRatio: 1,
            rtl: true,
          );
          if (ph != null) {
            final pp = await rgba(ph);
            if (pp != null) {
              _note(
                '$name:   vs placeholder mock for "${tab.title}" (${ph.width}x${ph.height}): '
                'meanAbsDiff=${diff(px, img.width, img.height, pp, ph.width, ph.height).toStringAsFixed(2)} '
                'placeholderPixels: ${stats(pp)}',
              );
            }
            ph.dispose();
          }
        }
      }
      await _shot(tester, name);
      // Cancel the drag (pointer cancel, as when the OS takes the pointer):
      // no drop on the split targets, no reorder, no new window.
      await g.cancel();
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      final after = tabs.state;
      _note(
        '$name: drag cancelled -> _TabDragFeedback=${feedbacks.evaluate().length} '
        'tabs=${after.tabs.length} titles=${after.tabs.map((t) => t.title).toList()} '
        'currentTabIndex=${after.currentTabIndex} active="${after.tabs[after.currentTabIndex].title}" '
        'detached=${after.tabs.length != before.tabs.length}',
      );
      await g.removePointer();
      await _pumpFor(tester, const Duration(milliseconds: 800));
    }

    if (_phase == 'before') {
      await drag('drag_active_before', r2, t2, 'ACTIVE (${t2.title})');
    } else {
      await drag('drag_active_after', r2, t2, 'ACTIVE (${t2.title})');
      final st = tabs.state;
      if (st.currentTabIndex != 1) _abort('active tab changed after drag', 10);
      await drag('drag_inactive_after', stripRectOf(t1)!, t1, 'INACTIVE (${t1.title})');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
