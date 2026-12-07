DONE

# Real-app screenshots for #6080c (fix/narrow-search-preview-6080c) — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_6080c_test.dart -d linux`, GTK runner on Xvfb :99 + openbox), window captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering. Re-run from scratch: the files pushed at 23:46Z were NOT reused; commit d5e03dedf on top of 118a977ef replaces all of them.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0           4           0          10          14
/dev/vda        252G   27G   43G  39% /
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Framework • revision ae9b586f34 (3 weeks ago) • 2026-11-18 17:01:07 -0800
Engine • hash 51379e6df48ea8ee7205623b90fe66491cad8df3 (revision 4d35714800) (19 days ago) • 2026-11-18 01:50:07.000Z
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Build host: NATIVE Ubuntu 24.04 (no chroot/docker); apt deps of the CI "Build (Linux)" job + capture tools
WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c…4bcaf verified; api.github.com 403 -> release-URL fallback) in /opt/wpe-sdk
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2, libavif15 0.11.1-1ubuntu2, libdav1d6 1.0.0-2 (lunar, old-releases), libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF); apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
CMAKE_INSTALL_PREFIX appended to the prepared CMakeCache (prepare script wrote none)
Locale: he_IL.UTF-8; Xvfb/openbox/flutter run with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset
```

## Code (exact SHAs)
- Tried first: BEFORE = upstream/dev `1453f4f57e24b7f4307fa29e81ff0ed1e417f26e`, AFTER = dev + the 13 commits cherry-picked (git reported no conflict, local `9d79dadd798db32f41b4ff513bca9f4183e530cd`). **AFTER did not compile**: `lib/search/view/tantivy_search_results.dart:271: 'didUpdateWidget' is already declared` — dev meanwhile added its own `didUpdateWidget` to `_TantivySearchResultsState`, and f70d792dc adds a second one. This is a (semantic) cherry-pick conflict → per task.md fallback:
- **BEFORE = branch base `950b62382cd31a8bc6937337eb26fe98d401491e`**
- **BEFORE-FIX = `b5a1839c5ec527b13a445f8bb28ce19f4eb7ebed`** (branch commit 7/13: the #6727 code + the failing toolbar test, i.e. the narrow preview exists but the toolbar fix b7ee3d7cd is not in yet). Added because on the base the 220-wide area shows NO preview at all (a click opens the book), so the cut toolbar Y-PLONI reported only exists in this intermediate state.
- **AFTER = branch head `8d4ccb0a07032cfd554c473456f3a8aedd8035af`**
- All three: same Flutter 3.50.1, same library, DPR 1.0, light theme, DEBUG banner off, tour skipped, auto-index off. No FLUTTER ERROR lines in any run. Every run: `flutter test` rc=0.
- (Extra) the same scenario was also run on upstream/dev 1453f4f57 and on dev+first 7 cherry-picks: identical numbers to BEFORE / BEFORE-FIX below (dev: click opens the book; dev+7: "הגדל טקסט" R1128 > panel R1116). Those PNGs were not published.

## Library
SeforimLibrary `v41-20261126162443`: DB parts 9ab3a8f4…/ae0cd413… and whole f768b8f8… verified -> `/root/.local/share/otzaria/books/seforim.db`; index parts 7420c6d0…/bcaaf635… and whole 2f5dbbec… verified -> `/root/.local/share/otzaria/index/` (53 files); `library_loaded.marker` touched. Path guard `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` passed in every run.

## Setup of the states
- Query "שבת" (regular full-text search via nav rail "חיפוש" → dialog): totalResults=257457; result 1 "בראשית" (בראשית, פרק ב, seg 36), 2 "שמות" (פרק טז, seg 454), 3 "שמות" (פרק טז, seg 456).
- 220: real split view (`OpenTabInSidePane`, search tab right pane, ratio 0.2 = the split floor, book "בראשית" in the left pane). At window 1280 the SearchResultsLayout is 235 wide; the window was narrowed to **1205x800** to make it exactly **220.0** (L906 R1126). Facet pane closed (narrow default).
- 799: single search tab, preview opened by clicking result 1 at window 1280 (layout 1205, pinned/pushed), then the window narrowed to **874x800** → SearchResultsLayout exactly **799.0**.
- 600 (log only, finding 2): from the 799 state, window 675x800 → layout 600, preview becomes an overlay (panel overlaps result card 1), then Escape.

## What each capture shows (from the [SHOTS] log)
| file | code | window | logged state |
|---|---|---|---|
| before_220.png | base 950b62382 | 1205x800 | results area 220 → click on result 1 opens "בראשית" as a new tab (tabs=2, current=TextBookTab, screen=reading); no BookPreviewPanel. The base has no preview in a narrow area. |
| before_fix_220.png | b5a1839c5 | 1205x800 | results area 220, preview open (panel L916 T210 R1116 B786, w200). Toolbar 1 row (top 224). **"הגדל טקסט" L1080–R1128: outside the panel (R1116), hit-test at its centre does NOT reach it.** The other 3 inside. |
| after_220.png | 8d4ccb0a0 | 1205x800 | same state, same panel rect. **All 4 buttons inside and hit-testable; 2 rows (tops 224, 272)**: הגדל/הקטן/פתח בעיון on row 1, "סגור תצוגה מקדימה" on row 2. |
| toolbar_220_before_fix_vs_after.png | — | 508x140 | crop 250x140+896+200 (panel top incl. the overflow area) of before_fix_220 (left) \| 8px grey \| after_220 (right); `compare -metric AE` of the two crops = 9796 px. |
| after_799_pinned.png | 8d4ccb0a0 | 874x800 | results area 799, preview pinned (pushed): panel L12 R331.6 (w319.6), result cards start at L357.6 (no overlap); 4 buttons, 1 row, all inside. |

Escape (log only):
- 799, preview pushed (not overlay): Escape does not close it in BEFORE-FIX or AFTER (paneIsOpen=true after Escape). Difference: after the 1205→799 transition AFTER keeps focus on `searchResultsArrowNav`, BEFORE-FIX lost it to `search_tab_content` (the results area was rebuilt — the GlobalKey fix 2492a933e).
- 600, preview became an overlay (panelOverlapsCard1=true): **BEFORE-FIX: Escape → still open** (previewTarget "בראשית", paneIsOpen=true, focus search_tab_content). **AFTER: Escape → closed** (previewTarget=null, paneIsOpen=false, 4 result cards still shown, focus stays searchResultsArrowNav). In the AFTER full run (no 600 step) the 799 Escape result was paneIsOpen=true, as above.
- Base 950b62382: no preview exists at 799/600 (narrow layout) — nothing to close.

## PNGs (branch qa-shots/6080c-real, commit d5e03dedf34a9d34fa63c191bd70ef0d95b31953, fast-forward on 118a977ef, at root)
```
before_220.png 1205x800 202725B
before_fix_220.png 1205x800 195192B
after_220.png 1205x800 192249B
after_799_pinned.png 874x800 171171B
toolbar_220_before_fix_vs_after.png 508x140 12429B
```

## Hebrew paragraph for the PR body
צילומים מהאפליקציה האמיתית (Linux, ספרייה v41, ממשק בעברית). אזור תוצאות ברוחב 220 בתצוגה מפוצלת (כרטיסיית החיפוש מימין, ספר משמאל), חיפוש "שבת" ולחיצה על התוצאה הראשונה.
בבסיס (950b62382) לחיצה פותחת את הספר בכרטיסייה חדשה ואין תצוגה מקדימה. בקוד של #6727, לפני תיקון הסרגל (b5a1839c5), התצוגה נפתחת, אבל הכפתור "הגדל טקסט" יוצא מהחלונית: הכפתור ב-1080–1128 וקצה החלונית ב-1116, ולחיצה על מרכזו לא מגיעה אליו. אחרי התיקון (8d4ccb0a0) כל ארבעת הכפתורים בתוך החלונית ולחיצים, ו"סגור תצוגה מקדימה" יורד לשורה שנייה.
באזור ברוחב 799 התצוגה מוצמדת ופתוחה. כשהאזור צר ל-600 התצוגה צפה מעל התוצאות. לפני התיקון Escape לא סוגר אותה, ואחרי התיקון Escape סוגר אותה והתוצאות נשארות.

לפני התיקון / אחרי:
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6080c-real/toolbar_220_before_fix_vs_after.png)
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6080c-real/before_fix_220.png)
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6080c-real/after_220.png)
בסיס (לחיצה פותחת ספר): ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6080c-real/before_220.png)
אזור 799, תצוגה מוצמדת: ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6080c-real/after_799_pinned.png)

## [SHOTS] log — before (950b62382cd31a8bc6937337eb26fe98d401491e)
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false searchShowPreview=true
nav rail item "חיפוש": items=1 iconButtons=1
search dialog open=true
field text="שבת"
search query="שבת" totalResults=257457 loaded=100
result 1: title="בראשית" reference="בראשית, פרק ב" segment=36
result 2: title="שמות" reference="שמות, פרק טז" segment=454
result 3: title="שמות" reference="שמות, פרק טז" segment=456
before/split/initial window=1280x800 searchResultsLayout=L966.0 T44.0 R1201.0 B796.0 (w235.0) (narrow<800=true) tantivyResults=L966.0 T196.0 R1201.0 B796.0 (w235.0) previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=- resultCards=2 card1=L982.0 T288.0 R1173.0 B593.0 (w191.0) panelOverlapsCard1=false
before/split/initial tabs=1 [Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200)] current=0 currentIs=Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200) textTabs=[] screen=Screen.search focus=Focus
tune 0: window=1280 ratio=0.2000 searchResultsLayout.width=235.00
tune 1: window=1205 ratio=0.2000 searchResultsLayout.width=220.00
before/220/results window=1205x800 searchResultsLayout=L906.0 T44.0 R1126.0 B796.0 (w220.0) (narrow<800=true) tantivyResults=L906.0 T196.0 R1126.0 B796.0 (w220.0) previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=- resultCards=2 card1=L922.0 T288.0 R1098.0 B631.0 (w176.0) panelOverlapsCard1=false
before/220/results tabs=1 [Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200)] current=0 currentIs=Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200) textTabs=[] screen=Screen.search focus=search_tab_content
requested results area width=220 measured=220.00
single click on result 1 (cards rank1=1 title widgets=1)
before/220/after-click window=1205x800 searchResultsLayout=- (narrow<800=false) tantivyResults=- previewPaneInTree=0 previewPaneOpen=- previewTarget=null previewPanel=- resultCards=0 card1=- panelOverlapsCard1=false
before/220/after-click tabs=2 [Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200) | TextBookTab] current=1 currentIs=TextBookTab textTabs=["בראשית"] screen=Screen.reading focus=Focus
before/220 toolbar: no BookPreviewPanel on screen
pre-shot 220 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 220 window=1205x800 view=1205x800 dpr=1.0
before/1280/results window=1280x800 searchResultsLayout=L0.0 T40.0 R1205.0 B800.0 (w1205.0) (narrow<800=false) tantivyResults=L0.0 T96.0 R1205.0 B800.0 (w1205.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=- resultCards=5 card1=L16.0 T188.0 R1177.0 B303.0 (w1161.0) panelOverlapsCard1=false
before/1280/results tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
before/1280/after-click (pinned) window=1280x800 searchResultsLayout=L0.0 T40.0 R1205.0 B800.0 (w1205.0) (narrow<800=false) tantivyResults=L0.0 T96.0 R1205.0 B800.0 (w1205.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R494.0 B790.0 (w482.0) resultCards=4 card1=L520.0 T188.0 R1177.0 B341.0 (w657.0) panelOverlapsCard1=false
before/1280/after-click (pinned) tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
tune799 0: window=1280 searchResultsLayout.width=1205.00
tune799 1: window=874 searchResultsLayout.width=799.00
before/799/pinned window=874x800 searchResultsLayout=L0.0 T40.0 R799.0 B800.0 (w799.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R799.0 B800.0 (w799.0) previewPaneInTree=0 previewPaneOpen=- previewTarget="בראשית" seg=36 previewPanel=- resultCards=5 card1=L16.0 T188.0 R771.0 B341.0 (w755.0) panelOverlapsCard1=false
before/799/pinned tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
before/799 toolbar: no BookPreviewPanel on screen
pressing Escape (paneIsOpen=-)
before/799/after-escape window=874x800 searchResultsLayout=L0.0 T40.0 R799.0 B800.0 (w799.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R799.0 B800.0 (w799.0) previewPaneInTree=0 previewPaneOpen=- previewTarget="בראשית" seg=36 previewPanel=- resultCards=5 card1=L16.0 T188.0 R771.0 B341.0 (w755.0) panelOverlapsCard1=false
before/799/after-escape tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
before/799 escape result: previewClosed=false paneIsOpen=- previewTargetNull=false BookPreviewPanel=0 resultCardsShown=5 searchTabStillCurrent=true
finished
```
watch.log (before):
```
08:41:51 watching /home/user/shots_before
08:43:38 captured 220 wid=8388611 size=1205x800
08:44:01 finished
```

