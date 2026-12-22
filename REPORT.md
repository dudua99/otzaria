DONE

# Real-app screenshots for #7855 (TOC heading indent 12 → 24 px per level) — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_7855c_test.dart -d linux`, GTK runner on Xvfb :99 + openbox, window captured with ImageMagick `import -window` by shot_watch.sh). No widget-test rendering.

## Result (from the widget tree)
- BEFORE (dev): NavTreeTile.heading perLevel=12. Heading text right edge per level (wide pane, row right edge 1179): L0 1167, L1 1155, L2 1143 → 12 px steps.
- AFTER (fix): perLevel=24: L0 1167, L1 1143, L2 1119 (L3 1095, L4 1071) → 24 px steps. All pixel differences are inside the nav pane (see diff boxes below).
- Narrowest pane (200 px = SidePaneSpecs.textReaderNav.minPaneWidth), book with 4 displayed levels (עקידת יצחק על חמש מגילות, displayed levels 1–4; DB levels 1–5, level 1 = book title row hidden): heading text width at the deepest level L4 = 80 px BEFORE → 32 px AFTER; L3 rows 92 → 56 px (L3 row with chevron 56 → 20 px); ellipsized visible rows 10/12 BEFORE → 11/12 AFTER ("החלק הראשון" becomes truncated).
- נועם ירושלמי על תענית has only 3 displayed levels (פרק=L0, הלכה=L1, קטע=L2; DB levels 0–3, level 0 = book title, hidden). At 200 px: L2 text 104 → 80 px, L1 (with chevron) 80 → 68 px, no truncation in either phase (short headings). Therefore shot 4 was taken twice: noam_narrow (same book) and deep_narrow (4-level book).

