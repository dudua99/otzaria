DONE

# Real-app screenshots for PR #5667 (issue #3127) — soft background behind search hits — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_5667_test.dart -d linux`, GTK runner on Xvfb :99 + openbox), window captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
NAME="Ubuntu"
VERSION_ID="24.04"
VERSION="24.04.5 LTS (Noble Numbat)"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0           4           0          10          14
/dev/vda        252G   27G   43G  38% /
Build host: NATIVE Ubuntu 24.04 (no chroot/docker), WPE SDK bookworm sonames supplied as in SHOTS.md
Flutter 3.47.9 • channel stable • https://github.com/flutter/flutter.git
Framework • revision c197ca5199 (5 weeks ago) • 2026-10-29 10:10:20 -0400
Engine • hash 9e025265bef30b838c0c1b68cad19decf97048f2 (revision 89c39edfdf) (1 months ago) • 2026-10-27 19:51:20.000Z
Tools • Dart 3.13.7 • DevTools 2.60.0
rustc 1.100.1 (20ddd0171 2026-11-25)
cargo 1.100.1 (3acc79c0c 2026-11-05)
Ubuntu clang version 14.0.6
WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c…4bcaf, verified) in /opt/wpe-sdk
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2, libavif15 0.11.1-1ubuntu2, libdav1d6 1.0.0-2 (Ubuntu lunar, old-releases), libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF); apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
Locale: he_IL.UTF-8 generated; Xvfb/openbox/flutter run with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
```

## Code
- BEFORE = upstream/dev `a022b343333d7c19b6dab7a1aea1a85fb657981c` (Otzaria/otzaria dev, fetched 2026-12-02)
- AFTER = local branch `shots-after` `dce4e814f3d2ff95ee952f9da8b7fe123538dd12` = upstream/dev + clean cherry-picks (no conflicts) of 528ccee36, 59bdd9450 (never pushed)
- Same Flutter 3.47.9, same library, same window 1280x800 at (0,0), DPR 1.0 (view 1280x800 physical).

## Library
- SeforimLibrary `v41-20261126162443`. DB parts sha256 9ab3a8f4…/ae0cd413… verified, whole f768b8f8… verified → `/root/.local/share/otzaria/books/seforim.db` (4,352,114,688 B).
- Search index: parts sha256 7420c6d0…/bcaaf635… verified, whole archive 2f5dbbec… verified; tar top-level `index/` → `/root/.local/share/otzaria/index/` (53 files; chowned to root). `library_loaded.marker` touched. App log: "נקראו 8270 ספרים מאונדקסים מהאינדקס".
- Guard: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) — passed in both phases.

## Hebrew UI / no indexing
- Test sets `keySettingsLanguage`='he' (+ `UpdateSettingsLanguageCode('he')`) and auto-index off (`UpdateIndexUpdateMode(IndexUpdateMode.off)`). Logged `platformLocale=he settingsLanguage=he autoIndex=false` in both phases.
- Before EVERY shot: nav rail he={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות all ≥1}, en={all 0}, hebrewUi=true, indexingTexts=[], progressIndicators=0, snackbars=0, dialogs=0.

## State captured (identical in both phases)
- Nav rail "חיפוש" button tapped → SearchDialog → typed "קריאת שמע" into the search field → tapped "חפש" (key `search-dialog-submit`). Whole library, default options.
- Results: totalResults=7362 (100 loaded). First 3: 1) "שרח - ליקוטים מפי רס״ג והוספות" (…, שמות, פרק כד, segment 379), 2) "הדר זקנים על התורה" (דברים, פרק ה, פסוק א), 3) "צרור המור על התורה" (דברים, פרק כב, פסוק ו). Preview pane setting on (default) and no result previewed.
- Open: the first result was double-tapped (with the preview pane on, single tap = preview, double tap = open, as a user does). New TextBookTab "שרח - ליקוטים מפי רס״ג והוספות", tab.index=379, visibleIndices=[379,380,381], split view on (default), searchText="קריאת שמע".

## Result summary (from the widget tree)
- Result cards, BEFORE: hit spans bold, color cs.error #ffba1a1a, **no background** (card 1: 4 hit spans, cards 2/3: 2 each).
- Result cards, AFTER light: same spans with background **#ccffdad6** (= errorContainer @ 0.8); AFTER dark: color #ffffb4ab, background **#cc93000a**.
- Reader, BEFORE: 6 hit marks on screen, color #ffba1a1a, bg=none; no on-screen run has any background.
- Reader, AFTER light: the same 6 marks with bg **#ccffdad6**; AFTER dark: color #ffffb4ab bg **#cc93000a**. No "current" (amber) mark was on screen in either phase (the hits are all regular hits).
- Mark rects (same in both phases): in the opened line (paragraph L931 T338 R1179 B488) "קריאת שמע" at L983 T392 R1061 B411 and L1023 T443 R1106 B462; in the other pane (paragraph L28 T-34 R877 B384) "קריאת" L28 T308 R75 B346, "שמע" L844 T346 R877 B384, "קריאת" L316 T346 R362 B384, "שמע" L276 T346 R309 B384.

## PNGs (branch qa-shots/5667-real, at root)
```
after_reader_dark.png 1280x800 279788B
after_reader_light.png 1280x800 287921B
after_results_dark.png 1280x800 191489B
after_results_light.png 1280x800 192451B
before_reader_light.png 1280x800 287610B
before_results_light.png 1280x800 191875B
card_before_after.png 1860x313 86560B
reader_before_after.png 270x164 20614B
```
- `card_before_after.png`: crop 926x313+16+188 (= first card's ResultCardFrame rect L16 T188 R942 B501, same in both phases) of before_results_light (left) | 8px grey divider | after_results_light (right). `compare -metric AE` between the two crops: 6690 px differ.
- `reader_before_after.png`: crop 270x78+920+362 of before_reader_light (top) / 8px grey divider / after_reader_light (bottom) — ~3 lines (lineH 18.9) around the first regular hit L983 T392 R1061 B411 in the opened line. `compare -metric AE`: 2248 px differ.
- Window coords = image coords (captured window 1280x800).

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; dark=false followSystem=false searchShowPreview=true
nav "חיפוש" texts=1
nav rail item "חיפוש": items=1 iconButtons=1
search dialog open=true
search field editables=1
field text="קריאת שמע"
submit buttons=1
search query="קריאת שמע" totalResults=7362 displayTotal=7362 loaded=100 truncated=false screen=Screen.search
result 1: title="שרח - ליקוטים מפי רס״ג והוספות" reference="שרח - ליקוטים מפי רס״ג והוספות, שמות, פרק כד" segment=379 pdf=false
result 2: title="הדר זקנים על התורה" reference="הדר זקנים על התורה, דברים, פרק ה, פסוק א" segment=2532 pdf=false
result 3: title="צרור המור על התורה" reference="צרור המור על התורה, דברים, פרק כב, פסוק ו" segment=1743 pdf=false
before/results/light cards on screen=3 cs.error=#ffba1a1a cs.errorContainer=#ffffdad6 expected hit bg (AFTER: errorContainer@0.8)=#ccffdad6
before/results/light card rank=1 title="שרח - ליקוטים מפי רס״ג והוספות" rect=L16 T188 R942 B501 hitSpans=4 styles={bg=none weight=FontWeight.w700: 4} firstHits=["קריאת"@L875 T413 R930 B440, "שמע"@L825 T413 R865 B440, "קריאת"@L196 T413 R250 B440, "שמע"@L145 T413 R185 B440]
before/results/light card rank=2 title="הדר זקנים על התורה" rect=L16 T501 R942 B738 hitSpans=2 styles={bg=none weight=FontWeight.w700: 2} firstHits=["קריאת"@L633 T574 R687 B601, "שמע"@L585 T574 R625 B601]
before/results/light card rank=3 title="צרור המור על התורה" rect=L16 T738 R942 B1013 hitSpans=2 styles={bg=none weight=FontWeight.w700: 2} firstHits=["קריאת"@L500 T887 R555 B914, "שמע"@L450 T887 R490 B914]
before/results/light preview target=null tabs=1 dark=false
pre-shot results_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready results_light window=1280x800 view=1280x800 dpr=1.0
preview pane on: double-tapping the first result
before/reader/light tab book="שרח - ליקוטים מפי רס״ג והוספות" tab.index=379 searchText="קריאת שמע" visibleIndices=[379, 380, 381] selectedIndex=null split=true pageShape=false screen=Screen.reading current=1/2 dark=false
before/reader/light searchHit=#ffba1a1a searchHitCurrent=#ff281900 searchHitCurrentBg=#ccffc157 errorContainer@0.8=#ccffdad6
before/reader/light hit marks on screen=6 kinds={hit color=#ffba1a1a bg=none: 6}
before/reader/light all on-screen runs with a background: {}
before/reader/light   mark "קריאת שמע" hit bg=none rect=L983 T392 R1061 B411 paragraph=L931 T338 R1179 B488
before/reader/light   mark "קריאת שמע" hit bg=none rect=L1023 T443 R1106 B462 paragraph=L931 T338 R1179 B488
before/reader/light   mark "קריאת" hit bg=none rect=L28 T308 R75 B346 paragraph=L28 T-34 R877 B384
before/reader/light   mark "שמע" hit bg=none rect=L844 T346 R877 B384 paragraph=L28 T-34 R877 B384
before/reader/light   mark "קריאת" hit bg=none rect=L316 T346 R362 B384 paragraph=L28 T-34 R877 B384
before/reader/light   mark "שמע" hit bg=none rect=L276 T346 R309 B384 paragraph=L28 T-34 R877 B384
before/reader/light first regular hit rect=L983 T392 R1061 B411 lineH=18.9 crop3lines=L923 T367 R1187 B435
pre-shot reader_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready reader_light window=1280x800 view=1280x800 dpr=1.0
card1 rect=L16 T188 R942 B501
finished
```
watch.log (before):
```
11:14:45 watching /tmp/shots_before
11:16:36 captured results_light wid=8388611 size=1280x800
11:16:49 captured reader_light wid=8388611 size=1280x800
11:16:49 finished
```

