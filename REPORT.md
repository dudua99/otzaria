NOT READY: load-time jump visible (see Result 3)

# Real-app shots #6989 (6989s) — Linux

Real Otzaria Linux desktop binary (`flutter test integration_test/shots_6989_test.dart -d linux`), Xvfb :99 1920x1080 + openbox, window captured by ImageMagick `import` (shot_watch.sh + a burst mode: on burst_<name>.txt it captures the window back-to-back for 2.5 s; the test waits for burst_started and then taps). No widget-test rendering. Images were never opened; burst frames were compared numerically (`compare -metric AE -fuzz 5%`).

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch x86_64 nproc 4 mem 15G
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
WPE runtime SDK 2.48.7 x86_64 (/opt/wpe-sdk) + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF); native build on Ubuntu 24.04
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset
```

## Code
- BEFORE = upstream/dev ea86a4da06db67a4069b173c30a8f0d9d0a2db33
- AFTER = fix/commentary-below-keep-paragraph-6989 f45b7b3582495bc68390abca1f1a896c4a3ef5d8 (= upstream/dev + 971d4c9e7 test + f45b7b358 fix; same base, so no cherry-pick needed)
- Library v41-20261126162443, DB only (sha256 of both parts and of the joined .zst verified). Window 1280x800, DPR 1.0, light theme, tour skipped, auto-index off. Pre-shot noise check: 0 indexing texts / progress / snackbars / dialogs in every final shot.

## State
Book ברכות (תלמוד בבלי, 2875 lines), combined view with showSplitView=false (= commentators below), pageShape off, jumped to line 30 at alignment 0 (viewport top 96, height 699). Mouse tap 10 px above the bottom of the paragraph.
- short: commentators [רש"י על ברכות] only, paragraph line 35 (top 250 px in the viewport).
- long: [רש"י, תוספות, מהרש"א - חידושי אגדות, פני יהושע] על ברכות, paragraph line 37 (top 390 px, lower half).

## Result
| case | BEFORE (dev) | AFTER (branch) |
|---|---|---|
| 1 short, line 35 at 250 | paragraph → 27 (scroll 1827.0 → 2050.2), card 105–297 | paragraph stays at 250 (scroll 1827.0 → 1827.3), card 328–520 |
| 2 long, line 37 at 390 | paragraph → 65 (scroll 1827.0 → 2152.2), card 105–489 | paragraph → 237 (scroll 1827.0 → 1980.0), card 277–661 |

1. Final positions match the fix's intent: case 1 the paragraph does not move; case 2 it rises 153 px instead of 325 px.
2. Case 2 detail: the final card (384 px) would fit with the paragraph at 275 (275+40+384=699); it stopped at 237, i.e. 38 px higher than needed — the position was computed for the intermediate 422-px card height and the last shrink (422→384) did not move it back.
3. **Load-time jump: YES, visible.** The card first lays out at a temporary 524 px, then shrinks as the commentaries load, and the AFTER build scrolls for each intermediate height:
   - short: para.top 250 → **97** (t+863 ms, card 244 px) → 250 (t+960 ms, card 192 px). Up 153 px and back, ~100 ms (several frames).
   - long: para.top 390 → **135** (t+506 ms, card 524) → 135 (card 422) → 237 (t+710 ms, card 384). Up 255 px, then back down 102 px, ~200 ms.
   - In the real window captures: in AFTER short, burst frame 09 (t≈1128 ms from burst start) differs in the area above the paragraph (y 100–340) from BOTH the pre-tap shot and the final shot by 107,814 px, while frames 08 and 10 are identical (0 px) to both — a captured frame with the text scrolled up, between two frames where it is in place. In AFTER long, frame 07 (t≈883 ms) differs from both pre (105,403) and final (107,219), then frames 08+ equal the final. Files: after_short_jump_strip.png (frames 08|09|10), after_long_jump_strip.png (06|07|08).
   - BEFORE (dev) has a one-way move only (250→27, 390→65; the intermediate frames are a partial step toward the same final place), no up-and-back.

## PNGs (qa-shots/6989-real2 043d6d0f3b20b68f67c7f78424e568ab2d09552f)
```
after_long_0_before_tap.png 1280x800
after_long_1_after_tap.png 1280x800
after_long_burst_06_t0728ms.png 1280x800
after_long_burst_07_t0883ms_transient.png 1280x800
after_long_burst_08_t0993ms.png 1280x800
after_long_jump_strip.png 1920x400
after_short_0_before_tap.png 1280x800
after_short_1_after_tap.png 1280x800
after_short_burst_08_t1009ms.png 1280x800
after_short_burst_09_t1128ms_transient.png 1280x800
after_short_burst_10_t1280ms.png 1280x800
after_short_jump_strip.png 1920x400
before_long_0_before_tap.png 1280x800
before_long_1_after_tap.png 1280x800
before_short_0_before_tap.png 1280x800
before_short_1_after_tap.png 1280x800
long_final_before_after.png 1280x400
short_final_before_after.png 1280x400
```
Note: qa-shots/6989-real + prbody/6989-shots were pushed by another run at 19:45Z (final positions only, same conclusion for points 1–2, no frame series). This run is the point-3 check.

## [SHOTS] log — before
```
phase=before portable=false lib=/root/.local/share/otzaria/books
tour visible: 0
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
text books named ברכות: [ברכות|תלמוד בבלי, סדר זרעים]
[short] split=false pageShape=false active=[רש"י על ברכות] available=55 lines=2875
[short] viewport L0 T96 R1193 B795 height=699
[short]  line 30 L28 T98 R1177 B136 rel=0.003
[short]  line 31 L28 T140 R1177 B178 rel=0.063
[short]  line 32 L28 T182 R1177 B258 rel=0.123
[short]  line 33 L28 T262 R1177 B300 rel=0.237
[short]  line 34 L28 T304 R1177 B342 rel=0.298
[short]  line 35 L28 T346 R1177 B422 rel=0.358
[short]  line 36 L28 T426 R1177 B482 rel=0.472
[short]  line 37 L28 T486 R1177 B524 rel=0.558
[short]  line 38 L28 T528 R1177 B566 rel=0.618
[short]  line 39 L28 T570 R1177 B608 rel=0.678
[short]  line 40 L28 T612 R1177 B650 rel=0.738
[short]  line 41 L28 T654 R1177 B730 rel=0.798
[short]  line 42 L28 T734 R1177 B848 rel=0.913
[short] chosen line=35
[short] BEFORE TAP paragraph L28 T346 R1177 B422 offsetInViewport=250 scroll.offset=1827.0
ready before_short_0_before_tap window=1280x800
[short] t+222ms para.top=250 card=- cardH=null
[short] t+575ms para.top=250 card=L28 T424 R1177 B948 cardH=524
[short] t+687ms para.top=27 card=L28 T201 R1177 B725 cardH=524
[short] t+837ms para.top=27 card=L28 T201 R1177 B445 cardH=244
[short] t+945ms para.top=27 card=L28 T201 R1177 B393 cardH=192
[short] AFTER selected=35 paragraph L28 T123 R1177 B199 offsetInViewport=27 card L28 T201 R1177 B393 cardBottomInViewport=297 scroll.offset=2050.2
[short] pre-shot indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready before_short_1_after_tap window=1280x800
[long] split=false pageShape=false active=[רש"י על ברכות, תוספות על ברכות, מהרש"א - חידושי אגדות על ברכות, פני יהושע על ברכות] available=55 lines=2875
[long] viewport L0 T96 R1193 B795 height=699
[long]  line 30 L28 T98 R1177 B136 rel=0.003
[long]  line 31 L28 T140 R1177 B178 rel=0.063
[long]  line 32 L28 T182 R1177 B258 rel=0.123
[long]  line 33 L28 T262 R1177 B300 rel=0.237
[long]  line 34 L28 T304 R1177 B342 rel=0.298
[long]  line 35 L28 T346 R1177 B422 rel=0.358
[long]  line 36 L28 T426 R1177 B482 rel=0.472
[long]  line 37 L28 T486 R1177 B524 rel=0.558
[long]  line 38 L28 T528 R1177 B566 rel=0.618
[long]  line 39 L28 T570 R1177 B608 rel=0.678
[long]  line 40 L28 T612 R1177 B650 rel=0.738
[long]  line 41 L28 T654 R1177 B730 rel=0.798
[long]  line 42 L28 T734 R1177 B848 rel=0.913
[long] chosen line=37
[long] BEFORE TAP paragraph L28 T486 R1177 B524 offsetInViewport=390 scroll.offset=1827.0
ready before_long_0_before_tap window=1280x800
[long] t+145ms para.top=390 card=- cardH=null
[long] t+468ms para.top=390 card=L28 T526 R1177 B1050 cardH=524
[long] t+554ms para.top=65 card=L28 T201 R1177 B725 cardH=524
[long] t+760ms para.top=65 card=L28 T201 R1177 B623 cardH=422
[long] t+934ms para.top=65 card=L28 T201 R1177 B585 cardH=384
[long] AFTER selected=37 paragraph L28 T161 R1177 B199 offsetInViewport=65 card L28 T201 R1177 B585 cardBottomInViewport=489 scroll.offset=2152.2
[long] pre-shot indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready before_long_1_after_tap window=1280x800
finished
```
## watch.log — before
```
19:48:55.976 watching /tmp/shots_before
19:49:50.761 captured before_short_0_before_tap wid=8388611 size=1280x800
19:49:51.085 burst before_short start wid=8388611
19:49:53.686 burst before_short frames=22
19:49:59.551 captured before_short_1_after_tap wid=8388611 size=1280x800
19:50:18.876 captured before_long_0_before_tap wid=8388611 size=1280x800
19:50:18.996 burst before_long start wid=8388611
19:50:21.532 burst before_long frames=22
19:50:27.559 captured before_long_1_after_tap wid=8388611 size=1280x800
19:50:27.777 finished
```
## [SHOTS] log — after
```
phase=after portable=false lib=/root/.local/share/otzaria/books
tour visible: 0
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
text books named ברכות: [ברכות|תלמוד בבלי, סדר זרעים]
[short] split=false pageShape=false active=[רש"י על ברכות] available=55 lines=2875
[short] viewport L0 T96 R1193 B795 height=699
[short]  line 30 L28 T98 R1177 B136 rel=0.003
[short]  line 31 L28 T140 R1177 B178 rel=0.063
[short]  line 32 L28 T182 R1177 B258 rel=0.123
[short]  line 33 L28 T262 R1177 B300 rel=0.237
[short]  line 34 L28 T304 R1177 B342 rel=0.298
[short]  line 35 L28 T346 R1177 B422 rel=0.358
[short]  line 36 L28 T426 R1177 B482 rel=0.472
[short]  line 37 L28 T486 R1177 B524 rel=0.558
[short]  line 38 L28 T528 R1177 B566 rel=0.618
[short]  line 39 L28 T570 R1177 B608 rel=0.678
[short]  line 40 L28 T612 R1177 B650 rel=0.738
[short]  line 41 L28 T654 R1177 B730 rel=0.798
[short]  line 42 L28 T734 R1177 B848 rel=0.913
[short] chosen line=35
[short] BEFORE TAP paragraph L28 T346 R1177 B422 offsetInViewport=250 scroll.offset=1827.0
ready after_short_0_before_tap window=1280x800
[short] t+208ms para.top=250 card=- cardH=null
[short] t+609ms para.top=250 card=L28 T424 R1177 B948 cardH=524
[short] t+863ms para.top=97 card=L28 T271 R1177 B515 cardH=244
[short] t+960ms para.top=250 card=L28 T424 R1177 B616 cardH=192
[short] AFTER selected=35 paragraph L28 T346 R1177 B422 offsetInViewport=250 card L28 T424 R1177 B616 cardBottomInViewport=520 scroll.offset=1827.3
[short] pre-shot indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready after_short_1_after_tap window=1280x800
[long] split=false pageShape=false active=[רש"י על ברכות, תוספות על ברכות, מהרש"א - חידושי אגדות על ברכות, פני יהושע על ברכות] available=55 lines=2875
[long] viewport L0 T96 R1193 B795 height=699
[long]  line 30 L28 T98 R1177 B136 rel=0.003
[long]  line 31 L28 T140 R1177 B178 rel=0.063
[long]  line 32 L28 T182 R1177 B258 rel=0.123
[long]  line 33 L28 T262 R1177 B300 rel=0.237
[long]  line 34 L28 T304 R1177 B342 rel=0.298
[long]  line 35 L28 T346 R1177 B422 rel=0.358
[long]  line 36 L28 T426 R1177 B482 rel=0.472
[long]  line 37 L28 T486 R1177 B524 rel=0.558
[long]  line 38 L28 T528 R1177 B566 rel=0.618
[long]  line 39 L28 T570 R1177 B608 rel=0.678
[long]  line 40 L28 T612 R1177 B650 rel=0.738
[long]  line 41 L28 T654 R1177 B730 rel=0.798
[long]  line 42 L28 T734 R1177 B848 rel=0.913
[long] chosen line=37
[long] BEFORE TAP paragraph L28 T486 R1177 B524 offsetInViewport=390 scroll.offset=1827.0
ready after_long_0_before_tap window=1280x800
[long] t+163ms para.top=390 card=- cardH=null
[long] t+412ms para.top=390 card=L28 T526 R1177 B1050 cardH=524
[long] t+506ms para.top=135 card=L28 T271 R1177 B795 cardH=524
[long] t+595ms para.top=135 card=L28 T271 R1177 B693 cardH=422
[long] t+710ms para.top=237 card=L28 T373 R1177 B757 cardH=384
[long] AFTER selected=37 paragraph L28 T333 R1177 B371 offsetInViewport=237 card L28 T373 R1177 B757 cardBottomInViewport=661 scroll.offset=1980.0
[long] pre-shot indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready after_long_1_after_tap window=1280x800
finished
```
## watch.log — after
```
19:50:31.588 watching /tmp/shots_after
19:52:15.205 captured after_short_0_before_tap wid=8388611 size=1280x800
19:52:15.323 burst after_short start wid=8388611
19:52:17.862 burst after_short frames=20
19:52:23.853 captured after_short_1_after_tap wid=8388611 size=1280x800
19:52:43.122 captured after_long_0_before_tap wid=8388611 size=1280x800
19:52:43.252 burst after_long start wid=8388611
19:52:45.826 burst after_long frames=19
19:52:51.710 captured after_long_1_after_tap wid=8388611 size=1280x800
19:52:51.822 finished
```
## Burst frame comparison (AE px, region 1150x240+30+100, fuzz 5%)
```
== after short
00_t0003ms vsPre=0 vsFinal=0
01_t0094ms vsPre=0 vsFinal=0
02_t0201ms vsPre=0 vsFinal=0
03_t0327ms vsPre=0 vsFinal=0
04_t0464ms vsPre=40 vsFinal=40
05_t0634ms vsPre=0 vsFinal=0
06_t0736ms vsPre=0 vsFinal=0
07_t0854ms vsPre=0 vsFinal=0
08_t1009ms vsPre=0 vsFinal=0
09_t1128ms vsPre=107814 vsFinal=107814
10_t1280ms vsPre=0 vsFinal=0
11_t1425ms vsPre=0 vsFinal=0
12_t1524ms vsPre=0 vsFinal=0
13_t1654ms vsPre=0 vsFinal=0
14_t1792ms vsPre=0 vsFinal=0
15_t1905ms vsPre=0 vsFinal=0
16_t2013ms vsPre=0 vsFinal=0
17_t2128ms vsPre=0 vsFinal=0
18_t2263ms vsPre=0 vsFinal=0
19_t2401ms vsPre=0 vsFinal=0
== after long
00_t0003ms vsPre=0 vsFinal=33662
01_t0105ms vsPre=0 vsFinal=33662
02_t0232ms vsPre=0 vsFinal=33662
03_t0357ms vsPre=0 vsFinal=33662
04_t0470ms vsPre=0 vsFinal=33662
05_t0616ms vsPre=0 vsFinal=33662
06_t0728ms vsPre=0 vsFinal=33662
07_t0883ms vsPre=105403 vsFinal=107219
08_t0993ms vsPre=33662 vsFinal=0
09_t1112ms vsPre=33662 vsFinal=0
10_t1307ms vsPre=33662 vsFinal=0
11_t1448ms vsPre=33662 vsFinal=0
12_t1571ms vsPre=33662 vsFinal=0
13_t1699ms vsPre=33662 vsFinal=0
14_t1824ms vsPre=33662 vsFinal=0
15_t1947ms vsPre=33662 vsFinal=0
16_t2170ms vsPre=33662 vsFinal=0
17_t2292ms vsPre=33662 vsFinal=0
18_t2432ms vsPre=33662 vsFinal=0
== before short
00_t0004ms vsPre=0 vsFinal=180248
01_t0100ms vsPre=0 vsFinal=180248
02_t0208ms vsPre=0 vsFinal=180248
03_t0309ms vsPre=0 vsFinal=180248
04_t0424ms vsPre=40 vsFinal=180248
05_t0538ms vsPre=40 vsFinal=180248
06_t0644ms vsPre=0 vsFinal=180248
07_t0765ms vsPre=0 vsFinal=180248
08_t0882ms vsPre=0 vsFinal=180248
09_t0979ms vsPre=180419 vsFinal=40818
10_t1064ms vsPre=180419 vsFinal=40818
11_t1159ms vsPre=180248 vsFinal=0
12_t1347ms vsPre=180248 vsFinal=0
13_t1487ms vsPre=180248 vsFinal=0
14_t1627ms vsPre=180248 vsFinal=0
15_t1753ms vsPre=180248 vsFinal=0
16_t1879ms vsPre=180248 vsFinal=0
17_t2008ms vsPre=180248 vsFinal=0
18_t2120ms vsPre=180248 vsFinal=0
19_t2229ms vsPre=180248 vsFinal=0
20_t2343ms vsPre=180248 vsFinal=0
21_t2473ms vsPre=180248 vsFinal=0
== before long
00_t0004ms vsPre=0 vsFinal=172464
01_t0097ms vsPre=0 vsFinal=172464
02_t0195ms vsPre=0 vsFinal=172464
03_t0350ms vsPre=0 vsFinal=172464
04_t0474ms vsPre=0 vsFinal=172464
05_t0602ms vsPre=0 vsFinal=172464
06_t0722ms vsPre=0 vsFinal=172464
07_t0847ms vsPre=172617 vsFinal=40886
08_t0934ms vsPre=172617 vsFinal=40886
09_t1010ms vsPre=172617 vsFinal=40886
10_t1122ms vsPre=172479 vsFinal=5844
11_t1209ms vsPre=172464 vsFinal=0
12_t1307ms vsPre=172464 vsFinal=0
13_t1408ms vsPre=172464 vsFinal=0
14_t1517ms vsPre=172464 vsFinal=0
15_t1620ms vsPre=172464 vsFinal=0
16_t1740ms vsPre=172464 vsFinal=0
17_t1896ms vsPre=172464 vsFinal=0
18_t2028ms vsPre=172464 vsFinal=0
19_t2168ms vsPre=172464 vsFinal=0
20_t2302ms vsPre=172464 vsFinal=0
21_t2412ms vsPre=172464 vsFinal=0
```
## shots_6989_test.dart
```dart
// Local-only helper for the #6989 real-app screenshots (never committed).
import 'dart:io';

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

String _r(Rect? r) => r == null
    ? '-'
    : 'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

Rect? _rectOfFinder(Finder f) {
  final els = f.evaluate();
  if (els.isEmpty) return null;
  final box = els.first.renderObject;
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

Future<void> _shot(WidgetTester tester, String name, {int settle = 3}) async {
  await _pumpFor(tester, Duration(seconds: settle));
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

  testWidgets('commentary below keeps paragraph (#6989) $_phase',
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

    final books = library
        .getAllBooks()
        .whereType<TextBook>()
        .where((b) => b.title == 'ברכות')
        .toList();
    _note('text books named ברכות: ${books.map((b) => '${b.title}|${b.topics}').toList()}');
    final book = books.first;

    Future<TextBookTab> openBook(String label, List<String> Function(List<String>) pick, int jumpLine, double align) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final tab = TextBookTab(book: book, index: 0);
      tabs.add(AddTab(tab));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded,
          timeout: const Duration(minutes: 2));
      await _pumpFor(tester, const Duration(seconds: 4));
      tab.bloc.add(const TogglePageShapeView(false));
      tab.bloc.add(const ToggleFixedPageView(false));
      tab.bloc.add(const ToggleSplitView(false));
      await _pumpFor(tester, const Duration(seconds: 3));
      var s = tab.bloc.state as TextBookLoaded;
      final chosen = pick(s.availableCommentators);
      tab.bloc.add(UpdateCommentators(chosen));
      await _pumpFor(tester, const Duration(seconds: 4));
      s = tab.bloc.state as TextBookLoaded;
      _note('[$label] split=${s.showSplitView} pageShape=${s.showPageShapeView} '
          'active=${s.activeCommentators} available=${s.availableCommentators.length} '
          'lines=${s.content.length}');
      tab.lines.itemController.jumpTo(index: jumpLine, alignment: align);
      await _pumpFor(tester, const Duration(seconds: 4));
      return tab;
    }

    Rect? para(TextBookTab tab, int line) =>
        _rectOfFinder(find.byKey(ValueKey('html_${book.title}_$line')));
    Rect? card(int line) =>
        _rectOfFinder(find.byKey(ValueKey('commentary_card_$line')));

    Rect? viewportRect(TextBookTab tab) {
      final ctx2 = tab.lines.itemController.scrollController!.position.context.storageContext;
      final box = ctx2.findRenderObject();
      if (box is! RenderBox || !box.hasSize) return null;
      return box.localToGlobal(Offset.zero) & box.size;
    }

    Future<void> runCase(String label, List<String> Function(List<String>) pick,
        double lo, double hi) async {
      final tab = await openBook(label, pick, 30, 0);
      final vp = viewportRect(tab)!;
      _note('[$label] viewport ${_r(vp)} height=${vp.height.round()}');
      // pick a visible paragraph whose top is between lo..hi of the viewport.
      int? line;
      for (var l = 25; l < 60; l++) {
        final r = para(tab, l);
        if (r == null) continue;
        final rel = (r.top - vp.top) / vp.height;
        _note('[$label]  line $l ${_r(r)} rel=${rel.toStringAsFixed(3)}');
        if (line == null && rel >= lo && rel <= hi && r.height < vp.height * 0.3) line = l;
      }
      _note('[$label] chosen line=$line');
      final scroll = tab.lines.itemController.scrollController;
      final before = para(tab, line!)!;
      _note('[$label] BEFORE TAP paragraph ${_r(before)} offsetInViewport=${(before.top - vp.top).round()} scroll.offset=${scroll?.offset.toStringAsFixed(1)}');
      await _shot(tester, '${_phase}_${label}_0_before_tap', settle: 1);
      // burst capture while the tap and its follow-up layout happen.
      File('$_dir/burst_${_phase}_$label.txt').writeAsStringSync('go');
      await _waitUntil(tester, () => File('$_dir/burst_started_${_phase}_$label.txt').existsSync(),
          timeout: const Duration(seconds: 20));
      final sw = Stopwatch()..start();
      await tester.tapAt(Offset(before.center.dx, before.bottom - 10),
          kind: PointerDeviceKind.mouse);
      final series = <String>[];
      String? lastKey;
      while (sw.elapsedMilliseconds < 3000) {
        await tester.pump(const Duration(milliseconds: 16));
        final p = para(tab, line);
        final c = card(line);
        final key = '${p?.top.round()}|${c?.top.round()}|${c?.height.round()}';
        if (key != lastKey) {
          series.add('${sw.elapsedMilliseconds}ms para.top=${p == null ? '-' : (p.top - vp.top).round()} card=${_r(c)} cardH=${c?.height.round()}');
          lastKey = key;
        }
      }
      for (final s in series) {
        _note('[$label] t+$s');
      }
      await _pumpFor(tester, const Duration(seconds: 2));
      final after = para(tab, line);
      final c = card(line);
      final st = tab.bloc.state as TextBookLoaded;
      _note('[$label] AFTER selected=${st.selectedIndex} paragraph ${_r(after)} offsetInViewport=${after == null ? '-' : (after.top - vp.top).round()} '
          'card ${_r(c)} cardBottomInViewport=${c == null ? '-' : (c.bottom - vp.top).round()} scroll.offset=${scroll?.offset.toStringAsFixed(1)}');
      _note('[$label] pre-shot ${_noise()} nav=${_navLabels()}');
      await _shot(tester, '${_phase}_${label}_1_after_tap');
    }

    // Case 1: paragraph in the middle, short commentary (Rashi only).
    await runCase('short', (av) {
      final r = av.where((c) => c.startsWith('רש"י')).take(1).toList();
      return r.isEmpty ? av.take(1).toList() : r;
    }, 0.30, 0.50);
    // Case 2: paragraph in the lower half, long commentary (Rashi + Tosafot + more).
    await runCase('long', (av) {
      final pref = ['רש"י', 'תוספות', 'רבנו חננאל', 'מהרש"א', 'פני יהושע'];
      final r = <String>[];
      for (final p in pref) {
        final exact = av.where((c) => c == '$p על ברכות');
        r.addAll(exact.isNotEmpty ? exact : av.where((c) => c.startsWith(p)).take(1));
      }
      return r.isEmpty ? av.take(3).toList() : r;
    }, 0.55, 0.72);

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
## shot_watch.sh (with burst)
```bash
#!/usr/bin/env bash
# shot_watch.sh (SHOTS.md) + burst: on burst_<name>.txt capture frames as fast as possible for 2.5 s.
set -u
D=$1; O=$2; P=$3
mkdir -p "$D" "$O"
log() { echo "$(date -u +%H:%M:%S.%3N) $*" >> "$D/watch.log"; }
win() { local w; w=$(xdotool search --onlyvisible --classname otzaria 2>/dev/null | tail -1); [ -n "$w" ] || w=$(xdotool search --onlyvisible --class otzaria 2>/dev/null | tail -1); echo "${w:-root}"; }
log "watching $D"
while [ ! -f "$D/finished.txt" ]; do
  for b in "$D"/burst_*.txt; do
    [ -e "$b" ] || continue
    case "$b" in *burst_started_*) continue;; esac
    n=$(basename "$b" .txt); n=${n#burst_}
    [ -f "$D/burst_started_$n.txt" ] && continue
    wid=$(win); mkdir -p "$O/burst_$n"
    : > "$D/burst_started_$n.txt"; t0=$(date +%s%3N); i=0
    log "burst $n start wid=$wid"
    while [ $(( $(date +%s%3N) - t0 )) -lt 2500 ]; do
      t=$(( $(date +%s%3N) - t0 ))
      import -window "$wid" "$O/burst_$n/$(printf %02d $i)_t$(printf %04d $t)ms.png" 2>>"$D/watch.log"; i=$((i+1))
    done
    log "burst $n frames=$i"
  done
  for r in "$D"/ready_*.txt; do
    [ -e "$r" ] || continue
    n=$(basename "$r" .txt); n=${n#ready_}
    [ -f "$D/done_$n.txt" ] && continue
    f="$O/${P}_$n.png"; wid=$(win)
    import -window "$wid" "$f" 2>>"$D/watch.log"
    log "captured $n wid=$wid size=$(identify -format '%wx%h' "$f" 2>/dev/null)"
    : > "$D/done_$n.txt"
  done
  sleep 0.1
done
log "finished"
```