Pixel diff before vs after (ImageMagick AE, bbox WxH+X+Y):
```
dor_light AE=8315 diffbbox=297x528++858++272
dor_dark AE=8308 diffbbox=297x528++858++272
noam_light AE=3358 diffbbox=75x422++1079++321
noam_narrow AE=3358 diffbbox=75x422++1079++345
deep_narrow AE=4289 diffbbox=115x500++1040++296
```

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
4
Mem:              15           3           4           0           7          12
/dev/vda        252G   27G   43G  39% /
uid=0
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (5 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (1 months ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.97.0 (2d8144b78 2026-07-07)
Ubuntu clang version 14.0.6
Build host: NATIVE Ubuntu 24.04 (no chroot). WPE runtime SDK 2.48.7 x86_64 in /opt/wpe-sdk (sha256 ca7e706c…4bcaf verified by tool/ci/download_verified_wpe_sdk.sh; API 403 → release-URL fallback).
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2, libavif15 0.11.1-1ubuntu2, libdav1d6 1.0.0-2 (old-releases.ubuntu.com lunar; icu/dav1d from main, avif from universe), libjpeg.so.62 from libjpeg-turbo 2.1.5 (-DWITH_SIMD=OFF). apt: CI 'Build (Linux)' list + libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0 + openbox imagemagick xdotool x11-utils dbus-x11 fonts-noto-core libgl1-mesa-dri libegl1 mesa-utils locales zstd sqlite3. clang/clang++ → clang-14. pkg-config wpe-platform-2.0 OK.
Locale he_IL.UTF-8; Xvfb :99 1920x1080x24 + openbox; flutter with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE/RUST_LIB_BACKTRACE unset.
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
```
prepare_native_build_dependencies.py created build/linux/x64/debug/CMakeCache.txt; no CMAKE_INSTALL_PREFIX change was needed (as in 4453p).

## Code
- BEFORE = upstream/dev f4a5074dc78cfa604caf20700db7bf02680f2625
- AFTER = f4a5074dc + cherry-pick of 36023361d (test) and 99345cc88 (fix) from fix/heading-indent-7855 → local branch shots-7855-after-local a4c3517a7f04da4d01972523f871321efee84d5c (never pushed). Clean cherry-pick; lib diff only lib/widgets/lists/nav_tree_tile.dart (+2: indentPerLevel: 24 in NavTreeTile.heading).
- Worktree /root/shots7855; same Flutter 3.50.1, same data root, same window 1280x800 (DPR 1.0). pubspec.lock got a cosmetic quote-only rewrite by pub (pdfrx ref) in the worktree; not committed anywhere.

## Library
SeforimLibrary v44-20261218123905: seforim-schema7.db.zst.part-000 896855774120baf636bb44a144102b4cebd7a0558fe02667736bcd5fe304e279, part-001 dfbd9a0eb8bec6d43cdfc28c085e6fdfb7160e0632c5c0ac5d6b73e7e25e9ba3, joined 13ba97ef931718a29a8d16a6f9c5f9cc512df095e574410677c9de7a2b294fc7 (all verified, = values in prbody/7961r-shots) → $HOME/.local/share/otzaria/books/seforim.db + library_loaded.marker. No search index (indexing cancelled via IndexingBloc CancelIndexing in the harness; no toast in any shot).
Books: דור המלקטים - מידות (id 8036), נועם ירושלמי על תענית (id 1767), עקידת יצחק על חמש מגילות (id 8177), opened with openBook() like a library click.

## Shot setup
- Window 1280x800 at (0,0), DPR 1.0. Nav pane opened with ToggleLeftPane(true), tab 'ניווט' (TocViewer).
- Wide pane = 500 px (UpdateSidebarWidth(500); TocViewer rect L705..R1205). Narrowest = 200 px (= SidePaneSpecs.textReaderNav.minPaneWidth; TocViewer L1005..R1205).
- TOC fully expanded via the app's own setting TocExpansionSettings.levelKey = expandAll (0), so every level is visible.
- Theme via UpdateThemeMode(light/dark). Settings restored to sidebar 300 at the end of each run.
- In each shot: nav rail labels Hebrew (ספרייה/איתור/עיון/חיפוש/כלים/הגדרות, no English), indexingTexts=[], progressIndicators=0, snackbars=0, dialogs=0 (see pre-shot lines).

## PNGs (branch qa-shots/7855c-real, commit fe97e5e7f9790dc9e86aceb339577de924e64439, at root)
```
after_deep_narrow.png 1280x800 170203B
after_dor_dark.png 1280x800 102016B
after_dor_light.png 1280x800 104021B
after_noam_light.png 1280x800 152460B
after_noam_narrow.png 1280x800 182426B
before_deep_narrow.png 1280x800 176169B
before_dor_dark.png 1280x800 102030B
before_dor_light.png 1280x800 104034B
before_noam_light.png 1280x800 152474B
before_noam_narrow.png 1280x800 182423B
cmp_deep_narrow.png 446x680 22005B
cmp_dor_light.png 1046x680 27962B
cmp_noam_narrow.png 446x680 18095B
```
- cmp_dor_light.png = crop 520x680+695+120 (nav pane) of before | 6px gray bar | after.
- cmp_deep_narrow.png / cmp_noam_narrow.png = crop 220x680+995+120 (200px pane) of before | gray bar | after.

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
indexing cancelled; indexingTexts now=[]
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 platformLocale=he settingsLanguage=he autoIndex=false dark=false tocExpandLevel=0
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
open "דור המלקטים - מידות": matches=1 ids=[8036]
before/dor_light book="דור המלקטים - מידות" showLeftPane=true tocRoots=1 tocDepth=3 entryLevels(db)=[1, 2, 3] theme=Brightness.light sidebarSetting=500.0 tocExpandLevel=0
before/dor_light NavSidePanel=1 TocViewer=1 tocRect=L705 T140 R1205 B800
before/dor_light pane width (TocViewer) = 500 px
before/dor_light visible heading rows=13 byLevel={1: 2, 2: 11} ellipsized=0
  L1 indent=12 perLevel=12 row=L719 T254 R1179 B302 text=L775 T268 R1155 B288 w=380 "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים"
  L2 indent=24 perLevel=12 row=L719 T303 R1179 B345 text=L739 T314 R1143 B334 w=404 "א] מקורות"
  L2 indent=24 perLevel=12 row=L719 T346 R1179 B388 text=L739 T357 R1143 B377 w=404 "ב] הגדר"
  L2 indent=24 perLevel=12 row=L719 T389 R1179 B431 text=L739 T400 R1143 B420 w=404 "ג] ציורים"
  L2 indent=24 perLevel=12 row=L719 T432 R1179 B474 text=L739 T443 R1143 B463 w=404 "ד] עמיתך"
  L2 indent=24 perLevel=12 row=L719 T475 R1179 B517 text=L739 T486 R1143 B506 w=404 "ה] מדרש"
  L2 indent=24 perLevel=12 row=L719 T518 R1179 B560 text=L739 T529 R1143 B549 w=404 "ו] גר"
  L2 indent=24 perLevel=12 row=L719 T561 R1179 B603 text=L739 T572 R1143 B592 w=404 "ז] אשתו"
  L2 indent=24 perLevel=12 row=L719 T604 R1179 B646 text=L739 T615 R1143 B635 w=404 "ח] אלמנה, יתום"
  L2 indent=24 perLevel=12 row=L719 T647 R1179 B689 text=L739 T658 R1143 B678 w=404 "ט] אונאה במקח וממכר"
  L2 indent=24 perLevel=12 row=L719 T690 R1179 B732 text=L739 T701 R1143 B721 w=404 "י] שלא לכנות שם רע לחבירו"
  L2 indent=24 perLevel=12 row=L719 T733 R1179 B775 text=L739 T744 R1143 B764 w=404 "יא] תשובה"
  L1 indent=12 perLevel=12 row=L719 T776 R1179 B824 text=L775 T790 R1155 B810 w=380 "בצדק תשפט עמיתך"
pre-shot dor_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready dor_light window=1280x800 view=1280x800 dpr=1.0
dark=true
before/dor_dark book="דור המלקטים - מידות" showLeftPane=true tocRoots=1 tocDepth=3 entryLevels(db)=[1, 2, 3] theme=Brightness.dark sidebarSetting=500.0 tocExpandLevel=0
before/dor_dark NavSidePanel=1 TocViewer=1 tocRect=L705 T140 R1205 B800
before/dor_dark pane width (TocViewer) = 500 px
before/dor_dark visible heading rows=13 byLevel={1: 2, 2: 11} ellipsized=0
  L1 indent=12 perLevel=12 row=L719 T254 R1179 B302 text=L775 T268 R1155 B288 w=380 "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים"
  L2 indent=24 perLevel=12 row=L719 T303 R1179 B345 text=L739 T314 R1143 B334 w=404 "א] מקורות"
  L2 indent=24 perLevel=12 row=L719 T346 R1179 B388 text=L739 T357 R1143 B377 w=404 "ב] הגדר"
  L2 indent=24 perLevel=12 row=L719 T389 R1179 B431 text=L739 T400 R1143 B420 w=404 "ג] ציורים"
  L2 indent=24 perLevel=12 row=L719 T432 R1179 B474 text=L739 T443 R1143 B463 w=404 "ד] עמיתך"
  L2 indent=24 perLevel=12 row=L719 T475 R1179 B517 text=L739 T486 R1143 B506 w=404 "ה] מדרש"
  L2 indent=24 perLevel=12 row=L719 T518 R1179 B560 text=L739 T529 R1143 B549 w=404 "ו] גר"
  L2 indent=24 perLevel=12 row=L719 T561 R1179 B603 text=L739 T572 R1143 B592 w=404 "ז] אשתו"
  L2 indent=24 perLevel=12 row=L719 T604 R1179 B646 text=L739 T615 R1143 B635 w=404 "ח] אלמנה, יתום"
  L2 indent=24 perLevel=12 row=L719 T647 R1179 B689 text=L739 T658 R1143 B678 w=404 "ט] אונאה במקח וממכר"
  L2 indent=24 perLevel=12 row=L719 T690 R1179 B732 text=L739 T701 R1143 B721 w=404 "י] שלא לכנות שם רע לחבירו"
  L2 indent=24 perLevel=12 row=L719 T733 R1179 B775 text=L739 T744 R1143 B764 w=404 "יא] תשובה"
  L1 indent=12 perLevel=12 row=L719 T776 R1179 B824 text=L775 T790 R1155 B810 w=380 "בצדק תשפט עמיתך"
pre-shot dor_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready dor_dark window=1280x800 view=1280x800 dpr=1.0
open "נועם ירושלמי על תענית": matches=1 ids=[1767]
before/noam_light book="נועם ירושלמי על תענית" showLeftPane=true tocRoots=1 tocDepth=4 entryLevels(db)=[0, 1, 2, 3] theme=Brightness.light sidebarSetting=500.0 tocExpandLevel=0
before/noam_light NavSidePanel=1 TocViewer=1 tocRect=L705 T140 R1205 B800
before/noam_light pane width (TocViewer) = 500 px
before/noam_light visible heading rows=12 byLevel={0: 2, 1: 4, 2: 6} ellipsized=0
  L0 indent=0 perLevel=12 row=L719 T254 R1179 B302 text=L775 T268 R1167 B288 w=392 "פרק א"
  L1 indent=12 perLevel=12 row=L719 T303 R1179 B351 text=L775 T317 R1155 B337 w=380 "הלכה א"
  L2 indent=24 perLevel=12 row=L719 T352 R1179 B394 text=L739 T363 R1143 B383 w=404 "קטע ב"
  L2 indent=24 perLevel=12 row=L719 T395 R1179 B437 text=L739 T406 R1143 B426 w=404 "קטע ג"
  L1 indent=12 perLevel=12 row=L719 T438 R1179 B486 text=L775 T452 R1155 B472 w=380 "הלכה ב"
  L2 indent=24 perLevel=12 row=L719 T487 R1179 B529 text=L739 T498 R1143 B518 w=404 "קטע ב"
  L1 indent=12 perLevel=12 row=L719 T530 R1179 B578 text=L775 T544 R1155 B564 w=380 "הלכה ג"
  L2 indent=24 perLevel=12 row=L719 T579 R1179 B621 text=L739 T590 R1143 B610 w=404 "קטע ג"
  L2 indent=24 perLevel=12 row=L719 T622 R1179 B664 text=L739 T633 R1143 B653 w=404 "קטע ח"
  L1 indent=12 perLevel=12 row=L719 T665 R1179 B713 text=L775 T679 R1155 B699 w=380 "הלכה ח"
  L2 indent=24 perLevel=12 row=L719 T714 R1179 B756 text=L739 T725 R1143 B745 w=404 "קטע ב"
  L0 indent=0 perLevel=12 row=L719 T757 R1179 B805 text=L775 T771 R1167 B791 w=392 "פרק ב"
pre-shot noam_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready noam_light window=1280x800 view=1280x800 dpr=1.0
before/noam_narrow book="נועם ירושלמי על תענית" showLeftPane=true tocRoots=1 tocDepth=4 entryLevels(db)=[0, 1, 2, 3] theme=Brightness.light sidebarSetting=200.0 tocExpandLevel=0
before/noam_narrow NavSidePanel=1 TocViewer=1 tocRect=L1005 T140 R1205 B800
before/noam_narrow pane width (TocViewer) = 200 px
before/noam_narrow visible heading rows=12 byLevel={0: 2, 1: 4, 2: 6} ellipsized=0
  L0 indent=0 perLevel=12 row=L1019 T278 R1179 B326 text=L1075 T292 R1167 B312 w=92 "פרק א"
  L1 indent=12 perLevel=12 row=L1019 T327 R1179 B375 text=L1075 T341 R1155 B361 w=80 "הלכה א"
  L2 indent=24 perLevel=12 row=L1019 T376 R1179 B418 text=L1039 T387 R1143 B407 w=104 "קטע ב"
  L2 indent=24 perLevel=12 row=L1019 T419 R1179 B461 text=L1039 T430 R1143 B450 w=104 "קטע ג"
  L1 indent=12 perLevel=12 row=L1019 T462 R1179 B510 text=L1075 T476 R1155 B496 w=80 "הלכה ב"
  L2 indent=24 perLevel=12 row=L1019 T511 R1179 B553 text=L1039 T522 R1143 B542 w=104 "קטע ב"
  L1 indent=12 perLevel=12 row=L1019 T554 R1179 B602 text=L1075 T568 R1155 B588 w=80 "הלכה ג"
  L2 indent=24 perLevel=12 row=L1019 T603 R1179 B645 text=L1039 T614 R1143 B634 w=104 "קטע ג"
  L2 indent=24 perLevel=12 row=L1019 T646 R1179 B688 text=L1039 T657 R1143 B677 w=104 "קטע ח"
  L1 indent=12 perLevel=12 row=L1019 T689 R1179 B737 text=L1075 T703 R1155 B723 w=80 "הלכה ח"
  L2 indent=24 perLevel=12 row=L1019 T738 R1179 B780 text=L1039 T749 R1143 B769 w=104 "קטע ב"
  L0 indent=0 perLevel=12 row=L1019 T781 R1179 B829 text=L1075 T795 R1167 B815 w=92 "פרק ב"
pre-shot noam_narrow navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready noam_narrow window=1280x800 view=1280x800 dpr=1.0
open "עקידת יצחק על חמש מגילות": matches=1 ids=[8177]
before/deep_narrow book="עקידת יצחק על חמש מגילות" showLeftPane=true tocRoots=1 tocDepth=5 entryLevels(db)=[1, 2, 3, 4, 5] theme=Brightness.light sidebarSetting=200.0 tocExpandLevel=0
before/deep_narrow NavSidePanel=1 TocViewer=1 tocRect=L1005 T140 R1205 B800
before/deep_narrow pane width (TocViewer) = 200 px
before/deep_narrow visible heading rows=12 byLevel={1: 1, 2: 1, 3: 4, 4: 6} ellipsized=10
  L1 indent=12 perLevel=12 row=L1019 T278 R1179 B326 text=L1075 T292 R1155 B312 w=80 ELLIPSIZED "מגילת אסתר"
  L2 indent=24 perLevel=12 row=L1019 T327 R1179 B375 text=L1075 T341 R1143 B361 w=68 ELLIPSIZED "ביאור רבי יצחק עראמה"
  L3 indent=36 perLevel=12 row=L1019 T376 R1179 B418 text=L1039 T387 R1131 B407 w=92 ELLIPSIZED "הקדמת מגילת אסתר"
  L3 indent=36 perLevel=12 row=L1019 T419 R1179 B461 text=L1039 T430 R1131 B450 w=92 "מבוא"
  L3 indent=36 perLevel=12 row=L1019 T462 R1179 B504 text=L1039 T473 R1131 B493 w=92 "החלק הראשון"
  L3 indent=36 perLevel=12 row=L1019 T505 R1179 B553 text=L1075 T519 R1131 B539 w=56 ELLIPSIZED "תשובות על ספיקות החלק הראשון"
  L4 indent=48 perLevel=12 row=L1019 T554 R1179 B596 text=L1039 T565 R1119 B585 w=80 ELLIPSIZED "מטרות המשתה"
  L4 indent=48 perLevel=12 row=L1019 T597 R1179 B639 text=L1039 T608 R1119 B628 w=80 ELLIPSIZED "הצגת עושרו של המלך"
  L4 indent=48 perLevel=12 row=L1019 T640 R1179 B682 text=L1039 T651 R1119 B671 w=80 ELLIPSIZED "עוצם המשתה וטעם הזכרתו במגילה"
  L4 indent=48 perLevel=12 row=L1019 T683 R1179 B725 text=L1039 T694 R1119 B714 w=80 ELLIPSIZED "מדוע מיאנה ושתי?"
  L4 indent=48 perLevel=12 row=L1019 T726 R1179 B768 text=L1039 T737 R1119 B757 w=80 ELLIPSIZED "היאך נשמט משפט ושתי מיד ״יודעי דת ודין״ ליד ״יודעי העיתים״"
  L4 indent=48 perLevel=12 row=L1019 T769 R1179 B811 text=L1039 T780 R1119 B800 w=80 ELLIPSIZED "טעם החומרה בגזר דינה של ושתי"
pre-shot deep_narrow navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready deep_narrow window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
18:00:01 watching /root/s78run/shots_before
18:05:00 captured dor_light wid=8388611 size=1280x800
18:05:08 captured dor_dark wid=8388611 size=1280x800
18:05:30 captured noam_light wid=8388611 size=1280x800
18:05:37 captured noam_narrow wid=8388611 size=1280x800
18:05:57 captured deep_narrow wid=8388611 size=1280x800
18:06:00 finished
```
## [SHOTS] log — AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
indexing cancelled; indexingTexts now=[]
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 platformLocale=he settingsLanguage=he autoIndex=false dark=false tocExpandLevel=0
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
open "דור המלקטים - מידות": matches=1 ids=[8036]
after/dor_light book="דור המלקטים - מידות" showLeftPane=true tocRoots=1 tocDepth=3 entryLevels(db)=[1, 2, 3] theme=Brightness.light sidebarSetting=500.0 tocExpandLevel=0
after/dor_light NavSidePanel=1 TocViewer=1 tocRect=L705 T140 R1205 B800
after/dor_light pane width (TocViewer) = 500 px
after/dor_light visible heading rows=13 byLevel={1: 2, 2: 11} ellipsized=0
  L1 indent=24 perLevel=24 row=L719 T254 R1179 B302 text=L775 T268 R1143 B288 w=368 "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים"
  L2 indent=48 perLevel=24 row=L719 T303 R1179 B345 text=L739 T314 R1119 B334 w=380 "א] מקורות"
  L2 indent=48 perLevel=24 row=L719 T346 R1179 B388 text=L739 T357 R1119 B377 w=380 "ב] הגדר"
  L2 indent=48 perLevel=24 row=L719 T389 R1179 B431 text=L739 T400 R1119 B420 w=380 "ג] ציורים"
  L2 indent=48 perLevel=24 row=L719 T432 R1179 B474 text=L739 T443 R1119 B463 w=380 "ד] עמיתך"
  L2 indent=48 perLevel=24 row=L719 T475 R1179 B517 text=L739 T486 R1119 B506 w=380 "ה] מדרש"
  L2 indent=48 perLevel=24 row=L719 T518 R1179 B560 text=L739 T529 R1119 B549 w=380 "ו] גר"
  L2 indent=48 perLevel=24 row=L719 T561 R1179 B603 text=L739 T572 R1119 B592 w=380 "ז] אשתו"
  L2 indent=48 perLevel=24 row=L719 T604 R1179 B646 text=L739 T615 R1119 B635 w=380 "ח] אלמנה, יתום"
  L2 indent=48 perLevel=24 row=L719 T647 R1179 B689 text=L739 T658 R1119 B678 w=380 "ט] אונאה במקח וממכר"
  L2 indent=48 perLevel=24 row=L719 T690 R1179 B732 text=L739 T701 R1119 B721 w=380 "י] שלא לכנות שם רע לחבירו"
  L2 indent=48 perLevel=24 row=L719 T733 R1179 B775 text=L739 T744 R1119 B764 w=380 "יא] תשובה"
  L1 indent=24 perLevel=24 row=L719 T776 R1179 B824 text=L775 T790 R1143 B810 w=368 "בצדק תשפט עמיתך"
pre-shot dor_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready dor_light window=1280x800 view=1280x800 dpr=1.0
dark=true
after/dor_dark book="דור המלקטים - מידות" showLeftPane=true tocRoots=1 tocDepth=3 entryLevels(db)=[1, 2, 3] theme=Brightness.dark sidebarSetting=500.0 tocExpandLevel=0
after/dor_dark NavSidePanel=1 TocViewer=1 tocRect=L705 T140 R1205 B800
after/dor_dark pane width (TocViewer) = 500 px
after/dor_dark visible heading rows=13 byLevel={1: 2, 2: 11} ellipsized=0
  L1 indent=24 perLevel=24 row=L719 T254 R1179 B302 text=L775 T268 R1143 B288 w=368 "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים"
  L2 indent=48 perLevel=24 row=L719 T303 R1179 B345 text=L739 T314 R1119 B334 w=380 "א] מקורות"
  L2 indent=48 perLevel=24 row=L719 T346 R1179 B388 text=L739 T357 R1119 B377 w=380 "ב] הגדר"
  L2 indent=48 perLevel=24 row=L719 T389 R1179 B431 text=L739 T400 R1119 B420 w=380 "ג] ציורים"
  L2 indent=48 perLevel=24 row=L719 T432 R1179 B474 text=L739 T443 R1119 B463 w=380 "ד] עמיתך"
  L2 indent=48 perLevel=24 row=L719 T475 R1179 B517 text=L739 T486 R1119 B506 w=380 "ה] מדרש"
  L2 indent=48 perLevel=24 row=L719 T518 R1179 B560 text=L739 T529 R1119 B549 w=380 "ו] גר"
  L2 indent=48 perLevel=24 row=L719 T561 R1179 B603 text=L739 T572 R1119 B592 w=380 "ז] אשתו"
  L2 indent=48 perLevel=24 row=L719 T604 R1179 B646 text=L739 T615 R1119 B635 w=380 "ח] אלמנה, יתום"
  L2 indent=48 perLevel=24 row=L719 T647 R1179 B689 text=L739 T658 R1119 B678 w=380 "ט] אונאה במקח וממכר"
  L2 indent=48 perLevel=24 row=L719 T690 R1179 B732 text=L739 T701 R1119 B721 w=380 "י] שלא לכנות שם רע לחבירו"
  L2 indent=48 perLevel=24 row=L719 T733 R1179 B775 text=L739 T744 R1119 B764 w=380 "יא] תשובה"
  L1 indent=24 perLevel=24 row=L719 T776 R1179 B824 text=L775 T790 R1143 B810 w=368 "בצדק תשפט עמיתך"
pre-shot dor_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready dor_dark window=1280x800 view=1280x800 dpr=1.0
open "נועם ירושלמי על תענית": matches=1 ids=[1767]
after/noam_light book="נועם ירושלמי על תענית" showLeftPane=true tocRoots=1 tocDepth=4 entryLevels(db)=[0, 1, 2, 3] theme=Brightness.light sidebarSetting=500.0 tocExpandLevel=0
after/noam_light NavSidePanel=1 TocViewer=1 tocRect=L705 T140 R1205 B800
after/noam_light pane width (TocViewer) = 500 px
after/noam_light visible heading rows=12 byLevel={0: 2, 1: 4, 2: 6} ellipsized=0
  L0 indent=0 perLevel=24 row=L719 T254 R1179 B302 text=L775 T268 R1167 B288 w=392 "פרק א"
  L1 indent=24 perLevel=24 row=L719 T303 R1179 B351 text=L775 T317 R1143 B337 w=368 "הלכה א"
  L2 indent=48 perLevel=24 row=L719 T352 R1179 B394 text=L739 T363 R1119 B383 w=380 "קטע ב"
  L2 indent=48 perLevel=24 row=L719 T395 R1179 B437 text=L739 T406 R1119 B426 w=380 "קטע ג"
  L1 indent=24 perLevel=24 row=L719 T438 R1179 B486 text=L775 T452 R1143 B472 w=368 "הלכה ב"
  L2 indent=48 perLevel=24 row=L719 T487 R1179 B529 text=L739 T498 R1119 B518 w=380 "קטע ב"
  L1 indent=24 perLevel=24 row=L719 T530 R1179 B578 text=L775 T544 R1143 B564 w=368 "הלכה ג"
  L2 indent=48 perLevel=24 row=L719 T579 R1179 B621 text=L739 T590 R1119 B610 w=380 "קטע ג"
  L2 indent=48 perLevel=24 row=L719 T622 R1179 B664 text=L739 T633 R1119 B653 w=380 "קטע ח"
  L1 indent=24 perLevel=24 row=L719 T665 R1179 B713 text=L775 T679 R1143 B699 w=368 "הלכה ח"
  L2 indent=48 perLevel=24 row=L719 T714 R1179 B756 text=L739 T725 R1119 B745 w=380 "קטע ב"
  L0 indent=0 perLevel=24 row=L719 T757 R1179 B805 text=L775 T771 R1167 B791 w=392 "פרק ב"
pre-shot noam_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready noam_light window=1280x800 view=1280x800 dpr=1.0
after/noam_narrow book="נועם ירושלמי על תענית" showLeftPane=true tocRoots=1 tocDepth=4 entryLevels(db)=[0, 1, 2, 3] theme=Brightness.light sidebarSetting=200.0 tocExpandLevel=0
after/noam_narrow NavSidePanel=1 TocViewer=1 tocRect=L1005 T140 R1205 B800
after/noam_narrow pane width (TocViewer) = 200 px
after/noam_narrow visible heading rows=12 byLevel={0: 2, 1: 4, 2: 6} ellipsized=0
  L0 indent=0 perLevel=24 row=L1019 T278 R1179 B326 text=L1075 T292 R1167 B312 w=92 "פרק א"
  L1 indent=24 perLevel=24 row=L1019 T327 R1179 B375 text=L1075 T341 R1143 B361 w=68 "הלכה א"
  L2 indent=48 perLevel=24 row=L1019 T376 R1179 B418 text=L1039 T387 R1119 B407 w=80 "קטע ב"
  L2 indent=48 perLevel=24 row=L1019 T419 R1179 B461 text=L1039 T430 R1119 B450 w=80 "קטע ג"
  L1 indent=24 perLevel=24 row=L1019 T462 R1179 B510 text=L1075 T476 R1143 B496 w=68 "הלכה ב"
  L2 indent=48 perLevel=24 row=L1019 T511 R1179 B553 text=L1039 T522 R1119 B542 w=80 "קטע ב"
  L1 indent=24 perLevel=24 row=L1019 T554 R1179 B602 text=L1075 T568 R1143 B588 w=68 "הלכה ג"
  L2 indent=48 perLevel=24 row=L1019 T603 R1179 B645 text=L1039 T614 R1119 B634 w=80 "קטע ג"
  L2 indent=48 perLevel=24 row=L1019 T646 R1179 B688 text=L1039 T657 R1119 B677 w=80 "קטע ח"
  L1 indent=24 perLevel=24 row=L1019 T689 R1179 B737 text=L1075 T703 R1143 B723 w=68 "הלכה ח"
  L2 indent=48 perLevel=24 row=L1019 T738 R1179 B780 text=L1039 T749 R1119 B769 w=80 "קטע ב"
  L0 indent=0 perLevel=24 row=L1019 T781 R1179 B829 text=L1075 T795 R1167 B815 w=92 "פרק ב"
pre-shot noam_narrow navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready noam_narrow window=1280x800 view=1280x800 dpr=1.0
open "עקידת יצחק על חמש מגילות": matches=1 ids=[8177]
after/deep_narrow book="עקידת יצחק על חמש מגילות" showLeftPane=true tocRoots=1 tocDepth=5 entryLevels(db)=[1, 2, 3, 4, 5] theme=Brightness.light sidebarSetting=200.0 tocExpandLevel=0
after/deep_narrow NavSidePanel=1 TocViewer=1 tocRect=L1005 T140 R1205 B800
after/deep_narrow pane width (TocViewer) = 200 px
after/deep_narrow visible heading rows=12 byLevel={1: 1, 2: 1, 3: 4, 4: 6} ellipsized=11
  L1 indent=24 perLevel=24 row=L1019 T278 R1179 B326 text=L1075 T292 R1143 B312 w=68 ELLIPSIZED "מגילת אסתר"
  L2 indent=48 perLevel=24 row=L1019 T327 R1179 B375 text=L1075 T341 R1119 B361 w=44 ELLIPSIZED "ביאור רבי יצחק עראמה"
  L3 indent=72 perLevel=24 row=L1019 T376 R1179 B418 text=L1039 T387 R1095 B407 w=56 ELLIPSIZED "הקדמת מגילת אסתר"
  L3 indent=72 perLevel=24 row=L1019 T419 R1179 B461 text=L1039 T430 R1095 B450 w=56 "מבוא"
  L3 indent=72 perLevel=24 row=L1019 T462 R1179 B504 text=L1039 T473 R1095 B493 w=56 ELLIPSIZED "החלק הראשון"
  L3 indent=72 perLevel=24 row=L1019 T505 R1179 B553 text=L1075 T519 R1095 B539 w=20 ELLIPSIZED "תשובות על ספיקות החלק הראשון"
  L4 indent=96 perLevel=24 row=L1019 T554 R1179 B596 text=L1039 T565 R1071 B585 w=32 ELLIPSIZED "מטרות המשתה"
  L4 indent=96 perLevel=24 row=L1019 T597 R1179 B639 text=L1039 T608 R1071 B628 w=32 ELLIPSIZED "הצגת עושרו של המלך"
  L4 indent=96 perLevel=24 row=L1019 T640 R1179 B682 text=L1039 T651 R1071 B671 w=32 ELLIPSIZED "עוצם המשתה וטעם הזכרתו במגילה"
  L4 indent=96 perLevel=24 row=L1019 T683 R1179 B725 text=L1039 T694 R1071 B714 w=32 ELLIPSIZED "מדוע מיאנה ושתי?"
  L4 indent=96 perLevel=24 row=L1019 T726 R1179 B768 text=L1039 T737 R1071 B757 w=32 ELLIPSIZED "היאך נשמט משפט ושתי מיד ״יודעי דת ודין״ ליד ״יודעי העיתים״"
  L4 indent=96 perLevel=24 row=L1019 T769 R1179 B811 text=L1039 T780 R1071 B800 w=32 ELLIPSIZED "טעם החומרה בגזר דינה של ושתי"
pre-shot deep_narrow navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready deep_narrow window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
18:06:44 watching /root/s78run/shots_after
18:09:43 captured dor_light wid=8388611 size=1280x800
18:09:50 captured dor_dark wid=8388611 size=1280x800
18:10:11 captured noam_light wid=8388611 size=1280x800
18:10:18 captured noam_narrow wid=8388611 size=1280x800
18:10:36 captured deep_narrow wid=8388611 size=1280x800
18:10:40 finished
```

## What did not go as planned
- Fresh machine: WPE SDK, lunar libs, libjpeg62, locale, capture tools and library all had to be installed (steps above, as in 4453p). Each phase ran exactly once; no FLUTTER ERROR lines in either run.
- The first BEFORE build printed 'ERROR: File modified during build. Build must be rerun.' (sentry native dep) and flutter re-ran the build by itself; the run then passed.
- נועם ירושלמי על תענית has 3 displayed TOC levels, not 4, so a second narrow shot uses עקידת יצחק על חמש מגילות (4 displayed levels, long headings).
- The 'indent=' column in the log is level×perLevel (the tile's computed indent); the measured text right edges confirm the actual step (12 vs 24 px). Rows with an expand chevron have the chevron on the left (text starts at L775 / L1075).
- Observation for the PR: at the minimum pane width (200 px) with 4 levels, the fix leaves only 32 px of heading text at level 4 (80 px before) and 20 px for a level-3 row with a chevron.

## Test file used (local only, integration_test/shots_7855c_test.dart — never committed)
```dart
// Local-only harness for the #7855 real-app screenshots (never committed).
// Drives the real Otzaria Linux app: opens text books with the navigation
// (TOC) pane, light/dark, wide/narrow pane; shot_watch.sh captures the window.
// Run: flutter test integration_test/shots_7855c_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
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
import 'package:otzaria/text_book/view/toc_expansion_settings.dart';
import 'package:otzaria/text_book/view/toc_navigator_screen.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _wide = 500.0;
const _narrow = 200.0; // SidePaneSpecs.textReaderNav.minPaneWidth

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
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 2));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _note('WARNING: UI not clean before shot $name');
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

