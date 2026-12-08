DONE

# Real-app screenshots for #6751 (fix/resize-handle-content-scrollbar-6751b) — Linux

Real Otzaria Linux desktop binary (`flutter test integration_test/shots_6751b_test.dart -d linux`), Xvfb :99 1920x1080x24 + openbox, window captured by shot_watch.sh (ImageMagick import). No widget-test rendering.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
nproc=4
               total        used        free      shared  buff/cache   available
Mem:              15           2           4           0           8          13
/dev/vda        252G   32G   38G  46% /
uid=0 sudo-ok
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.97.0 (2d8144b78 2026-07-07)
Ubuntu clang version 14.0.6
WPE SDK 2.48.7 x86_64 (sha256 ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf, via the script's release-URL fallback; api.github.com 403) in /opt/wpe-sdk
+ lunar libicu72 72.1-3ubuntu2 (pool/main), libavif15 0.11.1-1ubuntu2 and libdav1d6 1.0.0-2 (both pool/UNIVERSE on old-releases) + libjpeg.so.62 from libjpeg-turbo 2.1.5 (-DWITH_SIMD=OFF) into /opt/wpe-sdk/lib
noble apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0 clang-14 (alternatives) openjdk-17 xvfb openbox imagemagick xdotool fonts-noto-core locales(he_IL.UTF-8)
fc-match: NotoSansHebrew-Regular.ttf "Noto Sans Hebrew" "Regular"
LANG=LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE/RUST_LIB_BACKTRACE unset; CMAKE_INSTALL_PREFIX in the prepared CMakeCache set to <worktree>/build/linux/x64/debug/bundle
```
Library v41-20261126162443: DB parts + index parts sha256 verified (all four match SHOTS.md; whole index archive 2f5dbbec...eb467 matches), DB -> ~/.local/share/otzaria/books/seforim.db, index -> ~/.local/share/otzaria/index, library_loaded.marker.

## Code
- BEFORE = upstream/dev 3c7da6fac43bc406153ac0f0c92f6a22b4b648d4 (worktree /home/user/shots_before)
- AFTER = d88616610ab554d71079bd0771478bd693d24fdb = dev 3c7da6fac + test 16a6984cb + fix d88616610 (worktree /home/user/shots_after)
- Window 1280x800, DPR 1.0, Hebrew UI, light theme, DEBUG banner off, tour skipped, auto-index off.

## State and steps (identical in both phases)
Open בראשית (TextBookTab index 0) in the reading view; ToggleLeftPane(true) -> the navigation pane (NavSidePanel -> AdaptiveSidePane alignment centerEnd, attachToTopEdge=true, floatOverContent=false, paneWidth 300) docked side by side on the RIGHT of the text (paneContent L905..R1205, content scrollable L0..R893, the content's ScrollablePositionedListScrollbar track L893..R905 between them).
The content's scrollbar is ScrollablePositionedListScrollbar (not a Material ScrollbarPainter), so the thumb is found by its key; the content edge = the track's right edge (905). Thumb point = (contentRight-4, contentTop+30) = (901,126), which is on the thumb (thumb rect L895 T96 R903 B130.9) in both phases.
Hit test with RendererBinding.hitTestInView, first MouseTrackerAnnotation with a non-defer cursor. Mouse gesture: hover (901,126), down, 30 x moveBy(0,10) = 300px down, up.

## Result
| | BEFORE (dev) | AFTER (fix) |
|---|---|---|
| ResizableDragHandle rect | L885 T96 R909 B800 (w24, default hitSize) | L905 T96 R909 B800 (w4, hitSize=4.0) |
| handle overlaps content scrollable (L0..R893) | yes, L885..R893 (8px) | no |
| handle overlaps scrollbar track (L893..R905) / thumb | yes, the whole 12px track / yes | no / no |
| cursor at thumb point (901,126) | SystemMouseCursor(resizeColumn), handle in hit path | basic (no non-defer annotation), handle not in path |
| content before drag | pixels 0.0, tab.index 0 | pixels 0.0, tab.index 0 |
| content after drag | pixels 0.0, tab.index 0 (NOT scrolled) | pixels 37952.2, tab.index 728 (scrolled) |
| pane width before/after | 300 / 300 | 300 / 300 |

Note on the expectation "BEFORE = pane wider": the drag is purely vertical (300px down, dx=0) and the handle resizes horizontally only, so in BEFORE the handle swallowed the drag but the pane width stayed 300 (delta.dx=0). What BEFORE shows is: resize cursor over the thumb and no scrolling at all. A real hand drag with some horizontal drift would also resize the pane; that was not simulated.

Observation for the reviewer (AFTER): for this attached nav pane the gap between pane and content is 0, so the fix leaves the handle only its inner reach (hitSize 4px, x 905..909, inside the pane edge). The mouse grab strip for resizing this pane went from 24px to 4px. Cursor/resizing on that 4px strip was not exercised in this run.

## PNGs (qa-shots/6751b-real 3535b5ef44b061175c8b01338be34b74138e6faa)
```
before_drag.png 1280x800 164302B
after_drag.png 1280x800 212490B
scrollbar_before_after.png 648x420 50620B
```
scrollbar_before_after.png = crop 320x420+745+40 of before_drag.png (left) | 8px grey separator | same crop of after_drag.png (right).

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false sidebarWidth=300.0
book "בראשית" matches=1 categories=null
book loaded: title="בראשית" showLeftPane=false lines=1584
showLeftPane=true
NavSidePanel widgets=1 AdaptiveSidePane widgets=2; nav pane: alignment=AlignmentDirectional.centerEnd attachToTopEdge=true floatOverContent=false isOpen=true isResizable=true paneWidth=300.0 min/max=200.0/600.0 minMain=520.0 rect=L0.0 T96.0 R1205.0 B800.0 (w1205.0)
layout: paneContent rect=L905.0 T96.0 R1205.0 B800.0 (w300.0) content scrollable rect=L0.0 T96.0 R893.0 B795.0 (w893.0) wide(side-by-side, pane right of content)=true window=Size(1280.0, 800.0)
ResizableDragHandle count=1 rect=L885.0 T96.0 R909.0 B800.0 (w24.0) hitSize=null
handle overlaps content scrollable: true intersection=L885.0 T96.0 R893.0 B795.0 (w8.0)
ScrollbarPainter CustomPaint rect=L1206.0 T40.0 R1280.0 B800.0 (w74.0) thumbColor=Color(alpha: 0.1020, red: 0.1255, green: 0.1059, blue: 0.0745, colorSpace: ColorSpace.sRGB)
ScrollbarPainter CustomPaint rect=L905.0 T200.0 R1205.0 B800.0 (w300.0) thumbColor=Color(alpha: 0.1020, red: 0.1255, green: 0.1059, blue: 0.0745, colorSpace: ColorSpace.sRGB)
content ScrollbarPainter found=false rect=-
ScrollablePositionedListScrollbar track rect=L893.0 T96.0 R905.0 B795.0 (w12.0)
ScrollablePositionedListScrollbar thumb rect=L895.0 T96.0 R903.0 B130.9 (w8.0)
content scrollbar thumb rect=L895.0 T96.0 R903.0 B130.9 (w8.0)
thumb y range: 96.0..130.0
content incl. scrollbar track: right edge=905.0 track=L893.0 T96.0 R905.0 B795.0 (w12.0)
handle overlaps scrollbar track: true intersection=L893.0 T96.0 R905.0 B795.0 (w12.0); overlaps thumb: true
drag point: spec=(901.0,126.0) used=(901.0,126.0)
hit @(904.0,126.0): cursor=SystemMouseCursor(resizeColumn) (RenderMouseRegion) handleInPath=true annotations=[RenderMouseRegion:SystemMouseCursor(resizeColumn), RenderMouseRegion:defer]
hit @(901.0,126.0): cursor=SystemMouseCursor(resizeColumn) (RenderMouseRegion) handleInPath=true annotations=[RenderMouseRegion:SystemMouseCursor(resizeColumn), RenderMouseRegion:defer]
hit @(897.0,126.0): cursor=SystemMouseCursor(resizeColumn) (RenderMouseRegion) handleInPath=true annotations=[RenderMouseRegion:SystemMouseCursor(resizeColumn), RenderMouseRegion:defer]
hit @(893.0,126.0): cursor=SystemMouseCursor(resizeColumn) (RenderMouseRegion) handleInPath=true annotations=[RenderMouseRegion:SystemMouseCursor(resizeColumn), RenderMouseRegion:defer]
hit @(889.0,126.0): cursor=SystemMouseCursor(resizeColumn) (RenderMouseRegion) handleInPath=true annotations=[RenderMouseRegion:SystemMouseCursor(resizeColumn), RenderMouseRegion:defer]
hit @(885.0,126.0): cursor=SystemMouseCursor(resizeColumn) (RenderMouseRegion) handleInPath=true annotations=[RenderMouseRegion:SystemMouseCursor(resizeColumn), RenderMouseRegion:defer]
hit @(879.0,126.0): cursor=basic (no annotation) handleInPath=false annotations=[RenderMouseRegion:defer]
THUMB POINT p=(901.0,126.0) onThumb=true topmost cursor=SystemMouseCursor(resizeColumn) (RenderMouseRegion) handleInPath=true
BEFORE DRAG: content pixels=0.0 min/max=0.0/76437.0 tab.index=0 anchor=ReadingAnchor(0+0.43933333333333335 @ 0.05) paneContentWidth=300.0 paneWidget.paneWidth=300.0 settings.sidebarWidth=300.0 handle=L885.0 T96.0 R909.0 B800.0 (w24.0)
hovering p: topmost cursor=SystemMouseCursor(resizeColumn) (RenderMouseRegion) activeCursor=null
DURING DRAG (pointer down, moved +300): content pixels=0.0 min/max=0.0/76437.0 tab.index=0 anchor=ReadingAnchor(0+0.43933333333333335 @ 0.05) paneContentWidth=300.0 paneWidget.paneWidth=300.0 settings.sidebarWidth=300.0 handle=L885.0 T96.0 R909.0 B800.0 (w24.0)
AFTER DRAG: content pixels=0.0 min/max=0.0/76437.0 tab.index=0 anchor=ReadingAnchor(0+0.43933333333333335 @ 0.05) paneContentWidth=300.0 paneWidget.paneWidth=300.0 settings.sidebarWidth=300.0 handle=L885.0 T96.0 R909.0 B800.0 (w24.0)
before/drag navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot drag navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready drag window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log before
```
13:57:52 watching /tmp/shots_6751b_before
13:59:02 captured drag wid=8388611 size=1280x800
13:59:02 finished
```
## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false sidebarWidth=300.0
book "בראשית" matches=1 categories=null
book loaded: title="בראשית" showLeftPane=false lines=1584
showLeftPane=true
NavSidePanel widgets=1 AdaptiveSidePane widgets=2; nav pane: alignment=AlignmentDirectional.centerEnd attachToTopEdge=true floatOverContent=false isOpen=true isResizable=true paneWidth=300.0 min/max=200.0/600.0 minMain=520.0 rect=L0.0 T96.0 R1205.0 B800.0 (w1205.0)
layout: paneContent rect=L905.0 T96.0 R1205.0 B800.0 (w300.0) content scrollable rect=L0.0 T96.0 R893.0 B795.0 (w893.0) wide(side-by-side, pane right of content)=true window=Size(1280.0, 800.0)
ResizableDragHandle count=1 rect=L905.0 T96.0 R909.0 B800.0 (w4.0) hitSize=4.0
handle overlaps content scrollable: false 
ScrollbarPainter CustomPaint rect=L1206.0 T40.0 R1280.0 B800.0 (w74.0) thumbColor=Color(alpha: 0.1020, red: 0.1255, green: 0.1059, blue: 0.0745, colorSpace: ColorSpace.sRGB)
ScrollbarPainter CustomPaint rect=L905.0 T200.0 R1205.0 B800.0 (w300.0) thumbColor=Color(alpha: 0.1020, red: 0.1255, green: 0.1059, blue: 0.0745, colorSpace: ColorSpace.sRGB)
content ScrollbarPainter found=false rect=-
ScrollablePositionedListScrollbar track rect=L893.0 T96.0 R905.0 B795.0 (w12.0)
ScrollablePositionedListScrollbar thumb rect=L895.0 T96.0 R903.0 B130.9 (w8.0)
content scrollbar thumb rect=L895.0 T96.0 R903.0 B130.9 (w8.0)
thumb y range: 96.0..130.0
content incl. scrollbar track: right edge=905.0 track=L893.0 T96.0 R905.0 B795.0 (w12.0)
handle overlaps scrollbar track: false ; overlaps thumb: false
drag point: spec=(901.0,126.0) used=(901.0,126.0)
hit @(904.0,126.0): cursor=basic (no annotation) handleInPath=false annotations=[RenderMouseRegion:defer, RenderMouseRegion:defer]
hit @(901.0,126.0): cursor=basic (no annotation) handleInPath=false annotations=[RenderMouseRegion:defer, RenderMouseRegion:defer]
hit @(897.0,126.0): cursor=basic (no annotation) handleInPath=false annotations=[RenderMouseRegion:defer, RenderMouseRegion:defer]
hit @(893.0,126.0): cursor=basic (no annotation) handleInPath=false annotations=[RenderMouseRegion:defer, RenderMouseRegion:defer]
hit @(889.0,126.0): cursor=basic (no annotation) handleInPath=false annotations=[RenderMouseRegion:defer]
hit @(885.0,126.0): cursor=basic (no annotation) handleInPath=false annotations=[RenderMouseRegion:defer]
hit @(879.0,126.0): cursor=basic (no annotation) handleInPath=false annotations=[RenderMouseRegion:defer]
THUMB POINT p=(901.0,126.0) onThumb=true topmost cursor=basic (no annotation) handleInPath=false
BEFORE DRAG: content pixels=0.0 min/max=0.0/84303.0 tab.index=0 anchor=ReadingAnchor(0+0.43933333333333335 @ 0.05) paneContentWidth=300.0 paneWidget.paneWidth=300.0 settings.sidebarWidth=300.0 handle=L905.0 T96.0 R909.0 B800.0 (w4.0)
hovering p: topmost cursor=basic (no annotation) activeCursor=null
DURING DRAG (pointer down, moved +300): content pixels=37952.2 min/max=0.0/83734.0 tab.index=728 anchor=ReadingAnchor(728+0.13092105263157897 @ 0.05) paneContentWidth=300.0 paneWidget.paneWidth=300.0 settings.sidebarWidth=300.0 handle=L905.0 T96.0 R909.0 B800.0 (w4.0)
AFTER DRAG: content pixels=37952.2 min/max=0.0/83734.0 tab.index=728 anchor=ReadingAnchor(728+0.13092105263157897 @ 0.05) paneContentWidth=300.0 paneWidget.paneWidth=300.0 settings.sidebarWidth=300.0 handle=L905.0 T96.0 R909.0 B800.0 (w4.0)
after/drag navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot drag navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready drag window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log after
```
13:59:05 watching /tmp/shots_6751b_after
14:01:55 captured drag wid=8388611 size=1280x800
14:01:55 finished
```
## What did not go as planned
- libavif15 and libdav1d6 are in pool/universe on old-releases.ubuntu.com (pool/main 404).
- First BEFORE runs (not used) looked for a Material ScrollbarPainter for the content and found none; the reader uses ScrollablePositionedListScrollbar (track/thumb keys). Then the first key-based run filtered the thumb against the scrollable rect, which excludes the 12px track. The test was fixed and BEFORE re-run; the logs above are of the final test file, which both phases used.
- `flutter build linux --debug` printed "File modified during build. Build must be rerun." (the test file was copied in meanwhile) but finished OK; flutter test rebuilt.
- MouseTracker.debugDeviceActiveCursor(0) returned null (test gesture uses another device id); the cursor is taken from the hit test.

## Test file (local only, integration_test/shots_6751b_test.dart)
```dart
// Local-only helper for the #6751 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6751b_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';
import 'package:otzaria/widgets/layout/resizable_drag_handle.dart';
import 'package:otzaria/widgets/navigation/nav_panel_search.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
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
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 && dialogs <= 1;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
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

String _r(Rect? r) => r == null
    ? '-'
    : !r.isFinite
    ? 'nonFinite'
    : 'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)} (w${r.width.toStringAsFixed(1)})';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

Rect? _firstRect(Finder f) {
  final els = f.evaluate().toList();
  return els.isEmpty ? null : _rectOf(els.first);
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

/// כל ה-MouseTrackerAnnotation בנקודה, לפי סדר הבדיקה (העליון ראשון).
List<String> _annotationsAt(WidgetTester tester, Offset p) {
  final result = HitTestResult();
  RendererBinding.instance.hitTestInView(result, p, tester.view.viewId);
  final out = <String>[];
  for (final e in result.path) {
    final t = e.target;
    if (t is MouseTrackerAnnotation) {
      final a = t as MouseTrackerAnnotation;
      out.add('${t.runtimeType}:${a.cursor}');
    }
  }
  return out;
}

String _effectiveCursor(WidgetTester tester, Offset p) {
  final result = HitTestResult();
  RendererBinding.instance.hitTestInView(result, p, tester.view.viewId);
  for (final e in result.path) {
    final t = e.target;
    if (t is MouseTrackerAnnotation) {
      final c = (t as MouseTrackerAnnotation).cursor;
      if (c != MouseCursor.defer) return '$c (${t.runtimeType})';
    }
  }
  return 'basic (no annotation)';
}

bool _handleInPath(WidgetTester tester, Offset p) {
  final handles = find.byType(ResizableDragHandle).evaluate().toList();
  final result = HitTestResult();
  RendererBinding.instance.hitTestInView(result, p, tester.view.viewId);
  final targets = result.path.map((e) => e.target).toSet();
  for (final h in handles) {
    var found = false;
    void visit(Element el) {
      final ro = el.renderObject;
      if (ro != null && targets.contains(ro)) found = true;
      if (!found) el.visitChildren(visit);
    }
    visit(h);
    if (found) return true;
  }
  return false;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('pane handle vs content scrollbar (#6751) $_phase', timeout: Timeout.none, (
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
    _note('tabs closed; open=${tabs.state.tabs.length} dark=${settings.state.isDarkMode} sidebarWidth=${settings.state.sidebarWidth}');

    final library = await DataRepository.instance.library;
    final texts = library.getAllBooks().whereType<TextBook>().toList();
    final m = texts.where((b) => b.title == 'בראשית').toList();
    if (m.isEmpty) _abort('book not found', 4);
    final book = m.first;
    _note('book "${book.title}" matches=${m.length} categories=${book.heCategories}');
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    final tab = TextBookTab(book: book, index: 0);
    tabs.add(AddTab(tab));
    await _waitUntil(
      tester,
      () => tab.bloc.state is TextBookLoaded,
      timeout: const Duration(minutes: 2),
    );
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 3));
    final st0 = tab.bloc.state as TextBookLoaded;
    _note('book loaded: title="${tab.title}" showLeftPane=${st0.showLeftPane} lines=${st0.content.length}');
    if (!st0.showLeftPane) {
      tab.bloc.add(const ToggleLeftPane(true));
    }
    await _pumpFor(tester, const Duration(seconds: 4));
    final st1 = tab.bloc.state as TextBookLoaded;
    _note('showLeftPane=${st1.showLeftPane}');

    // ---- the nav pane and the content
    final navPanels = find.byType(NavSidePanel).evaluate().toList();
    final panes = find.byType(AdaptiveSidePane).evaluate().toList();
    Element? found;
    for (final e in panes) {
      if (find.descendant(of: find.byElementPredicate((x) => x == e), matching: find.byType(NavPanelSearchScope)).evaluate().isNotEmpty) {
        found = e;
      }
    }
    if (found == null) _abort('nav AdaptiveSidePane not found', 6);
    final Element paneEl = found;
    final pw = paneEl.widget as AdaptiveSidePane;
    final paneRect = _rectOf(paneEl);
    _note(
      'NavSidePanel widgets=${navPanels.length} AdaptiveSidePane widgets=${panes.length}; nav pane: '
      'alignment=${pw.alignment} attachToTopEdge=${pw.attachToTopEdge} floatOverContent=${pw.floatOverContent} '
      'isOpen=${pw.isOpen} isResizable=${pw.isResizable} paneWidth=${pw.paneWidth} '
      'min/max=${pw.minPaneWidth}/${pw.maxPaneWidth} minMain=${pw.minMainContentWidth} rect=${_r(paneRect)}',
    );

    Rect? paneContentRect() => _firstRect(
      find.descendant(of: find.byElementPredicate((x) => x == paneEl), matching: find.byType(NavPanelSearchScope)),
    );

    // the content list: the biggest vertical Scrollable inside the pane host
    // that does not sit inside the pane content.
    ScrollableState? contentScroll() {
      final paneContent = find.descendant(of: find.byElementPredicate((x) => x == paneEl), matching: find.byType(NavPanelSearchScope));
      final inPane = find.descendant(of: paneContent, matching: find.byType(Scrollable)).evaluate().toSet();
      ScrollableState? best;
      double bestArea = 0;
      for (final e in find.descendant(of: find.byElementPredicate((x) => x == paneEl), matching: find.byType(Scrollable)).evaluate()) {
        if (inPane.contains(e)) continue;
        final s = (e as StatefulElement).state as ScrollableState;
        if (s.axisDirection != AxisDirection.down && s.axisDirection != AxisDirection.up) continue;
        final r = _rectOf(e);
        if (r == null) continue;
        final a = r.width * r.height;
        if (a > bestArea) {
          bestArea = a;
          best = s;
        }
      }
      return best;
    }

    final cs = contentScroll();
    if (cs == null) _abort('content scrollable not found', 7);
    final contentRect = _rectOf(cs.context as Element)!;
    final handles = find.byType(ResizableDragHandle).evaluate().toList();
    final handleRect = handles.isEmpty ? null : _rectOf(handles.first);
    final pcr = paneContentRect();
    final wide = pcr != null && pcr.left >= contentRect.right - 0.5 && !pw.floatOverContent;
    _note(
      'layout: paneContent rect=${_r(pcr)} content scrollable rect=${_r(contentRect)} '
      'wide(side-by-side, pane right of content)=$wide window=${(await windowManager.getSize())}',
    );
    _note('ResizableDragHandle count=${handles.length} rect=${_r(handleRect)} '
        'hitSize=${handles.isEmpty ? '-' : (handles.first.widget as ResizableDragHandle).hitSize}');
    final overlap = handleRect != null && handleRect.overlaps(contentRect);
    final ov = overlap ? handleRect.intersect(contentRect) : null;
    _note('handle overlaps content scrollable: $overlap ${ov == null ? '' : 'intersection=${_r(ov)}'}');
    if (!wide) _abort('pane is not docked side by side on the right', 8);

    // scrollbar painter of the content (thumb hit test)
    ScrollbarPainter? painter;
    Rect? painterRect;
    for (final e in find.byType(CustomPaint).evaluate()) {
      final fp = (e.widget as CustomPaint).foregroundPainter;
      if (fp is! ScrollbarPainter) continue;
      final r = _rectOf(e);
      if (r == null) continue;
      _note('ScrollbarPainter CustomPaint rect=${_r(r)} thumbColor=${fp.color}');
      if ((r.right - contentRect.right).abs() < 12 && r.overlaps(contentRect) && r.height > 300) {
        painter = fp;
        painterRect = r;
      }
    }
    _note('content ScrollbarPainter found=${painter != null} rect=${_r(painterRect)}');
    final thumbYs = <double>[];
    final tracks = find.byKey(ScrollablePositionedListScrollbar.trackKey).evaluate().toList();
    final thumbs = find.byKey(ScrollablePositionedListScrollbar.thumbKey).evaluate().toList();
    Rect? thumbRect;
    for (final e in tracks) {
      _note('ScrollablePositionedListScrollbar track rect=${_r(_rectOf(e))}');
    }
    for (final e in thumbs) {
      final r = _rectOf(e);
      _note('ScrollablePositionedListScrollbar thumb rect=${_r(r)}');
      if (r != null && r.left >= contentRect.right - 2 && r.left < contentRect.right + 14 && r.top >= contentRect.top - 1) thumbRect = r;
    }
    _note('content scrollbar thumb rect=${_r(thumbRect)}');
    if (thumbRect != null) {
      for (var y = thumbRect.top.ceilToDouble(); y <= thumbRect.bottom; y += 1) {
        thumbYs.add(y);
      }
    }
    _note('thumb y range: ${thumbYs.isEmpty ? 'none' : '${thumbYs.first}..${thumbYs.last}'}');

    Rect? trackRect;
    for (final e in tracks) {
      final r = _rectOf(e);
      if (r != null && thumbRect != null && r.contains(thumbRect.center)) trackRect = r;
    }
    // the content edge = the right edge of the content's scrollbar track
    final contentRight = trackRect?.right ?? contentRect.right;
    _note('content incl. scrollbar track: right edge=$contentRight track=${_r(trackRect)}');
    if (handleRect != null && trackRect != null) {
      _note('handle overlaps scrollbar track: ${handleRect.overlaps(trackRect)} '
          '${handleRect.overlaps(trackRect) ? 'intersection=${_r(handleRect.intersect(trackRect))}' : ''}; '
          'overlaps thumb: ${thumbRect != null && handleRect.overlaps(thumbRect)}');
    }
    final p0 = Offset(contentRight - 4, contentRect.top + 30);
    final p = thumbYs.isEmpty || thumbYs.contains(p0.dy)
        ? p0
        : Offset(p0.dx, thumbYs[thumbYs.length ~/ 2]);
    _note('drag point: spec=(${p0.dx},${p0.dy}) used=(${p.dx},${p.dy})');
    for (final x in [contentRight - 1, contentRight - 4, contentRight - 8, contentRight - 12, contentRight - 16, contentRight - 20, contentRight - 26]) {
      final q = Offset(x, p.dy);
      _note('hit @(${x.toStringAsFixed(1)},${p.dy.toStringAsFixed(1)}): cursor=${_effectiveCursor(tester, q)} '
          'handleInPath=${_handleInPath(tester, q)} annotations=${_annotationsAt(tester, q).take(4).toList()}');
    }
    _note('THUMB POINT p=(${p.dx.toStringAsFixed(1)},${p.dy.toStringAsFixed(1)}) onThumb=${thumbYs.contains(p.dy.floorToDouble()) || thumbYs.contains(p.dy)} '
        'topmost cursor=${_effectiveCursor(tester, p)} handleInPath=${_handleInPath(tester, p)}');

    String stateLine(String label) {
      final s = contentScroll();
      final pos = s?.position;
      return '$label: content pixels=${pos?.pixels.toStringAsFixed(1)} '
          'min/max=${pos?.minScrollExtent.toStringAsFixed(1)}/${pos?.maxScrollExtent.toStringAsFixed(1)} '
          'tab.index=${tab.index} anchor=${tab.lines.captureAnchor()} '
          'paneContentWidth=${paneContentRect()?.width.toStringAsFixed(1)} '
          'paneWidget.paneWidth=${(paneEl.widget as AdaptiveSidePane).paneWidth} '
          'settings.sidebarWidth=${settings.state.sidebarWidth} '
          'handle=${_r(find.byType(ResizableDragHandle).evaluate().isEmpty ? null : _rectOf(find.byType(ResizableDragHandle).evaluate().first))}';
    }

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    final rest = Offset(contentRect.center.dx, contentRect.center.dy);
    await gesture.addPointer(location: rest);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note(stateLine('BEFORE DRAG'));
    await gesture.moveTo(p);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('hovering p: topmost cursor=${_effectiveCursor(tester, p)} '
        'activeCursor=${RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(0)}');
    await gesture.down(p);
    await _pumpFor(tester, const Duration(milliseconds: 300));
    for (var i = 0; i < 30; i++) {
      await gesture.moveBy(const Offset(0, 10));
      await tester.pump(const Duration(milliseconds: 30));
    }
    await _pumpFor(tester, const Duration(milliseconds: 300));
    _note(stateLine('DURING DRAG (pointer down, moved +300)'));
    await gesture.up();
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(stateLine('AFTER DRAG'));
    _uiCheck('$_phase/drag');
    await _shot(tester, 'drag');
    await gesture.removePointer();
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
