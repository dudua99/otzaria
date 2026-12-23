DONE

## CORRECTION (08:05Z) — read this first
The first version of this report (Rambam, הלכות יסודי התורה) UNDERESTIMATES the tooltip: that text is fully vocalized, and the nikud marks count toward the 2000-char limit but take no width, so 2000 chars = only ~370 px. On unvocalized text (Tur) 2000 chars = ~600 px, and the tooltip LEAVES THE SCREEN. A second worker (claim/shots-7421s) found this first: **use prbody/7421s-shots2 (qa-shots/7421s-real2) for the reply to Nathaniel.** My own Tur re-run (same build, harness integration_test/shots_7421t_test.dart, included) independently confirms it, numbers from the widget tree:
| case | window | tooltip | row | tooltip rect | placement | off-screen |
|---|---|---|---|---|---|---|
| cut (סימן רצח, 1998 incl. …) | 1280x800 | 480x599 | T352–B394 | T397–B996 | below | 196 px past the bottom |
| longest not cut (סימן תקב, 1991) | 1280x800 | 480x618 | T724–B766 | T103–B721 | above | none |
| cut row at the bottom | 1280x800 | 480x599 | T752–B794 | T150–B749 | above | none |
| cut (סימן רצח) | 1024x700 | 480x599 | T352–B394 | T397–B996 | below | 296 px past the bottom |
| longest not cut (סימן תקב) | 1024x700 | 480x618 | T324–B366 | T369–B987 | below | 287 px past the bottom |
| cut row at the bottom | 1024x700 | 480x599 | T652–B694 | T50–B649 | above | none |
Mechanism: Flutter's Tooltip puts the box below when it fits neither above nor below the row (preferBelow), with no clamping, so a row in the middle of the window gets a box that runs off the bottom. The tooltip never covers the row or the cursor (3 px gap).
Proposal in numbers (no code change): unvocalized text takes ~0.295 px of height per char at 446 px text width. A box fits on one side of ANY row when its height is at most (H − 42)/2 − ~20 px: 309 px at H=700, 359 px at H=800. So a limit of ~1000 chars (box ≈ 305 px) always fits at 1024x700; ~1150 chars at 1280x800. Vocalized text at 1000 chars is ≈ 190 px.
Caveat on my Rambam images: my harness did NOT dismiss the 'הידעת?' live tips (shots2 found one covering the row at 1024x700 in an earlier run of theirs); the widget-tree numbers are unaffected, but my 1024x700 images were not checked for that card. Prefer the shots2 images.
Tur PNGs of my re-run were not pushed (qa-shots/7421s-real2 was taken by shots2 a minute earlier; the same cases are there).