TextBookTab? _currentTab(BuildContext ctx) {
  final s = ctx.read<TabsBloc>().state;
  if (s.tabs.isEmpty) return null;
  final t = s.tabs[s.currentTabIndex];
  return t is TextBookTab ? t : null;
}

Future<TextBookTab> _openByTitle(
  WidgetTester tester,
  BuildContext ctx,
  String title,
) async {
  final library = await DataRepository.instance.library;
  final books = library
      .getAllBooks()
      .whereType<TextBook>()
      .where((b) => b.title == title)
      .toList();
  _note('open "$title": matches=${books.length} ids=${books.map((b) => b.id).toList()}');
  if (books.isEmpty) _abort('book not found: $title', 4);
  if (!ctx.mounted) _abort('ctx unmounted', 5);
  openBook(ctx, books.first, 0, '');
  await _waitUntil(
    tester,
    () {
      final t = _currentTab(ctx);
      return t != null && t.book.title == title && t.bloc.state is TextBookLoaded;
    },
    timeout: const Duration(minutes: 2),
  );
  await _pumpFor(tester, const Duration(seconds: 3));
  final tab = _currentTab(ctx)!;
  final st = tab.bloc.state as TextBookLoaded;
  if (!st.showLeftPane) {
    tab.bloc.add(const ToggleLeftPane(true));
    await _pumpFor(tester, const Duration(seconds: 3));
  }
  final navTab = find.descendant(of: find.byType(Tab), matching: find.text('ניווט'));
  if (navTab.evaluate().isNotEmpty) {
    await tester.tap(navTab.first, warnIfMissed: false);
    await _pumpFor(tester, const Duration(seconds: 2));
  }
  await _waitUntil(
    tester,
    () => find.byType(TocViewer).evaluate().isNotEmpty,
    timeout: const Duration(seconds: 30),
    throwOnTimeout: false,
  );
  await _pumpFor(tester, const Duration(seconds: 3));
  return tab;
}