## [SHOTS] log — mid (b5a1839c5ec527b13a445f8bb28ce19f4eb7ebed)
```
phase=mid paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
mid/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false searchShowPreview=true
nav rail item "חיפוש": items=1 iconButtons=1
search dialog open=true
field text="שבת"
search query="שבת" totalResults=257457 loaded=100
result 1: title="בראשית" reference="בראשית, פרק ב" segment=36
result 2: title="שמות" reference="שמות, פרק טז" segment=454
result 3: title="שמות" reference="שמות, פרק טז" segment=456
mid/split/initial window=1280x800 searchResultsLayout=L966.0 T44.0 R1201.0 B796.0 (w235.0) (narrow<800=true) tantivyResults=L966.0 T196.0 R1201.0 B796.0 (w235.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=- resultCards=2 card1=L982.0 T288.0 R1173.0 B593.0 (w191.0) panelOverlapsCard1=false
mid/split/initial tabs=1 [Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200)] current=0 currentIs=Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200) textTabs=[] screen=Screen.search focus=Focus
tune 0: window=1280 ratio=0.2000 searchResultsLayout.width=235.00
tune 1: window=1205 ratio=0.2000 searchResultsLayout.width=220.00
mid/220/results window=1205x800 searchResultsLayout=L906.0 T44.0 R1126.0 B796.0 (w220.0) (narrow<800=true) tantivyResults=L906.0 T196.0 R1126.0 B796.0 (w220.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=- resultCards=2 card1=L922.0 T288.0 R1098.0 B631.0 (w176.0) panelOverlapsCard1=false
mid/220/results tabs=1 [Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200)] current=0 currentIs=Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200) textTabs=[] screen=Screen.search focus=search_tab_content
requested results area width=220 measured=220.00
single click on result 1 (cards rank1=1 title widgets=1)
mid/220/after-click window=1205x800 searchResultsLayout=L906.0 T44.0 R1126.0 B796.0 (w220.0) (narrow<800=true) tantivyResults=L906.0 T196.0 R1126.0 B796.0 (w220.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L916.0 T210.0 R1116.0 B786.0 (w200.0) resultCards=2 card1=L922.0 T288.0 R1098.0 B631.0 (w176.0) panelOverlapsCard1=true
mid/220/after-click tabs=1 [Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200)] current=0 currentIs=Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200) textTabs=[] screen=Screen.search focus=searchResultsArrowNav
mid/220   button "הגדל טקסט" rect=L1080.0 T224.0 R1128.0 B272.0 (w48.0) insidePanel=false hitAtCenter=false
mid/220   button "הקטן טקסט" rect=L1032.0 T224.0 R1080.0 B272.0 (w48.0) insidePanel=true hitAtCenter=true
mid/220   button "פתח בעיון (או לחץ פעמיים על הספר)" rect=L984.0 T224.0 R1032.0 B272.0 (w48.0) insidePanel=true hitAtCenter=true
mid/220   button "סגור תצוגה מקדימה" rect=L936.0 T224.0 R984.0 B272.0 (w48.0) insidePanel=true hitAtCenter=true
mid/220 toolbar: panel=L916.0 T210.0 R1116.0 B786.0 (w200.0) buttons=4 outsidePanel=1 distinctRowTops=[224.0] rows=1
pre-shot 220 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 220 window=1205x800 view=1205x800 dpr=1.0
mid/1280/results window=1280x800 searchResultsLayout=L0.0 T40.0 R1205.0 B800.0 (w1205.0) (narrow<800=false) tantivyResults=L0.0 T96.0 R1205.0 B800.0 (w1205.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=L12.0 T110.0 R494.0 B790.0 (w482.0) resultCards=5 card1=L16.0 T188.0 R1177.0 B303.0 (w1161.0) panelOverlapsCard1=true
mid/1280/results tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
mid/1280/after-click (pinned) window=1280x800 searchResultsLayout=L0.0 T40.0 R1205.0 B800.0 (w1205.0) (narrow<800=false) tantivyResults=L0.0 T96.0 R1205.0 B800.0 (w1205.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R494.0 B790.0 (w482.0) resultCards=4 card1=L520.0 T188.0 R1177.0 B341.0 (w657.0) panelOverlapsCard1=false
mid/1280/after-click (pinned) tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
tune799 0: window=1280 searchResultsLayout.width=1205.00
tune799 1: window=874 searchResultsLayout.width=799.00
mid/799/pinned window=874x800 searchResultsLayout=L0.0 T40.0 R799.0 B800.0 (w799.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R799.0 B800.0 (w799.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R331.6 B790.0 (w319.6) resultCards=4 card1=L357.6 T188.0 R771.0 B379.0 (w413.4) panelOverlapsCard1=false
mid/799/pinned tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
mid/799   button "הגדל טקסט" rect=L176.0 T124.0 R224.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
mid/799   button "הקטן טקסט" rect=L128.0 T124.0 R176.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
mid/799   button "פתח בעיון (או לחץ פעמיים על הספר)" rect=L80.0 T124.0 R128.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
mid/799   button "סגור תצוגה מקדימה" rect=L32.0 T124.0 R80.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
mid/799 toolbar: panel=L12.0 T110.0 R331.6 B790.0 (w319.6) buttons=4 outsidePanel=0 distinctRowTops=[124.0] rows=1
pressing Escape (paneIsOpen=true)
mid/799/after-escape window=874x800 searchResultsLayout=L0.0 T40.0 R799.0 B800.0 (w799.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R799.0 B800.0 (w799.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R331.6 B790.0 (w319.6) resultCards=4 card1=L357.6 T188.0 R771.0 B379.0 (w413.4) panelOverlapsCard1=false
mid/799/after-escape tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
mid/799 escape result: previewClosed=false paneIsOpen=true previewTargetNull=false BookPreviewPanel=1 resultCardsShown=4 searchTabStillCurrent=true
finished
```
watch.log (mid):
```
08:44:01 watching /home/user/shots_mid
08:45:19 captured 220 wid=8388611 size=1205x800
08:45:42 finished
```