## [SHOTS] log — Tur re-run (1280x800 run, then the 1024x700 run)
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
window 1280x800 navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
open "טור" at 633: lines=7874 line.len=18410
nav pane closed; toggles=1
nav pane opened: tiles=13
opened סימן שא: tiles=15 withTooltip=15 tooltipLens=[1507, 1402, 1620, 1126, 1998, 1997, 88, 2001, 1998, 1995, 739, 1997, 1472, 2001, 1997]
7421s_tur_1280x800_1_cut row title="סימן רצח" titleLen=8 tooltipLen=1998 cut=true tooltipLines=2 rowRect=L899 T352 R1179 B394 (280x42) navListRect=L885 T200 R1205 B800 (320x600) screen=1280x800
7421s_tur_1280x800_1_cut TOOLTIP rect=L774 T397 R1254 B996 (480x599) text=L791 T402 R1237 B991 (446x589) insideScreen=false outTop=-397 outBottom=196 above=false below=true coversRow=false coversCursor=false screenAreaCovered=18.9% heightOfScreen=74.9%
pre-shot 7421s_tur_1280x800_1_cut navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_tur_1280x800_1_cut window=1280x800 view=1280x800 dpr=1.0
open "טור" at 1038: lines=7874 line.len=3675
nav pane closed; toggles=1
nav pane opened: tiles=13
opened סימן תקב: tiles=15 withTooltip=15 tooltipLens=[1999, 2000, 363, 312, 853, 595, 1341, 764, 1809, 2001, 1044, 1087, 1572, 1991, 550]
7421s_tur_1280x800_2_longest_not_cut row title="סימן תקב" titleLen=8 tooltipLen=1991 cut=false tooltipLines=2 rowRect=L899 T724 R1179 B766 (280x42) navListRect=L885 T200 R1205 B800 (320x600) screen=1280x800
7421s_tur_1280x800_2_longest_not_cut TOOLTIP rect=L774 T103 R1254 B721 (480x618) text=L791 T108 R1237 B716 (446x608) insideScreen=true outTop=-103 outBottom=-79 above=true below=false coversRow=false coversCursor=false screenAreaCovered=29.0% heightOfScreen=77.3%
pre-shot 7421s_tur_1280x800_2_longest_not_cut navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_tur_1280x800_2_longest_not_cut window=1280x800 view=1280x800 dpr=1.0
open "טור" at 633: lines=7874 line.len=18410
nav pane closed; toggles=1
nav pane opened: tiles=13
opened סימן שא: tiles=15 withTooltip=15 tooltipLens=[1507, 1402, 1620, 1126, 1998, 1997, 88, 2001, 1998, 1995, 739, 1997, 1472, 2001, 1997]
bottom scroll step 0 row=L899 T352 R1179 B394 (280x42) list=L885 T200 R1205 B800 (320x600) delta=-400
bottom scroll step 1 row=L899 T752 R1179 B794 (280x42) list=L885 T200 R1205 B800 (320x600) delta=0
7421s_tur_1280x800_3_bottom_row row title="סימן רצח" titleLen=8 tooltipLen=1998 cut=true tooltipLines=2 rowRect=L899 T752 R1179 B794 (280x42) navListRect=L885 T200 R1205 B800 (320x600) screen=1280x800
7421s_tur_1280x800_3_bottom_row TOOLTIP rect=L774 T150 R1254 B749 (480x599) text=L791 T155 R1237 B744 (446x589) insideScreen=true outTop=-150 outBottom=-51 above=true below=false coversRow=false coversCursor=false screenAreaCovered=28.1% heightOfScreen=74.9%
pre-shot 7421s_tur_1280x800_3_bottom_row navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_tur_1280x800_3_bottom_row window=1280x800 view=1280x800 dpr=1.0
window 1024x700 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
open "טור" at 633: lines=7874 line.len=18410
nav pane closed; toggles=1
nav pane opened: tiles=11
tile titles: [אורח חיים, כל הפיסקה, הקדמה, סימן א, סימן ב, סימן ג, סימן ד, סימן ה, סימן ו, סימן ז, סימן ח] screenTexts=[ניווט, סינון מפרשים, חיפוש, איתור כותרת, טור, אורח חיים, כל הפיסקה, הקדמה, סימן א, סימן ב, סימן ג, סימן ד, סימן ה, סימן ו, סימן ז, סימן ח, בית יוסף, אורח חיים, סימן שא, סעיף קטן א, אורח חיים, סימן שא, סעיף קטן ב, אורח חיים, סימן שא, סעיף קטן ג, מפרשים על טור, אורח חיים, סימן שא]
ABORT: chapter tile סימן שא not found
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
window 1024x700 navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
open "טור" at 633: lines=7874 line.len=18410
nav pane closed; toggles=1
nav pane opened: tiles=11
opened סימן שא: tiles=13 withTooltip=13 tooltipLens=[1507, 1402, 1620, 1126, 1998, 1997, 88, 2001, 1998, 1995, 739, 1997, 1472]
7421s_tur_1024x700_1_cut row title="סימן רצח" titleLen=8 tooltipLen=1998 cut=true tooltipLines=2 rowRect=L643 T352 R923 B394 (280x42) navListRect=L629 T200 R949 B700 (320x500) screen=1024x700
7421s_tur_1024x700_1_cut TOOLTIP rect=L518 T397 R998 B996 (480x599) text=L535 T402 R981 B991 (446x589) insideScreen=false outTop=-397 outBottom=296 above=false below=true coversRow=false coversCursor=false screenAreaCovered=20.3% heightOfScreen=85.6%
pre-shot 7421s_tur_1024x700_1_cut navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_tur_1024x700_1_cut window=1024x700 view=1024x700 dpr=1.0
open "טור" at 1038: lines=7874 line.len=3675
nav pane closed; toggles=1
nav pane opened: tiles=11
opened סימן תקב: tiles=12 withTooltip=12 tooltipLens=[1044, 1087, 1572, 1991, 550, 686, 201, 1187, 1953, 222, 844, 1417]
7421s_tur_1024x700_2_longest_not_cut row title="סימן תקב" titleLen=8 tooltipLen=1991 cut=false tooltipLines=2 rowRect=L643 T324 R923 B366 (280x42) navListRect=L629 T200 R949 B700 (320x500) screen=1024x700
7421s_tur_1024x700_2_longest_not_cut TOOLTIP rect=L518 T369 R998 B987 (480x618) text=L535 T374 R981 B982 (446x608) insideScreen=false outTop=-369 outBottom=287 above=false below=true coversRow=false coversCursor=false screenAreaCovered=22.2% heightOfScreen=88.3%
pre-shot 7421s_tur_1024x700_2_longest_not_cut navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_tur_1024x700_2_longest_not_cut window=1024x700 view=1024x700 dpr=1.0
open "טור" at 633: lines=7874 line.len=18410
nav pane closed; toggles=1
nav pane opened: tiles=11
opened סימן שא: tiles=13 withTooltip=13 tooltipLens=[1507, 1402, 1620, 1126, 1998, 1997, 88, 2001, 1998, 1995, 739, 1997, 1472]
bottom scroll step 0 row=L643 T352 R923 B394 (280x42) list=L629 T200 R949 B700 (320x500) delta=-300
bottom scroll step 1 row=L643 T652 R923 B694 (280x42) list=L629 T200 R949 B700 (320x500) delta=0
7421s_tur_1024x700_3_bottom_row row title="סימן רצח" titleLen=8 tooltipLen=1998 cut=true tooltipLines=2 rowRect=L643 T652 R923 B694 (280x42) navListRect=L629 T200 R949 B700 (320x500) screen=1024x700
7421s_tur_1024x700_3_bottom_row TOOLTIP rect=L518 T50 R998 B649 (480x599) text=L535 T55 R981 B644 (446x589) insideScreen=true outTop=-50 outBottom=-51 above=true below=false coversRow=false coversCursor=false screenAreaCovered=40.1% heightOfScreen=85.6%
pre-shot 7421s_tur_1024x700_3_bottom_row navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_tur_1024x700_3_bottom_row window=1024x700 view=1024x700 dpr=1.0
finished
```

---
## Original report (Rambam with nikud — underestimates, see above)

# Real-app screenshots for PR #7421 (#7094) — section hover on very long sections — Linux

Task: notes/pr23.md section 7421s (Nathaniel-260: "מה יקרה בקטע ארוך מאוד? תן לי תמונה"). Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_7421_test.dart -d linux`, GTK runner on Xvfb :99 + openbox, window captured with ImageMagick `import -window` by notes/linuxshots/shot_watch.sh). No widget-test rendering. Real library v41. No app code changed; the harness file is local only (included below).