int _tocDepth(List<dynamic> entries) {
  var d = 0;
  for (final e in entries) {
    final c = 1 + _tocDepth(e.children as List<dynamic>);
    if (c > d) d = c;
  }
  return d;
}

void _logToc(String label, BuildContext ctx, TextBookTab tab) {
  final st = tab.bloc.state as TextBookLoaded;
  final levels = <int>{};
  void walk(List<dynamic> es) {
    for (final e in es) {
      levels.add(e.level as int);
      walk(e.children as List<dynamic>);
    }
  }

  walk(st.tableOfContents);
  _note(
    '$label book="${st.book.title}" showLeftPane=${st.showLeftPane} '
    'tocRoots=${st.tableOfContents.length} tocDepth=${_tocDepth(st.tableOfContents)} '
    'entryLevels(db)=${levels.toList()..sort()} '
    'theme=${Theme.of(tester_ctx!).brightness} '
    'sidebarSetting=${ctx.read<SettingsBloc>().state.sidebarWidth} '
    'tocExpandLevel=${TocExpansionSettings.loadLevel()}',
  );
  final panel = find.byType(NavSidePanel);
  final toc = find.byType(TocViewer);
  _note(
    '$label NavSidePanel=${panel.evaluate().length} '
    'TocViewer=${toc.evaluate().length} '
    'tocRect=${toc.evaluate().isEmpty ? '-' : _r(_rectOf(toc.evaluate().first)!)}',
  );
  if (toc.evaluate().isEmpty) return;
  final tocRect = _rectOf(toc.evaluate().first)!;
  _note('$label pane width (TocViewer) = ${tocRect.width.round()} px');
  final tiles = find.descendant(of: toc.first, matching: find.byType(NavTreeTile));
  final rows = <String>[];
  final lvCount = <int, int>{};
  var ellipsized = 0;
  for (final e in tiles.evaluate()) {
    final w = e.widget as NavTreeTile;
    final r = _rectOf(e);
    if (r == null) continue;
    if (r.bottom <= tocRect.top + 1 || r.top >= tocRect.bottom - 1) continue;
    // the title paragraph
    final paras = find
        .descendant(of: find.byElementPredicate((x) => x == e), matching: find.byType(RichText))
        .evaluate()
        .where((p) => (p.widget as RichText).text.toPlainText().trim() == w.title.trim())
        .toList();
    var textInfo = '-';
    if (paras.isNotEmpty) {
      final ro = paras.first.renderObject;
      if (ro is RenderParagraph && ro.hasSize) {
        final pr = ro.localToGlobal(Offset.zero) & ro.size;
        final cut = ro.didExceedMaxLines;
        if (cut) ellipsized++;
        textInfo = 'text=${_r(pr)} w=${pr.width.round()}${cut ? ' ELLIPSIZED' : ''}';
      }
    }
    lvCount[w.level] = (lvCount[w.level] ?? 0) + 1;
    rows.add(
      '  L${w.level} indent=${(w.level * w.indentPerLevel + w.extraIndent).round()} '
      'perLevel=${w.indentPerLevel.round()} row=${_r(r)} $textInfo "${w.title}"',
    );
  }
  _note(
    '$label visible heading rows=${rows.length} byLevel=$lvCount ellipsized=$ellipsized',
  );
  for (final s in rows) {
    _note(s);
  }
}