## [SHOTS] log — AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; dark=false followSystem=false searchShowPreview=true
nav "חיפוש" texts=1
nav rail item "חיפוש": items=1 iconButtons=1
search dialog open=true
search field editables=1
field text="קריאת שמע"
submit buttons=1
search query="קריאת שמע" totalResults=7362 displayTotal=7362 loaded=100 truncated=false screen=Screen.search
result 1: title="שרח - ליקוטים מפי רס״ג והוספות" reference="שרח - ליקוטים מפי רס״ג והוספות, שמות, פרק כד" segment=379 pdf=false
result 2: title="הדר זקנים על התורה" reference="הדר זקנים על התורה, דברים, פרק ה, פסוק א" segment=2532 pdf=false
result 3: title="צרור המור על התורה" reference="צרור המור על התורה, דברים, פרק כב, פסוק ו" segment=1743 pdf=false
after/results/light cards on screen=3 cs.error=#ffba1a1a cs.errorContainer=#ffffdad6 expected hit bg (AFTER: errorContainer@0.8)=#ccffdad6
after/results/light card rank=1 title="שרח - ליקוטים מפי רס״ג והוספות" rect=L16 T188 R942 B501 hitSpans=4 styles={bg=#ccffdad6 weight=FontWeight.w700: 4} firstHits=["קריאת"@L875 T413 R930 B440, "שמע"@L825 T413 R865 B440, "קריאת"@L196 T413 R250 B440, "שמע"@L145 T413 R185 B440]
after/results/light card rank=2 title="הדר זקנים על התורה" rect=L16 T501 R942 B738 hitSpans=2 styles={bg=#ccffdad6 weight=FontWeight.w700: 2} firstHits=["קריאת"@L633 T574 R687 B601, "שמע"@L585 T574 R625 B601]
after/results/light card rank=3 title="צרור המור על התורה" rect=L16 T738 R942 B1013 hitSpans=2 styles={bg=#ccffdad6 weight=FontWeight.w700: 2} firstHits=["קריאת"@L500 T887 R555 B914, "שמע"@L450 T887 R490 B914]
after/results/light preview target=null tabs=1 dark=false
pre-shot results_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready results_light window=1280x800 view=1280x800 dpr=1.0
after/results/dark cards on screen=3 cs.error=#ffffb4ab cs.errorContainer=#ff93000a expected hit bg (AFTER: errorContainer@0.8)=#cc93000a
after/results/dark card rank=1 title="שרח - ליקוטים מפי רס״ג והוספות" rect=L16 T188 R942 B501 hitSpans=4 styles={bg=#cc93000a weight=FontWeight.w700: 4} firstHits=["קריאת"@L875 T413 R930 B440, "שמע"@L825 T413 R865 B440, "קריאת"@L196 T413 R250 B440, "שמע"@L145 T413 R185 B440]
after/results/dark card rank=2 title="הדר זקנים על התורה" rect=L16 T501 R942 B738 hitSpans=2 styles={bg=#cc93000a weight=FontWeight.w700: 2} firstHits=["קריאת"@L633 T574 R687 B601, "שמע"@L585 T574 R625 B601]
after/results/dark card rank=3 title="צרור המור על התורה" rect=L16 T738 R942 B1013 hitSpans=2 styles={bg=#cc93000a weight=FontWeight.w700: 2} firstHits=["קריאת"@L500 T887 R555 B914, "שמע"@L450 T887 R490 B914]
after/results/dark preview target=null tabs=1 dark=true
pre-shot results_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready results_dark window=1280x800 view=1280x800 dpr=1.0
preview pane on: double-tapping the first result
after/reader/light tab book="שרח - ליקוטים מפי רס״ג והוספות" tab.index=379 searchText="קריאת שמע" visibleIndices=[379, 380, 381] selectedIndex=null split=true pageShape=false screen=Screen.reading current=1/2 dark=false
after/reader/light searchHit=#ffba1a1a searchHitCurrent=#ff281900 searchHitCurrentBg=#ccffc157 errorContainer@0.8=#ccffdad6
after/reader/light hit marks on screen=6 kinds={hit color=#ffba1a1a bg=#ccffdad6: 6}
after/reader/light all on-screen runs with a background: {color=#ffba1a1a bg=#ccffdad6: 6}
after/reader/light   mark "קריאת שמע" hit bg=#ccffdad6 rect=L983 T392 R1061 B411 paragraph=L931 T338 R1179 B488
after/reader/light   mark "קריאת שמע" hit bg=#ccffdad6 rect=L1023 T443 R1106 B462 paragraph=L931 T338 R1179 B488
after/reader/light   mark "קריאת" hit bg=#ccffdad6 rect=L28 T308 R75 B346 paragraph=L28 T-34 R877 B384
after/reader/light   mark "שמע" hit bg=#ccffdad6 rect=L844 T346 R877 B384 paragraph=L28 T-34 R877 B384
after/reader/light   mark "קריאת" hit bg=#ccffdad6 rect=L316 T346 R362 B384 paragraph=L28 T-34 R877 B384
after/reader/light   mark "שמע" hit bg=#ccffdad6 rect=L276 T346 R309 B384 paragraph=L28 T-34 R877 B384
after/reader/light first regular hit rect=L983 T392 R1061 B411 lineH=18.9 crop3lines=L923 T367 R1187 B435
pre-shot reader_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready reader_light window=1280x800 view=1280x800 dpr=1.0
after/reader/dark tab book="שרח - ליקוטים מפי רס״ג והוספות" tab.index=379 searchText="קריאת שמע" visibleIndices=[379, 380, 381] selectedIndex=null split=true pageShape=false screen=Screen.reading current=1/2 dark=true
after/reader/dark searchHit=#ffffb4ab searchHitCurrent=#ffffeeda searchHitCurrentBg=#cc8e6200 errorContainer@0.8=#cc93000a
after/reader/dark hit marks on screen=6 kinds={hit color=#ffffb4ab bg=#cc93000a: 6}
after/reader/dark all on-screen runs with a background: {color=#ffffb4ab bg=#cc93000a: 6}
after/reader/dark   mark "קריאת שמע" hit bg=#cc93000a rect=L983 T392 R1061 B411 paragraph=L931 T338 R1179 B488
after/reader/dark   mark "קריאת שמע" hit bg=#cc93000a rect=L1023 T443 R1106 B462 paragraph=L931 T338 R1179 B488
after/reader/dark   mark "קריאת" hit bg=#cc93000a rect=L28 T308 R75 B346 paragraph=L28 T-34 R877 B384
after/reader/dark   mark "שמע" hit bg=#cc93000a rect=L844 T346 R877 B384 paragraph=L28 T-34 R877 B384
after/reader/dark   mark "קריאת" hit bg=#cc93000a rect=L316 T346 R362 B384 paragraph=L28 T-34 R877 B384
after/reader/dark   mark "שמע" hit bg=#cc93000a rect=L276 T346 R309 B384 paragraph=L28 T-34 R877 B384
after/reader/dark first regular hit rect=L983 T392 R1061 B411 lineH=18.9 crop3lines=L923 T367 R1187 B435
pre-shot reader_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready reader_dark window=1280x800 view=1280x800 dpr=1.0
card1 rect=L16 T188 R942 B501
finished
```
watch.log (after):
```
11:16:56 watching /tmp/shots_after
11:18:51 captured results_light wid=8388611 size=1280x800
11:18:58 captured results_dark wid=8388611 size=1280x800
11:19:14 captured reader_light wid=8388611 size=1280x800
11:19:21 captured reader_dark wid=8388611 size=1280x800
11:19:24 finished
```

## What did not go as planned
1. Fresh machine: everything (apt deps, Flutter 3.47.9, WPE SDK, lunar libs, libjpeg 6.2 build, library + index) installed following SHOTS.md; the documented workaround worked unchanged. WPE script: api.github.com 403, release-URL fallback worked (sha verified). `rustup update stable` kept preinstalled rustc 1.100.1.
2. CMakeCache from `prepare_native_build_dependencies.py` had no CMAKE_INSTALL_PREFIX; appended `CMAKE_INSTALL_PREFIX:PATH=<repo>/build/linux/x64/debug/bundle` before the first build. The pre-build `flutter build linux --debug` ended with "File modified during build" (test file added during the build); `flutter test -d linux` rebuilt fine.
3. BEFORE was run 3 times (only the last run's PNGs/log are used): run 1 tapped the nav-rail *label* "חיפוש", which is not tappable (the NavRailItem's IconButton is) → dialog did not open, aborted before any shot; run 2 worked but the reader hit check used the theme above MaterialApp (wrong colorScheme) and logged 0 marks; fixed to use the app's theme (NavRailItem context) and added a log of all on-screen runs with a background. AFTER ran once, cleanly.
4. No FLUTTER ERROR lines in either phase.

## Test file used (local only, integration_test/shots_5667_test.dart)
```dart
// Local-only helper for the #5667 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_5667_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/theme/app_surfaces.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/layout/result_card_frame.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _query = 'קריאת שמע';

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

/// Signals the external capture script and waits until it saved the window.
Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) {
    _note('ABORT: UI not Hebrew or indexing/progress on screen before shot $name');
    File('$_dir/finished.txt').writeAsStringSync('fail');
    exit(5);
  }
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

String _c(Color? c) => c == null
    ? 'none'
    : '#${c.toARGB32().toRadixString(16).padLeft(8, '0')}';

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

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

/// Texts that indicate indexing / progress on screen.
List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains('index'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

/// Logs the navigation rail labels (must be Hebrew) and indexing/progress state.
bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  _note('$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
      'indexingTexts=$busy progressIndicators=$prog '
      'snackbars=${find.byType(SnackBar).evaluate().length} '
      'dialogs=${find.byType(Dialog).evaluate().length}');
  return heOk && !enAny && busy.isEmpty && prog == 0;
}

/// One styled run inside a paragraph.
class _Run {
  _Run(this.text, this.style, this.start);
  final String text;
  final TextStyle? style;
  final int start;
  Color? get bg => style?.backgroundColor ?? style?.background?.color;
}

List<_Run> _runs(InlineSpan root) {
  final out = <_Run>[];
  var offset = 0;
  // effective style: TextSpan styles inherit from parents; walk recursively.
  void walk(InlineSpan s, TextStyle? inherited) {
    if (s is TextSpan) {
      final eff = inherited == null ? s.style : inherited.merge(s.style);
      final t = s.text;
      if (t != null && t.isNotEmpty) {
        out.add(_Run(t, eff, offset));
        offset += t.length;
      }
      for (final c in s.children ?? const <InlineSpan>[]) {
        walk(c, eff);
      }
    } else if (s is PlaceholderSpan) {
      offset += 1;
    }
  }

  walk(root, null);
  return out;
}

/// The hits (text in the search color) inside [paragraphs].
List<({String text, Color? color, Color? bg, FontWeight? weight, Rect? rect, RenderParagraph p})>
_hits(Iterable<RenderParagraph> paragraphs, Set<Color> hitColors) {
  final out = <({String text, Color? color, Color? bg, FontWeight? weight, Rect? rect, RenderParagraph p})>[];
  for (final p in paragraphs) {
    for (final run in _runs(p.text)) {
      final color = run.style?.color;
      if (color == null || !hitColors.contains(color)) continue;
      if (run.text.trim().isEmpty) continue;
      Rect? rect;
      try {
        final boxes = p.getBoxesForSelection(
          TextSelection(baseOffset: run.start, extentOffset: run.start + run.text.length),
        );
        for (final b in boxes) {
          final r = MatrixUtils.transformRect(p.getTransformTo(null), b.toRect());
          rect = rect == null ? r : rect.expandToInclude(r);
        }
      } catch (_) {}
      out.add((text: run.text, color: color, bg: run.bg, weight: run.style?.fontWeight, rect: rect, p: p));
    }
  }
  return out;
}

Iterable<RenderParagraph> _paragraphsUnder(Element root) sync* {
  final list = <RenderParagraph>[];
  void visit(RenderObject o) {
    if (o is RenderParagraph && o.attached && o.hasSize) list.add(o);
    o.visitChildren(visit);
  }

  final ro = root.renderObject;
  if (ro != null) visit(ro);
  yield* list;
}

bool _onScreen(Rect? r, Size screen) =>
    r != null && r.bottom > 0 && r.top < screen.height && r.right > 0 && r.left < screen.width;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('search hit background (#5667) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false; // no DEBUG ribbon in the shots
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
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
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
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
        'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
        'settingsLanguage=${settings.state.settingsLanguageCode} '
        'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}');
    _uiCheck('$_phase/startup');
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('tabs closed; dark=${settings.state.isDarkMode} followSystem=${settings.state.followSystemTheme} '
        'searchShowPreview=${settings.state.searchShowPreview}');

    // ---- 1. full-text search the way a user does: nav rail "חיפוש" → dialog
    final navSearch = find.text('חיפוש');
    _note('nav "חיפוש" texts=${navSearch.evaluate().length}');
    final navItem = find.ancestor(of: navSearch.first, matching: find.byType(NavRailItem));
    final navBtn = find.descendant(of: navItem, matching: find.byType(IconButton));
    _note('nav rail item "חיפוש": items=${navItem.evaluate().length} iconButtons=${navBtn.evaluate().length}');
    await tester.tap(navBtn.first);
    final dialogUp = await _waitUntil(
      tester,
      () => find.byType(SearchDialog).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 20),
      throwOnTimeout: false,
    );
    _note('search dialog open=$dialogUp');
    if (!dialogUp) {
      _note('ABORT: search dialog did not open');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(6);
    }
    await _pumpFor(tester, const Duration(seconds: 2));
    final field = find.descendant(
      of: find.byType(EnhancedSearchField),
      matching: find.byType(EditableText),
    );
    _note('search field editables=${field.evaluate().length}');
    await tester.tap(field.first);
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await tester.enterText(field.first, _query);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('field text="${(field.evaluate().first.widget as EditableText).controller.text}"');
    final submit = find.byKey(const ValueKey('search-dialog-submit'));
    _note('submit buttons=${submit.evaluate().length}');
    await tester.tap(submit.first);
    await _pumpFor(tester, const Duration(seconds: 1));

    SearchingTab? stab;
    await _waitUntil(tester, () {
      final s = tabs.state.tabs.whereType<SearchingTab>();
      if (s.isEmpty) return false;
      stab = s.last;
      final st = stab!.searchBloc.state;
      return !st.isLoading && st.results.isNotEmpty;
    });
    await _waitUntil(
      tester,
      () => find.byType(EngineResultCard).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    await _pumpFor(tester, const Duration(seconds: 4));
    final sst = stab!.searchBloc.state;
    _note('search query="${sst.searchQuery}" totalResults=${sst.totalResults} displayTotal=${sst.displayTotal} '
        'loaded=${sst.results.length} truncated=${sst.resultsTruncated} screen=${ctx.read<NavigationBloc>().state.currentScreen}');
    for (var i = 0; i < 3 && i < sst.results.length; i++) {
      final r = sst.results[i];
      _note('result ${i + 1}: title="${r.title}" reference="${r.reference}" segment=${r.segment} pdf=${r.isPdf}');
    }

    Rect? card1Rect;
    void logCards(String label) {
      final cs = Theme.of(tester.element(find.byType(EngineResultCard).first)).colorScheme;
      final cards = find.byType(EngineResultCard).evaluate().toList();
      _note('$label cards on screen=${cards.length} cs.error=${_c(cs.error)} cs.errorContainer=${_c(cs.errorContainer)} '
          'expected hit bg (AFTER: errorContainer@0.8)=${_c(cs.errorContainer.withValues(alpha: 0.8))}');
      for (final e in cards) {
        final w = e.widget as EngineResultCard;
        if (w.rank > 3) continue;
        final frame = find.ancestor(of: find.byWidget(w), matching: find.byType(ResultCardFrame));
        final rect = frame.evaluate().isEmpty ? _rectOf(e) : _rectOf(frame.evaluate().first);
        if (w.rank == 1) card1Rect = rect;
        final hits = _hits(_paragraphsUnder(e), {cs.error});
        final bgs = <String, int>{};
        for (final h in hits) {
          final k = 'bg=${_c(h.bg)} weight=${h.weight}';
          bgs[k] = (bgs[k] ?? 0) + 1;
        }
        _note('$label card rank=${w.rank} title="${w.result.title}" rect=${rect == null ? '-' : _r(rect)} '
            'hitSpans=${hits.length} styles=$bgs firstHits=${hits.take(4).map((h) => '"${h.text}"${h.rect == null ? '' : '@${_r(h.rect!)}'}').toList()}');
      }
      _note('$label preview target=${stab!.previewTarget.value?.title} tabs=${tabs.state.tabs.length} '
          'dark=${settings.state.isDarkMode}');
    }

    logCards('$_phase/results/light');
    await _shot(tester, 'results_light');
    if (_phase == 'after') {
      settings.add(const UpdateThemeMode(ThemeMode.dark));
      await _pumpFor(tester, const Duration(seconds: 3));
      logCards('after/results/dark');
      await _shot(tester, 'results_dark');
      settings.add(const UpdateThemeMode(ThemeMode.light));
      await _pumpFor(tester, const Duration(seconds: 3));
    }

    // ---- 2. open the first result in the reader
    final first = find.byWidgetPredicate((w) => w is EngineResultCard && w.rank == 1);
    final firstTitle = find.descendant(of: first, matching: find.text(sst.results.first.title));
    final tapTarget = firstTitle.evaluate().isNotEmpty ? firstTitle.first : first.first;
    final previewOn = settings.state.searchShowPreview;
    final tabsBefore = tabs.state.tabs.length;
    if (previewOn) {
      // With the preview pane on, a single tap previews; a double tap opens.
      _note('preview pane on: double-tapping the first result');
      await tester.tap(tapTarget);
      await tester.pump(const Duration(milliseconds: 80));
      await tester.tap(tapTarget);
    } else {
      _note('preview pane off: tapping the first result');
      await tester.tap(tapTarget);
    }
    var opened = await _waitUntil(
      tester,
      () => tabs.state.tabs.whereType<TextBookTab>().isNotEmpty,
      timeout: const Duration(seconds: 20),
      throwOnTimeout: false,
    );
    if (!opened) {
      _note('no reader tab after the tap(s); preview target=${stab!.previewTarget.value?.title}; '
          'turning preview off and tapping once');
      settings.add(const UpdateSearchShowPreview(false));
      await _pumpFor(tester, const Duration(seconds: 2));
      final again = find.descendant(
        of: find.byWidgetPredicate((w) => w is EngineResultCard && w.rank == 1),
        matching: find.text(sst.results.first.title),
      );
      await tester.tap(again.first);
      opened = await _waitUntil(
        tester,
        () => tabs.state.tabs.whereType<TextBookTab>().isNotEmpty,
        timeout: const Duration(seconds: 20),
        throwOnTimeout: false,
      );
    }
    if (!opened) {
      _note('ABORT: first result did not open a reader tab (tabs=${tabs.state.tabs.length} before=$tabsBefore)');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(7);
    }
    final tab = tabs.state.tabs.whereType<TextBookTab>().last;
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 8));

    void logReader(String label) {
      final st = tab.bloc.state as TextBookLoaded;
      _note('$label tab book="${tab.book.title}" tab.index=${tab.index} searchText="${tab.searchText}" '
          'visibleIndices=${st.visibleIndices.take(8).toList()} selectedIndex=${st.selectedIndex} '
          'split=${st.showSplitView} pageShape=${st.showPageShapeView} screen=${ctx.read<NavigationBloc>().state.currentScreen} '
          'current=${tabs.state.currentTabIndex}/${tabs.state.tabs.length} dark=${settings.state.isDarkMode}');
      final root = find.byType(App).evaluate().first;
      final cs = Theme.of(tester.element(find.byType(NavRailItem).first)).colorScheme;
      final hitC = AppSurfaces.searchHit(cs);
      final curC = AppSurfaces.searchHitCurrent(cs);
      final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
      final searchPs = <RenderParagraph>{
        for (final e in find.byType(TantivySearchResults, skipOffstage: false).evaluate())
          ..._paragraphsUnder(e),
      };
      final all = _hits(_paragraphsUnder(root).where((p) => !searchPs.contains(p)), {hitC, curC})
          .where((h) => _onScreen(h.rect, screen))
          .toList();
      final kinds = <String, int>{};
      for (final h in all) {
        final k = '${h.color == curC ? 'current' : 'hit'} color=${_c(h.color)} bg=${_c(h.bg)}';
        kinds[k] = (kinds[k] ?? 0) + 1;
      }
      _note('$label searchHit=${_c(hitC)} searchHitCurrent=${_c(curC)} '
          'searchHitCurrentBg=${_c(AppSurfaces.searchHitCurrentBackground(cs))} errorContainer@0.8=${_c(cs.errorContainer.withValues(alpha: 0.8))}');
      _note('$label hit marks on screen=${all.length} kinds=$kinds');
      final bgRuns = <String, int>{};
      for (final p in _paragraphsUnder(root).where((p) => !searchPs.contains(p))) {
        if (!_onScreen(p.localToGlobal(Offset.zero) & p.size, screen)) continue;
        for (final run in _runs(p.text)) {
          if (run.bg == null) continue;
          final k = 'color=${_c(run.style?.color)} bg=${_c(run.bg)}';
          bgRuns[k] = (bgRuns[k] ?? 0) + 1;
        }
      }
      _note('$label all on-screen runs with a background: $bgRuns');
      for (final h in all.take(12)) {
        _note('$label   mark "${h.text}" ${h.color == curC ? 'current' : 'hit'} bg=${_c(h.bg)} rect=${h.rect == null ? '-' : _r(h.rect!)} '
            'paragraph=${_r(h.p.localToGlobal(Offset.zero) & h.p.size)}');
      }
      final regular = all.where((h) => h.color == hitC).toList();
      if (regular.isNotEmpty) {
        final h = regular.first;
        final p = h.p;
        final pr = p.localToGlobal(Offset.zero) & p.size;
        final lineH = h.rect!.height;
        _note('$label first regular hit rect=${_r(h.rect!)} lineH=${lineH.toStringAsFixed(1)} '
            'crop3lines=${_r(Rect.fromLTRB(pr.left - 8, h.rect!.top - lineH * 1.3, pr.right + 8, h.rect!.bottom + lineH * 1.3))}');
      }
    }

    logReader('$_phase/reader/light');
    await _shot(tester, 'reader_light');
    if (_phase == 'after') {
      settings.add(const UpdateThemeMode(ThemeMode.dark));
      await _pumpFor(tester, const Duration(seconds: 4));
      logReader('after/reader/dark');
      await _shot(tester, 'reader_dark');
      settings.add(const UpdateThemeMode(ThemeMode.light));
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _note('card1 rect=${card1Rect == null ? '-' : _r(card1Rect!)}');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