Scenario: book "משנה תורה, הלכות יסודי התורה" (book id 296 in v41) opened at line 42, then a CommentatorsTab from it (the real tab model), nav pane opened with its own toggle button (NavPanelToggleButton, mouse tap), chapter rows tapped with the mouse (real path: selects + expands the chapter), the hovered row found by NavTreeTile.titleTooltip, a synthetic mouse pointer moved to the row centre, 1.5 s wait (tooltip waitDuration is 300 ms), then capture. The tooltip rect was read from the widget tree (the decorated Container that is an ancestor of the RichText whose text equals the tooltip message).
- (1) cut: הלכה ד,ב (line 42, 2268 visible chars in the DB) → tooltip 2001 chars, ends with "…".
- (2) longest not cut: הלכה ה,ד (line 58) → 1869 chars (the longest uncut section in this book that sits in a chapter; the 1871-char DB count = 1869 after whitespace collapse).
- (3) bottom row: הלכה ז,ו (line 82) → 1994 chars incl. "…" (cut). The nav list was scrolled with the mouse wheel until the row's bottom was 6 px above the list bottom (= window bottom).
Windows 1280x800 and 1024x700 (windowManager.setSize, position 0,0; captured image size = view size), DPR 1.0, light theme, Hebrew UI.

## Results (from the widget tree)
| shot | row rect | tooltip rect | place | inside screen | covers row / cursor | % height / % area |
|---|---|---|---|---|---|---|
| 7421s_1280x800_1_cut | L899 T528 R1179 B570 | L774 T154 R1254 B525 (480x371) | above | yes | no / no | 46.4% / 17.4% |
| 7421s_1280x800_2_longest_not_cut | L899 T357 R1179 B399 | L774 T402 R1254 B754 (480x352) | below | yes | no / no | 44.0% / 16.5% |
| 7421s_1280x800_3_bottom_row | L899 T752 R1179 B794 | L774 T359 R1254 B749 (480x390) | above | yes | no / no | 48.8% / 18.3% |
| 7421s_1024x700_1_cut | L643 T433 R923 B475 | L518 T59 R998 B430 (480x371) | above | yes | no / no | 53.0% / 24.8% |
| 7421s_1024x700_2_longest_not_cut | L643 T262 R923 B304 | L518 T307 R998 B659 (480x352) | below | yes | no / no | 50.3% / 23.6% |
| 7421s_1024x700_3_bottom_row | L643 T652 R923 B694 | L518 T259 R998 B649 (480x390) | above | yes | no / no | 55.7% / 26.1% |
Gap between tooltip and row: 3 px in every shot. Text area 446 px wide; ~0.18 px of height per character (2001 chars → 361 px of text).
Pixel check (no image was opened): mean gray inside each tooltip rect 0.830–0.833 with high std-dev (text), page background outside ≈0.91–0.98.
Proposal in numbers (no code change): limit 1200 chars → box ≈230 px (1/3 of a 700 px window); 800 chars → ≈155 px. Measured behaviour gives no reason to lower the limit (never leaves the screen, never covers the row).