BuildContext? tester_ctx;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('heading indent (#7855) $_phase', timeout: Timeout.none, (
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
    // Whole TOC expanded, so every level is visible (the app's own
    // "expand all" setting, TocExpansionSettings.expandAll = 0).
    await TocExpansionSettings.saveLevel(TocExpansionSettings.expandAll);
    final libPath = await AppPaths.getLibraryPath();
    final root = await AppPaths.getDataRootPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase paths portable=${AppPaths.isPortable} root=$root lib=$libPath');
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
    settings.add(const UpdateSidebarWidth(_wide));
    ctx.read<IndexingBloc>().add(CancelIndexing());
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('indexing cancelled; indexingTexts now=${_busyTexts()}');
    _note(
      'env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
      'platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)} '
      'dark=${settings.state.isDarkMode} tocExpandLevel=${TocExpansionSettings.loadLevel()}',
    );
    _uiCheck('$_phase/startup');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 2));

    Future<void> themed(ThemeMode m) async {
      settings.add(UpdateThemeMode(m));
      await _pumpFor(tester, const Duration(seconds: 3));
    }

    Future<void> width(double w) async {
      settings.add(UpdateSidebarWidth(w));
      await _pumpFor(tester, const Duration(seconds: 3));
    }

    tester_ctx = ctx;

    // 1. דור המלקטים - מידות, wide, light
    await themed(ThemeMode.light);
    await width(_wide);
    var tab = await _openByTitle(tester, ctx, 'דור המלקטים - מידות');
    tester_ctx = tester.element(find.byType(TocViewer).first);
    _logToc('$_phase/dor_light', ctx, tab);
    await _shot(tester, 'dor_light');

    // 2. same, dark
    await themed(ThemeMode.dark);
    tester_ctx = tester.element(find.byType(TocViewer).first);
    _note('dark=${settings.state.isDarkMode}');
    _logToc('$_phase/dor_dark', ctx, tab);
    await _shot(tester, 'dor_dark');

    // 3. נועם ירושלמי על תענית, wide, light
    await themed(ThemeMode.light);
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    tab = await _openByTitle(tester, ctx, 'נועם ירושלמי על תענית');
    tester_ctx = tester.element(find.byType(TocViewer).first);
    _logToc('$_phase/noam_light', ctx, tab);
    await _shot(tester, 'noam_light');

    // 4a. same book, narrowest pane
    await width(_narrow);
    tester_ctx = tester.element(find.byType(TocViewer).first);
    _logToc('$_phase/noam_narrow', ctx, tab);
    await _shot(tester, 'noam_narrow');

    // 4b. a book with 4 displayed TOC levels and long deep headings, narrowest pane
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    tab = await _openByTitle(tester, ctx, 'עקידת יצחק על חמש מגילות');
    tester_ctx = tester.element(find.byType(TocViewer).first);
    _logToc('$_phase/deep_narrow', ctx, tab);
    await _shot(tester, 'deep_narrow');

    // restore defaults for the next run
    await width(300);
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
run.sh:
```bash
#!/bin/bash
P=$1
export PATH=/root/flutter/bin:$HOME/.cargo/bin:$PATH DISPLAY=:99 LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
export WPE_SDK=/opt/wpe-sdk PKG_CONFIG_PATH=/opt/wpe-sdk/lib/pkgconfig LD_LIBRARY_PATH=/opt/wpe-sdk/lib LIBRARY_PATH=/opt/wpe-sdk/lib JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64 CC=clang CXX=clang++ CFLAGS=-Wno-error=unknown-warning-option CXXFLAGS=-Wno-error=unknown-warning-option
unset RUST_BACKTRACE RUST_LIB_BACKTRACE
rm -rf /root/s78run/shots_$P; mkdir -p /root/s78run/shots_$P /root/s78run/out
rm -f /root/s78run/out/${P}_*.png
bash /root/s78run/shot_watch.sh /root/s78run/shots_$P /root/s78run/out $P &
cd /root/shots7855
flutter test integration_test/shots_7855c_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=/root/s78run/shots_$P --dart-define=PHASE=$P > /root/s78run/run_$P.log 2>&1
echo "EXIT $?" >> /root/s78run/run_$P.log
touch /root/s78run/shots_$P/finished.txt
```