## [SHOTS] log — after (8d4ccb0a07032cfd554c473456f3a8aedd8035af)
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false searchShowPreview=true
nav rail item "חיפוש": items=1 iconButtons=1
search dialog open=true
field text="שבת"
search query="שבת" totalResults=257457 loaded=100
result 1: title="בראשית" reference="בראשית, פרק ב" segment=36
result 2: title="שמות" reference="שמות, פרק טז" segment=454
result 3: title="שמות" reference="שמות, פרק טז" segment=456
after/split/initial window=1280x800 searchResultsLayout=L966.0 T44.0 R1201.0 B796.0 (w235.0) (narrow<800=true) tantivyResults=L966.0 T196.0 R1201.0 B796.0 (w235.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=- resultCards=2 card1=L982.0 T288.0 R1173.0 B593.0 (w191.0) panelOverlapsCard1=false
after/split/initial tabs=1 [Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200)] current=0 currentIs=Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200) textTabs=[] screen=Screen.search focus=Focus
tune 0: window=1280 ratio=0.2000 searchResultsLayout.width=235.00
tune 1: window=1205 ratio=0.2000 searchResultsLayout.width=220.00
after/220/results window=1205x800 searchResultsLayout=L906.0 T44.0 R1126.0 B796.0 (w220.0) (narrow<800=true) tantivyResults=L906.0 T196.0 R1126.0 B796.0 (w220.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=- resultCards=2 card1=L922.0 T288.0 R1098.0 B631.0 (w176.0) panelOverlapsCard1=false
after/220/results tabs=1 [Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200)] current=0 currentIs=Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200) textTabs=[] screen=Screen.search focus=search_tab_content
requested results area width=220 measured=220.00
single click on result 1 (cards rank1=1 title widgets=1)
after/220/after-click window=1205x800 searchResultsLayout=L906.0 T44.0 R1126.0 B796.0 (w220.0) (narrow<800=true) tantivyResults=L906.0 T196.0 R1126.0 B796.0 (w220.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L916.0 T210.0 R1116.0 B786.0 (w200.0) resultCards=2 card1=L922.0 T288.0 R1098.0 B631.0 (w176.0) panelOverlapsCard1=true
after/220/after-click tabs=1 [Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200)] current=0 currentIs=Combined(right=SearchingTab "חיפוש: שבת", left=TextBookTab "בראשית", ratio=0.200) textTabs=[] screen=Screen.search focus=searchResultsArrowNav
after/220   button "הגדל טקסט" rect=L1032.0 T224.0 R1080.0 B272.0 (w48.0) insidePanel=true hitAtCenter=true
after/220   button "הקטן טקסט" rect=L984.0 T224.0 R1032.0 B272.0 (w48.0) insidePanel=true hitAtCenter=true
after/220   button "פתח בעיון (או לחץ פעמיים על הספר)" rect=L936.0 T224.0 R984.0 B272.0 (w48.0) insidePanel=true hitAtCenter=true
after/220   button "סגור תצוגה מקדימה" rect=L1032.0 T272.0 R1080.0 B320.0 (w48.0) insidePanel=true hitAtCenter=true
after/220 toolbar: panel=L916.0 T210.0 R1116.0 B786.0 (w200.0) buttons=4 outsidePanel=0 distinctRowTops=[224.0, 272.0] rows=2
pre-shot 220 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 220 window=1205x800 view=1205x800 dpr=1.0
after/1280/results window=1280x800 searchResultsLayout=L0.0 T40.0 R1205.0 B800.0 (w1205.0) (narrow<800=false) tantivyResults=L0.0 T96.0 R1205.0 B800.0 (w1205.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=L12.0 T110.0 R494.0 B790.0 (w482.0) resultCards=5 card1=L16.0 T188.0 R1177.0 B303.0 (w1161.0) panelOverlapsCard1=true
after/1280/results tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
after/1280/after-click (pinned) window=1280x800 searchResultsLayout=L0.0 T40.0 R1205.0 B800.0 (w1205.0) (narrow<800=false) tantivyResults=L0.0 T96.0 R1205.0 B800.0 (w1205.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R494.0 B790.0 (w482.0) resultCards=4 card1=L520.0 T188.0 R1177.0 B341.0 (w657.0) panelOverlapsCard1=false
after/1280/after-click (pinned) tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
tune799 0: window=1280 searchResultsLayout.width=1205.00
tune799 1: window=874 searchResultsLayout.width=799.00
after/799/pinned window=874x800 searchResultsLayout=L0.0 T40.0 R799.0 B800.0 (w799.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R799.0 B800.0 (w799.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R331.6 B790.0 (w319.6) resultCards=4 card1=L357.6 T188.0 R771.0 B379.0 (w413.4) panelOverlapsCard1=false
after/799/pinned tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
after/799   button "הגדל טקסט" rect=L176.0 T124.0 R224.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
after/799   button "הקטן טקסט" rect=L128.0 T124.0 R176.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
after/799   button "פתח בעיון (או לחץ פעמיים על הספר)" rect=L80.0 T124.0 R128.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
after/799   button "סגור תצוגה מקדימה" rect=L32.0 T124.0 R80.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
after/799 toolbar: panel=L12.0 T110.0 R331.6 B790.0 (w319.6) buttons=4 outsidePanel=0 distinctRowTops=[124.0] rows=1
pre-shot 799_pinned navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready 799_pinned window=874x800 view=874x800 dpr=1.0
pressing Escape (paneIsOpen=true)
after/799/after-escape window=874x800 searchResultsLayout=L0.0 T40.0 R799.0 B800.0 (w799.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R799.0 B800.0 (w799.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R331.6 B790.0 (w319.6) resultCards=4 card1=L357.6 T188.0 R771.0 B379.0 (w413.4) panelOverlapsCard1=false
after/799/after-escape tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
after/799 escape result: previewClosed=false paneIsOpen=true previewTargetNull=false BookPreviewPanel=1 resultCardsShown=4 searchTabStillCurrent=true
finished
```
watch.log (after):
```
08:45:42 watching /home/user/shots_after
08:47:00 captured 220 wid=8388611 size=1205x800
08:47:22 captured 799_pinned wid=8388611 size=874x800
08:47:26 finished
```

## [SHOTS] log — 600/Escape run, mid (ONLY600=true, no captures)
```
phase=mid paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
mid/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false searchShowPreview=true
nav rail item "חיפוש": items=1 iconButtons=1
search dialog open=true
field text="שבת"
search query="שבת" totalResults=257457 loaded=100
result 1: title="בראשית" reference="בראשית, פרק ב" segment=36
result 2: title="שמות" reference="שמות, פרק טז" segment=454
result 3: title="שמות" reference="שמות, פרק טז" segment=456
mid/1280/results window=1280x800 searchResultsLayout=L0.0 T40.0 R1205.0 B800.0 (w1205.0) (narrow<800=false) tantivyResults=L0.0 T96.0 R970.0 B800.0 (w970.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=- resultCards=5 card1=L16.0 T188.0 R942.0 B303.0 (w926.0) panelOverlapsCard1=false
mid/1280/results tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
mid/1280/after-click (pinned) window=1280x800 searchResultsLayout=L0.0 T40.0 R1205.0 B800.0 (w1205.0) (narrow<800=false) tantivyResults=L0.0 T96.0 R970.0 B800.0 (w970.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R400.0 B790.0 (w388.0) resultCards=4 card1=L426.0 T188.0 R942.0 B341.0 (w516.0) panelOverlapsCard1=false
mid/1280/after-click (pinned) tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
tune799 0: window=1280 searchResultsLayout.width=1205.00
tune799 1: window=874 searchResultsLayout.width=799.00
mid/799/pinned window=874x800 searchResultsLayout=L0.0 T40.0 R799.0 B800.0 (w799.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R799.0 B800.0 (w799.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R331.6 B790.0 (w319.6) resultCards=4 card1=L357.6 T188.0 R771.0 B379.0 (w413.4) panelOverlapsCard1=false
mid/799/pinned tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
mid/799   button "הגדל טקסט" rect=L176.0 T124.0 R224.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
mid/799   button "הקטן טקסט" rect=L128.0 T124.0 R176.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
mid/799   button "פתח בעיון (או לחץ פעמיים על הספר)" rect=L80.0 T124.0 R128.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
mid/799   button "סגור תצוגה מקדימה" rect=L32.0 T124.0 R80.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
mid/799 toolbar: panel=L12.0 T110.0 R331.6 B790.0 (w319.6) buttons=4 outsidePanel=0 distinctRowTops=[124.0] rows=1
tune600 0: window=874 searchResultsLayout.width=799.00
tune600 1: window=675 searchResultsLayout.width=600.00
mid/600/overlay? window=675x800 searchResultsLayout=L0.0 T40.0 R600.0 B800.0 (w600.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R600.0 B800.0 (w600.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L10.0 T110.0 R290.0 B790.0 (w280.0) resultCards=4 card1=L16.0 T188.0 R572.0 B341.0 (w556.0) panelOverlapsCard1=true
mid/600/overlay? tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
mid/600 pressing Escape (paneIsOpen=true)
mid/600/after-escape window=675x800 searchResultsLayout=L0.0 T40.0 R600.0 B800.0 (w600.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R600.0 B800.0 (w600.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L10.0 T110.0 R290.0 B790.0 (w280.0) resultCards=4 card1=L16.0 T188.0 R572.0 B341.0 (w556.0) panelOverlapsCard1=true
mid/600/after-escape tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
mid/600 escape result: previewTargetNull=false paneIsOpen=true resultCardsShown=4
pressing Escape (paneIsOpen=true)
mid/799/after-escape window=874x800 searchResultsLayout=L0.0 T40.0 R799.0 B800.0 (w799.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R799.0 B800.0 (w799.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R331.6 B790.0 (w319.6) resultCards=4 card1=L357.6 T188.0 R771.0 B379.0 (w413.4) panelOverlapsCard1=false
mid/799/after-escape tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
mid/799 escape result: previewClosed=false paneIsOpen=true previewTargetNull=false BookPreviewPanel=1 resultCardsShown=4 searchTabStillCurrent=true
finished
```

## [SHOTS] log — 600/Escape run, after (ONLY600=true, no captures)
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
tabs closed; open=0 dark=false searchShowPreview=true
nav rail item "חיפוש": items=1 iconButtons=1
search dialog open=true
field text="שבת"
search query="שבת" totalResults=257457 loaded=100
result 1: title="בראשית" reference="בראשית, פרק ב" segment=36
result 2: title="שמות" reference="שמות, פרק טז" segment=454
result 3: title="שמות" reference="שמות, פרק טז" segment=456
after/1280/results window=1280x800 searchResultsLayout=L0.0 T40.0 R1205.0 B800.0 (w1205.0) (narrow<800=false) tantivyResults=L0.0 T96.0 R970.0 B800.0 (w970.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=- resultCards=5 card1=L16.0 T188.0 R942.0 B303.0 (w926.0) panelOverlapsCard1=false
after/1280/results tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=search_tab_content
after/1280/after-click (pinned) window=1280x800 searchResultsLayout=L0.0 T40.0 R1205.0 B800.0 (w1205.0) (narrow<800=false) tantivyResults=L0.0 T96.0 R970.0 B800.0 (w970.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R400.0 B790.0 (w388.0) resultCards=4 card1=L426.0 T188.0 R942.0 B341.0 (w516.0) panelOverlapsCard1=false
after/1280/after-click (pinned) tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
tune799 0: window=1280 searchResultsLayout.width=1205.00
tune799 1: window=874 searchResultsLayout.width=799.00
after/799/pinned window=874x800 searchResultsLayout=L0.0 T40.0 R799.0 B800.0 (w799.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R799.0 B800.0 (w799.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L12.0 T110.0 R331.6 B790.0 (w319.6) resultCards=4 card1=L357.6 T188.0 R771.0 B379.0 (w413.4) panelOverlapsCard1=false
after/799/pinned tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
after/799   button "הגדל טקסט" rect=L176.0 T124.0 R224.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
after/799   button "הקטן טקסט" rect=L128.0 T124.0 R176.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
after/799   button "פתח בעיון (או לחץ פעמיים על הספר)" rect=L80.0 T124.0 R128.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
after/799   button "סגור תצוגה מקדימה" rect=L32.0 T124.0 R80.0 B172.0 (w48.0) insidePanel=true hitAtCenter=true
after/799 toolbar: panel=L12.0 T110.0 R331.6 B790.0 (w319.6) buttons=4 outsidePanel=0 distinctRowTops=[124.0] rows=1
tune600 0: window=874 searchResultsLayout.width=799.00
tune600 1: window=675 searchResultsLayout.width=600.00
after/600/overlay? window=675x800 searchResultsLayout=L0.0 T40.0 R600.0 B800.0 (w600.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R600.0 B800.0 (w600.0) previewPaneInTree=1 previewPaneOpen=true previewTarget="בראשית" seg=36 previewPanel=L10.0 T110.0 R290.0 B790.0 (w280.0) resultCards=4 card1=L16.0 T188.0 R572.0 B341.0 (w556.0) panelOverlapsCard1=true
after/600/overlay? tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
after/600 pressing Escape (paneIsOpen=true)
after/600/after-escape window=675x800 searchResultsLayout=L0.0 T40.0 R600.0 B800.0 (w600.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R600.0 B800.0 (w600.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=L-270.0 T110.0 R10.0 B790.0 (w280.0) resultCards=4 card1=L16.0 T188.0 R572.0 B341.0 (w556.0) panelOverlapsCard1=false
after/600/after-escape tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
after/600 escape result: previewTargetNull=true paneIsOpen=false resultCardsShown=4
pressing Escape (paneIsOpen=false)
after/799/after-escape window=874x800 searchResultsLayout=L0.0 T40.0 R799.0 B800.0 (w799.0) (narrow<800=true) tantivyResults=L0.0 T96.0 R799.0 B800.0 (w799.0) previewPaneInTree=1 previewPaneOpen=false previewTarget=null previewPanel=L12.0 T110.0 R331.6 B790.0 (w319.6) resultCards=5 card1=L16.0 T188.0 R771.0 B341.0 (w755.0) panelOverlapsCard1=true
after/799/after-escape tabs=1 [SearchingTab] current=0 currentIs=SearchingTab textTabs=[] screen=Screen.search focus=searchResultsArrowNav
after/799 escape result: previewClosed=true paneIsOpen=false previewTargetNull=true BookPreviewPanel=1 resultCardsShown=5 searchTabStillCurrent=true
finished
```

## What did not go as planned
1. Fresh machine: everything installed from scratch per SHOTS.md, no new environment problems.
2. The first `flutter build linux --debug` ended with "File modified during build" and produced no bundle; `flutter test -d linux` built fine.
3. upstream/dev + cherry-picks: textually clean, but it does not compile (duplicate didUpdateWidget) → used the branch base and head as task.md says. The dev-based BEFORE/mid runs (same results) are kept only as logs.
4. BEFORE (the base) cannot show a preview in a 220 area, so the "cut toolbar" state was captured on branch commit b5a1839c5 (`before_fix_220.png`); `before_220.png` shows what the base really does (it opens the book). The crop is named toolbar_220_before_fix_vs_after.png instead of toolbar_220_before_after.png so it does not claim that its left half is the base.
5. 220 is exact only at window 1205 (at 1280 the split floor 0.2 gives 235), so the 220 shots are 1205x800; the 799 shot is 874x800.
6. At 799 the preview is pushed, not an overlay, and Escape does not close it in either version. The Escape fix shows at 600 (overlay), checked in a separate log-only run.

## Test file used (local only, integration_test/shots_6080c_test.dart)
```dart
// Local-only helper for the #6080c screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6080c_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|mid|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/library/view/book_preview_panel.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/view/enhanced_search_field.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/search/view/search_results_layout.dart';
import 'package:otzaria/search/view/tantivy_search_results.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/combined_tab.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/layout/adaptive_side_pane.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _query = 'שבת';
const _only600 = bool.fromEnvironment('ONLY600');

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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('narrow search preview toolbar (#6080c) $_phase', timeout: Timeout.none, (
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
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note(
      'tabs closed; open=${tabs.state.tabs.length} dark=${settings.state.isDarkMode} '
      'searchShowPreview=${settings.state.searchShowPreview}',
    );
    if (!settings.state.searchShowPreview) {
      settings.add(const UpdateSearchShowPreview(true));
      await _pumpFor(tester, const Duration(seconds: 1));
      _note('searchShowPreview set -> ${settings.state.searchShowPreview}');
    }

    // ---- full-text search the way a user does: nav rail "חיפוש" → dialog
    final navSearch = find.text('חיפוש');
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
    if (!dialogUp) _abort('search dialog did not open', 6);
    await _pumpFor(tester, const Duration(seconds: 2));
    final field = find.descendant(
      of: find.byType(EnhancedSearchField),
      matching: find.byType(EditableText),
    );
    await tester.tap(field.first);
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await tester.enterText(field.first, _query);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('field text="${(field.evaluate().first.widget as EditableText).controller.text}"');
    await tester.tap(find.byKey(const ValueKey('search-dialog-submit')).first);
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
    _note('search query="${sst.searchQuery}" totalResults=${sst.totalResults} loaded=${sst.results.length}');
    for (var i = 0; i < 3 && i < sst.results.length; i++) {
      final r = sst.results[i];
      _note('result ${i + 1}: title="${r.title}" reference="${r.reference}" segment=${r.segment}');
    }

    // ---- helpers
    void logState(String label) {
      final layout = _firstRect(find.byType(SearchResultsLayout));
      final results = _firstRect(find.byType(TantivySearchResults));
      final panes = find.descendant(
        of: find.byType(TantivySearchResults),
        matching: find.byType(AdaptiveSidePane),
      ).evaluate();
      final panel = _firstRect(find.byType(BookPreviewPanel));
      final cards = find.byType(EngineResultCard).evaluate().toList();
      final card1 = cards.isEmpty ? null : _rectOf(cards.first);
      final size = tester.view.physicalSize / tester.view.devicePixelRatio;
      final st = tabs.state;
      final cur = st.tabs.isEmpty ? null : st.tabs[st.currentTabIndex];
      String paneDesc(Object? t) => t is CombinedTab
          ? 'Combined(right=${t.rightTab.runtimeType} "${t.rightTab.title}", left=${t.leftTab.runtimeType} "${t.leftTab.title}", ratio=${t.splitRatio.toStringAsFixed(3)})'
          : '${t.runtimeType}';
      final overlap = panel != null && card1 != null && panel.overlaps(card1);
      _note(
        '$label window=${size.width.round()}x${size.height.round()} '
        'searchResultsLayout=${_r(layout)} (narrow<800=${layout != null && layout.width < 800}) '
        'tantivyResults=${_r(results)} previewPaneInTree=${panes.length} '
        'previewPaneOpen=${panes.isEmpty ? '-' : (panes.first.widget as AdaptiveSidePane).isOpen} '
        'previewTarget=${stab!.previewTarget.value == null ? 'null' : '"${stab!.previewTarget.value!.title}" seg=${stab!.previewTarget.value!.segment}'} '
        'previewPanel=${_r(panel)} resultCards=${cards.length} card1=${_r(card1)} panelOverlapsCard1=$overlap',
      );
      _note(
        '$label tabs=${st.tabs.length} [${st.tabs.map(paneDesc).join(' | ')}] current=${st.currentTabIndex} '
        'currentIs=${paneDesc(cur)} textTabs=${st.tabs.whereType<TextBookTab>().map((t) => '"${t.book.title}"').toList()} '
        'screen=${ctx.read<NavigationBloc>().state.currentScreen} '
        'focus=${FocusManager.instance.primaryFocus?.debugLabel ?? FocusManager.instance.primaryFocus?.context?.widget.runtimeType}',
      );
    }

    /// Every preview toolbar button: tooltip, rect, inside the panel or not.
    void logToolbar(String label) {
      final panelEl = find.byType(BookPreviewPanel).evaluate().toList();
      if (panelEl.isEmpty) {
        _note('$label toolbar: no BookPreviewPanel on screen');
        return;
      }
      final panel = _rectOf(panelEl.first);
      final buttons = find.descendant(
        of: find.byType(BookPreviewPanel),
        matching: find.byType(SquareIconButton),
      ).evaluate().toList();
      final tops = <String>{};
      var outside = 0;
      for (final b in buttons) {
        final r = _rectOf(b);
        final tip = (b.widget as SquareIconButton).tooltip;
        final inside = panel != null &&
            r != null &&
            panel.left <= r.left + 0.01 &&
            r.right <= panel.right + 0.01 &&
            panel.top <= r.top + 0.01 &&
            r.bottom <= panel.bottom + 0.01;
        if (!inside) outside++;
        if (r != null) tops.add(r.top.toStringAsFixed(1));
        bool? hit;
        if (r != null && r.isFinite) {
          final res = tester.hitTestOnBinding(r.center);
          hit = res.path.any((e) => identical(e.target, b.renderObject));
        }
        _note('$label   button "$tip" rect=${_r(r)} insidePanel=$inside hitAtCenter=$hit');
      }
      _note(
        '$label toolbar: panel=${_r(panel)} buttons=${buttons.length} outsidePanel=$outside '
        'distinctRowTops=${tops.toList()} rows=${tops.length}',
      );
    }

    String paneOpen() {
      final panes = find.descendant(
        of: find.byType(TantivySearchResults),
        matching: find.byType(AdaptiveSidePane),
      ).evaluate();
      return panes.isEmpty ? '-' : '${(panes.first.widget as AdaptiveSidePane).isOpen}';
    }

    // ---- 1. split view: the search tab narrow, a book in the other pane
    double layoutWidth() =>
        _firstRect(find.byType(SearchResultsLayout))?.width ?? -1;
    var winW = 1280.0;
    if (!_only600) {
    final library = await DataRepository.instance.library;
    final texts = library.getAllBooks().whereType<TextBook>().toList();
    final bookList = texts.where((b) => b.title == 'בראשית').toList();
    if (bookList.isEmpty) _abort('book בראשית not found', 4);
    final other = TextBookTab(book: bookList.first, index: 0);
    tabs.add(OpenTabInSidePane(other, fromTab: stab, splitRatio: 0.2));
    await _pumpFor(tester, const Duration(seconds: 6));
    logState('$_phase/split/initial');
    if (tabs.state.tabs.whereType<CombinedTab>().isEmpty) _abort('split view not created', 7);

    const target = 220.0;
    for (var i = 0; i < 8; i++) {
      final w = layoutWidth();
      final combined = tabs.state.tabs.whereType<CombinedTab>().first;
      _note('tune $i: window=${winW.round()} ratio=${combined.splitRatio.toStringAsFixed(4)} searchResultsLayout.width=${w.toStringAsFixed(2)}');
      if ((w - target).abs() < 0.5) break;
      if (w > target) {
        // the pane is at the ratio floor (0.2): shrink the window instead
        if (combined.splitRatio > 0.2001) {
          tabs.add(const UpdateSplitRatio(0.2));
        } else {
          winW = (winW - (w - target) / 0.2).roundToDouble();
          await windowManager.setSize(Size(winW, 800));
        }
      } else {
        // widen the search pane a little
        final avail = winW - 80;
        tabs.add(UpdateSplitRatio(combined.splitRatio + (target - w) / avail));
      }
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    logState('$_phase/220/results');
    _note('requested results area width=220 measured=${layoutWidth().toStringAsFixed(2)}');

    final firstCard = find.byWidgetPredicate((w) => w is EngineResultCard && w.rank == 1);
    final firstTitle = find.descendant(of: firstCard, matching: find.text(sst.results.first.title));
    _note('single click on result 1 (cards rank1=${firstCard.evaluate().length} title widgets=${firstTitle.evaluate().length})');
    await tester.tap(firstTitle.evaluate().isNotEmpty ? firstTitle.first : firstCard.first);
    await _pumpFor(tester, const Duration(seconds: 6));
    logState('$_phase/220/after-click');
    logToolbar('$_phase/220');
    await _shot(tester, '220');

    }

    // ---- 2. results area 799, preview pinned (opened wide first, then narrowed)
    final ci = tabs.state.tabs.indexWhere((t) => t is CombinedTab);
    if (ci >= 0) tabs.add(ExpandCombinedTab(ci));
    await _pumpFor(tester, const Duration(seconds: 2));
    // close any book tab the dev click opened, keep only the search tab
    final keepIdx = tabs.state.tabs.indexWhere((t) => identical(t, stab));
    if (keepIdx < 0) _abort('search tab lost', 8);
    tabs.add(SetCurrentTab(keepIdx));
    await _pumpFor(tester, const Duration(seconds: 1));
    tabs.add(CloseOtherTabs(stab!));
    stab!.previewTarget.value = null;
    winW = 1280;
    await windowManager.setSize(Size(winW, 800));
    await _pumpFor(tester, const Duration(seconds: 4));
    logState('$_phase/1280/results');
    final card2 = find.byWidgetPredicate((w) => w is EngineResultCard && w.rank == 1);
    final title2 = find.descendant(of: card2, matching: find.text(sst.results.first.title));
    await tester.tap(title2.evaluate().isNotEmpty ? title2.first : card2.first);
    await _pumpFor(tester, const Duration(seconds: 6));
    logState('$_phase/1280/after-click (pinned)');
    // narrow the window until the results area is 799
    for (var i = 0; i < 6; i++) {
      final w = layoutWidth();
      _note('tune799 $i: window=${winW.round()} searchResultsLayout.width=${w.toStringAsFixed(2)}');
      if ((w - 799).abs() < 0.5) break;
      winW = (winW - (w - 799)).roundToDouble();
      await windowManager.setSize(Size(winW, 800));
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    logState('$_phase/799/pinned');
    logToolbar('$_phase/799');
    if (_phase == 'after' && !_only600) await _shot(tester, '799_pinned');
    if (_only600) {
      for (var i = 0; i < 6; i++) {
        final w = layoutWidth();
        _note('tune600 $i: window=${winW.round()} searchResultsLayout.width=${w.toStringAsFixed(2)}');
        if ((w - 600).abs() < 0.5) break;
        winW = (winW - (w - 600)).roundToDouble();
        await windowManager.setSize(Size(winW, 800));
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      await _pumpFor(tester, const Duration(seconds: 3));
      logState('$_phase/600/overlay?');
      _note('$_phase/600 pressing Escape (paneIsOpen=${paneOpen()})');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 3));
      logState('$_phase/600/after-escape');
      _note('$_phase/600 escape result: previewTargetNull=${stab!.previewTarget.value == null} paneIsOpen=${paneOpen()} resultCardsShown=${find.byType(EngineResultCard).evaluate().length}');
      await windowManager.setSize(const Size(874, 800));
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    _note('pressing Escape (paneIsOpen=${paneOpen()})');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 3));
    logState('$_phase/799/after-escape');
    _note(
      '$_phase/799 escape result: previewClosed=${stab!.previewTarget.value == null} paneIsOpen=${paneOpen()} '
      'previewTargetNull=${stab!.previewTarget.value == null} BookPreviewPanel=${find.byType(BookPreviewPanel).evaluate().length} '
      'resultCardsShown=${find.byType(EngineResultCard).evaluate().length} searchTabStillCurrent=${identical(tabs.state.tabs[tabs.state.currentTabIndex], stab)}',
    );
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