## Code
- AFTER = local branch shots-after-7421 (never pushed) = upstream/dev 5d9aabf7e (Merge PR #8023) + clean cherry-pick of the PR commits 3ab72f833 2f1c61d6c 62d237a9f 1a0dfb7ec → 7f308748c 10f573daf 74c222262 00e3b6362. PR head on origin: feat/commentaries-tab-section-hover-7094 @ 1a0dfb7ec (merge-base 24756171f).
- No BEFORE run: on dev there is no section tooltip at all (shown already in qa-shots/7094fd-real).

## PNGs (branch qa-shots/7421s-real, commit f7a58962f6f304cd906278c8529760a292bf5bbd, at root)
- 7421s_1024x700_1_cut.png 1024x700 240348B
- 7421s_1024x700_2_longest_not_cut.png 1024x700 218875B
- 7421s_1024x700_3_bottom_row.png 1024x700 265650B
- 7421s_1280x800_1_cut.png 1280x800 138020B
- 7421s_1280x800_2_longest_not_cut.png 1280x800 270570B
- 7421s_1280x800_3_bottom_row.png 1280x800 350137B

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
x86_64
4
Mem:              15           0          12           0           2          15
/dev/vda        252G   27G   43G  38% /
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (5 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (1 months ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.97.0 (2d8144b78 2026-07-07)
Ubuntu clang version 14.0.6
Build host: NATIVE Ubuntu 24.04 (no chroot); WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c…4bcaf verified; api.github.com 403 → release-URL fallback) in /opt/wpe-sdk
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2, libavif15 0.11.1-1ubuntu2, libdav1d6 1.0.0-2 (lunar, old-releases universe/main), libjpeg.so.62 (libjpeg-turbo 2.1.5 -DWITH_SIMD=OFF); apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
Locale he_IL.UTF-8; Xvfb 1920x1080x24 + openbox; LANG/LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
```
CMakeCache: appended CMAKE_INSTALL_PREFIX:PATH=/root/shots7421/build/linux/x64/debug/bundle before the first build.

## Library
SeforimLibrary v41-20261126162443: DB parts 9ab3a8f4…/ae0cd413… verified → ~/.local/share/otzaria/books/seforim.db; index parts 7420c6d0…/bcaaf635… verified → ~/.local/share/otzaria/index (53 files); library_loaded.marker.

## What did not go as planned
Harness iterations (6 runs, only the last is used): the commentators tab opens with its nav pane closed (opened with its toggle button); chapters below the fold are not built (mouse-wheel scroll until the chapter row exists); Scrollable.ensureVisible inside ScrollablePositionedList lost the row (replaced by wheel scrolling); ז,ו turned out to be cut too (1994 incl. …), so (3) is a cut tooltip. No FLUTTER ERROR lines in the final run. The test ends with exit(0) after finished.txt (flutter test reports EXIT 79, expected for this harness).

## [SHOTS] log (final run)
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
book "משנה תורה, הלכות יסודי התורה" lines=100 commentators=0 line42.len=2268 line58.len=1931 line82.len=2419
tabs=[TextBookTab:משנה תורה, הלכות יסודי התורה, CommentatorsTab:מפרשים | משנה תורה, הלכות יסודי התורה] current=1
window 1280x800 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
nav pane closed; toggles=1
nav pane opened: tiles=13
opened פרק ד: tiles=13 withTooltip=8 tooltipLens=[623, 2001, 406, 388, 1071, 307, 487, 931]
7421s_1280x800_1_cut row title="(ב) דֶּרֶךְ הָאֵשׁ וְהָרוּחַ לִהְיוֹת..." titleLen=40 tooltipLen=2001 cut=true tooltipLines=1 rowRect=L899 T528 R1179 B570 (280x42) navListRect=L885 T200 R1205 B800 (320x600) screen=1280x800
7421s_1280x800_1_cut TOOLTIP rect=L774 T154 R1254 B525 (480x371) text=L791 T159 R1237 B520 (446x361) insideScreen=true outTop=-154 outBottom=-275 above=true below=false coversRow=false coversCursor=false screenAreaCovered=17.4% heightOfScreen=46.4%
pre-shot 7421s_1280x800_1_cut navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_1280x800_1_cut window=1280x800 view=1280x800 dpr=1.0
opened פרק ה: tiles=15 withTooltip=11 tooltipLens=[583, 757, 368, 1869, 672, 460, 561, 736, 400, 587, 1496]
7421s_1280x800_2_longest_not_cut row title="(ד) כָּל מִי שֶׁנֶּאֱמַר בּוֹ יַעֲבֹר..." titleLen=40 tooltipLen=1869 cut=false tooltipLines=1 rowRect=L899 T357 R1179 B399 (280x42) navListRect=L885 T200 R1205 B800 (320x600) screen=1280x800
7421s_1280x800_2_longest_not_cut TOOLTIP rect=L774 T402 R1254 B754 (480x352) text=L791 T407 R1237 B749 (446x342) insideScreen=true outTop=-402 outBottom=-46 above=false below=true coversRow=false coversCursor=false screenAreaCovered=16.5% heightOfScreen=44.0%
pre-shot 7421s_1280x800_2_longest_not_cut navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_1280x800_2_longest_not_cut window=1280x800 view=1280x800 dpr=1.0
opened פרק ז: tiles=14 withTooltip=7 tooltipLens=[1429, 732, 749, 519, 194, 1994, 1573]
bottom scroll step 0 row=L899 T560 R1179 B602 (280x42) list=L885 T200 R1205 B800 (320x600) delta=-192
bottom scroll step 1 row=L899 T752 R1179 B794 (280x42) list=L885 T200 R1205 B800 (320x600) delta=0
7421s_1280x800_3_bottom_row row title="(ו) כָּל הַדְּבָרִים שֶׁאָמַרְנוּ הֵם..." titleLen=40 tooltipLen=1994 cut=true tooltipLines=1 rowRect=L899 T752 R1179 B794 (280x42) navListRect=L885 T200 R1205 B800 (320x600) screen=1280x800
7421s_1280x800_3_bottom_row TOOLTIP rect=L774 T359 R1254 B749 (480x390) text=L791 T364 R1237 B744 (446x380) insideScreen=true outTop=-359 outBottom=-51 above=true below=false coversRow=false coversCursor=false screenAreaCovered=18.3% heightOfScreen=48.8%
pre-shot 7421s_1280x800_3_bottom_row navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_1280x800_3_bottom_row window=1280x800 view=1280x800 dpr=1.0
window 1024x700 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
opened פרק ד: tiles=12 withTooltip=8 tooltipLens=[623, 2001, 406, 388, 1071, 307, 487, 931]
7421s_1024x700_1_cut row title="(ב) דֶּרֶךְ הָאֵשׁ וְהָרוּחַ לִהְיוֹת..." titleLen=40 tooltipLen=2001 cut=true tooltipLines=1 rowRect=L643 T433 R923 B475 (280x42) navListRect=L629 T200 R949 B700 (320x500) screen=1024x700
7421s_1024x700_1_cut TOOLTIP rect=L518 T59 R998 B430 (480x371) text=L535 T64 R981 B425 (446x361) insideScreen=true outTop=-59 outBottom=-270 above=true below=false coversRow=false coversCursor=false screenAreaCovered=24.8% heightOfScreen=53.0%
pre-shot 7421s_1024x700_1_cut navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_1024x700_1_cut window=1024x700 view=1024x700 dpr=1.0
opened פרק ה: tiles=12 withTooltip=10 tooltipLens=[757, 368, 1869, 672, 460, 561, 736, 400, 587, 1496]
7421s_1024x700_2_longest_not_cut row title="(ד) כָּל מִי שֶׁנֶּאֱמַר בּוֹ יַעֲבֹר..." titleLen=40 tooltipLen=1869 cut=false tooltipLines=1 rowRect=L643 T262 R923 B304 (280x42) navListRect=L629 T200 R949 B700 (320x500) screen=1024x700
7421s_1024x700_2_longest_not_cut TOOLTIP rect=L518 T307 R998 B659 (480x352) text=L535 T312 R981 B654 (446x342) insideScreen=true outTop=-307 outBottom=-41 above=false below=true coversRow=false coversCursor=false screenAreaCovered=23.6% heightOfScreen=50.3%
pre-shot 7421s_1024x700_2_longest_not_cut navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_1024x700_2_longest_not_cut window=1024x700 view=1024x700 dpr=1.0
opened פרק ז: tiles=12 withTooltip=7 tooltipLens=[1429, 732, 749, 519, 194, 1994, 1573]
bottom scroll step 0 row=L643 T460 R923 B502 (280x42) list=L629 T200 R949 B700 (320x500) delta=-192
bottom scroll step 1 row=L643 T652 R923 B694 (280x42) list=L629 T200 R949 B700 (320x500) delta=0
7421s_1024x700_3_bottom_row row title="(ו) כָּל הַדְּבָרִים שֶׁאָמַרְנוּ הֵם..." titleLen=40 tooltipLen=1994 cut=true tooltipLines=1 rowRect=L643 T652 R923 B694 (280x42) navListRect=L629 T200 R949 B700 (320x500) screen=1024x700
7421s_1024x700_3_bottom_row TOOLTIP rect=L518 T259 R998 B649 (480x390) text=L535 T264 R981 B644 (446x380) insideScreen=true outTop=-259 outBottom=-51 above=true below=false coversRow=false coversCursor=false screenAreaCovered=26.1% heightOfScreen=55.7%
pre-shot 7421s_1024x700_3_bottom_row navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 7421s_1024x700_3_bottom_row window=1024x700 view=1024x700 dpr=1.0
finished
```
watch.log:
```
07:13:57 watching /tmp/shots_after
07:15:02 captured 7421s_1280x800_1_cut wid=8388611 size=1280x800
07:15:10 captured 7421s_1280x800_2_longest_not_cut wid=8388611 size=1280x800
07:15:19 captured 7421s_1280x800_3_bottom_row wid=8388611 size=1280x800
07:15:29 captured 7421s_1024x700_1_cut wid=8388611 size=1024x700
07:15:38 captured 7421s_1024x700_2_longest_not_cut wid=8388611 size=1024x700
07:15:46 captured 7421s_1024x700_3_bottom_row wid=8388611 size=1024x700
07:15:51 finished
```
