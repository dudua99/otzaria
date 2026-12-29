DONE

re7915s real-app shots (#7625). Ubuntu 24.04 native build, x86_64, 4 cpu, 15 GB; Flutter 3.50.1; rustc 1.100.1; WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh, release-URL fallback) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62) in /opt/wpe-sdk/lib; clang-14.
Library v44-20261218123905 seforim.db (joined archive sha256 13ba97ef931718a29a8d16a6f9c5f9cc512df095e574410677c9de7a2b294fc7 = the value verified against the release manifest in prbody/btn-harness-fix) + lexical-v2.db (SeforimMagicIndexer latest).
Search index: built by the app itself (new engine otzaria_search) in the first BEFORE run: IndexingComplete after 1395 s (8372 books), index dir 2.5 GB. Then keyAutoUpdateIndex=false.
Xvfb :99 1920x1080 + openbox, window 1440x900, DPR 1, light theme, LANG=he_IL.UTF-8, Hebrew nav rail, NotoSansHebrew-Regular.

BEFORE = upstream/dev 8a2758fb2 (detached). AFTER = 2f553ff46..6bf260199 (feat/search-nav-jump-7625, 8 commits) cherry-picked cleanly onto 8a2758fb2 -> local 858c395e1 (not pushed).

Runs: BEFORE run 1 built the index; its shots had the indexing toast ('אינדוקס ספרים' + a progress indicator) and were discarded. BEFORE run 2 (used): clean. AFTER run 1: no 1b step (the button is just above the window after the jump); discarded and re-run with a 220 px scroll-up step. AFTER run 2 (used): clean. No FLUTTER ERROR lines.

## [SHOTS] log BEFORE (run 2)
```
phase=before paths lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
index ready: IndexingComplete sawProgress=false after 0s
initial query="אמר" sort=ResultsOrder.generation grouping=ResultGroupingMode.none facets=[/] results=100 total=855564 loading=false earlierButton=[] moreButton=[] cardsBuilt=7 firstCards=[#1 בראשית | בראשית, פרק ג, #2 בראשית | בראשית, פרק ג, #3 בראשית | בראשית, פרק ג, #4 בראשית | בראשית, פרק ג]
tree top-level tiles: [תנ״ך, מדרש, משנה, תלמוד בבלי, תלמוד ירושלמי, תוספתא, הלכה, שו״ת, קבלה, סדר התפילה, מחשבת ישראל, חסידות, ספרי מוסר, לימוד יומי, ספרות עזר]
top-level facet counts: {/בית שני: 160, /קבלה: 39678, /תנ״ך: 103779, /משנה: 15491, /תלמוד בבלי: 308740, /תלמוד ירושלמי: 30087, /מדרש: 36392, /: 855564, /הלכה: 120057, /חסידות: 31206, /סדר התפילה: 2132, /מחשבת ישראל: 15491, /ספרי מוסר: 10466, /שו״ת: 82027, /ספרות עזר: 56829, /לימוד יומי: 2166, /תוספתא: 863}
pre-shot before_0_initial navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0 dialogs=0
ready before_0_initial window=1440x900
click "הלכה" (count=120057)
after click query="אמר" sort=ResultsOrder.generation grouping=ResultGroupingMode.none facets=[/הלכה] results=100 total=120057 loading=false earlierButton=[] moreButton=[] cardsBuilt=4 firstCards=[#1 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ב, #2 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ז, #3 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ח, #4 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק י]
tree top-level tiles after click (*=selected): [תנ״ך, מדרש, משנה, תלמוד בבלי, תלמוד ירושלמי, תוספתא, הלכה*, שו״ת, קבלה, סדר התפילה, מחשבת ישראל, חסידות, ספרי מוסר, לימוד יומי]
pre-shot before_1_click_category navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0 dialogs=0
ready before_1_click_category window=1440x900
no "טען תוצאות קודמות" button in this phase
finished
```
## [SHOTS] log AFTER (run 2)
```
phase=after paths lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
index ready: IndexingComplete sawProgress=false after 0s
initial query="אמר" sort=ResultsOrder.generation grouping=ResultGroupingMode.none facets=[/] results=100 total=855564 loading=false earlierButton=[] moreButton=[] cardsBuilt=7 firstCards=[#1 בראשית | בראשית, פרק ג, #2 בראשית | בראשית, פרק ג, #3 בראשית | בראשית, פרק ג, #4 בראשית | בראשית, פרק ג]
tree top-level tiles: [תנ״ך, מדרש, משנה, תלמוד בבלי, תלמוד ירושלמי, תוספתא, הלכה, שו״ת, קבלה, סדר התפילה, מחשבת ישראל, חסידות, ספרי מוסר, לימוד יומי, ספרות עזר]
top-level facet counts: {/בית שני: 160, /קבלה: 39678, /תנ״ך: 103779, /משנה: 15491, /תלמוד בבלי: 308740, /תלמוד ירושלמי: 30087, /מדרש: 36392, /: 855564, /הלכה: 120057, /חסידות: 31206, /סדר התפילה: 2132, /מחשבת ישראל: 15491, /ספרי מוסר: 10466, /שו״ת: 82027, /ספרות עזר: 56829, /לימוד יומי: 2166, /תוספתא: 863}
pre-shot after_0_initial navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0 dialogs=0
ready after_0_initial window=1440x900
click "הלכה" (count=120057)
after click query="אמר" sort=ResultsOrder.generation grouping=ResultGroupingMode.none facets=[/] results=100 total=855564 loading=false earlierButton=[] moreButton=[] cardsBuilt=4 firstCards=[#56452 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ב, #56453 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ז, #56454 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ח, #56455 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק י]
tree top-level tiles after click (*=selected): [תנ״ך, מדרש, משנה, תלמוד בבלי, תלמוד ירושלמי, תוספתא, הלכה]
pre-shot after_1_click_category navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0 dialogs=0
ready after_1_click_category window=1440x900
card tops after click (y): [96, 333, 570, 807]
after scrolling up 220px query="אמר" sort=ResultsOrder.generation grouping=ResultGroupingMode.none facets=[/] results=100 total=855564 loading=false earlierButton=[טען תוצאות קודמות (56451)] moreButton=[] cardsBuilt=4 firstCards=[#56452 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ב, #56453 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ז, #56454 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ח, #56455 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק י]
earlier button top y=118
pre-shot after_1b_scrolled_up navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0 dialogs=0
ready after_1b_scrolled_up window=1440x900
results scroll offset=0.0
after load earlier query="אמר" sort=ResultsOrder.generation grouping=ResultGroupingMode.none facets=[/] results=200 total=855564 loading=false earlierButton=[] moreButton=[] cardsBuilt=4 firstCards=[#56452 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ב, #56453 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ז, #56454 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ח, #56455 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק י]
pre-shot after_2_load_earlier navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0 dialogs=0
ready after_2_load_earlier window=1440x900
finished
```
## BEFORE run 1 (index build)
```
phase=before paths lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 1
indexing IndexingInProgress 492/8372 finalizing=false t=60s
indexing IndexingInProgress 1026/8372 finalizing=false t=120s
indexing IndexingInProgress 2069/8372 finalizing=false t=180s
indexing IndexingInProgress 2506/8372 finalizing=false t=241s
indexing IndexingInProgress 2776/8372 finalizing=false t=301s
indexing IndexingInProgress 3529/8372 finalizing=false t=361s
indexing IndexingInProgress 3768/8372 finalizing=false t=422s
indexing IndexingInProgress 3924/8372 finalizing=false t=482s
indexing IndexingInProgress 4355/8372 finalizing=false t=542s
indexing IndexingInProgress 4837/8372 finalizing=false t=603s
indexing IndexingInProgress 6543/8372 finalizing=false t=663s
indexing IndexingInProgress 6543/8372 finalizing=false t=724s
indexing IndexingInProgress 6749/8372 finalizing=false t=784s
indexing IndexingInProgress 6873/8372 finalizing=false t=844s
indexing IndexingInProgress 7049/8372 finalizing=false t=904s
indexing IndexingInProgress 7146/8372 finalizing=false t=964s
indexing IndexingInProgress 7345/8372 finalizing=false t=1025s
indexing IndexingInProgress 7497/8372 finalizing=false t=1085s
indexing IndexingInProgress 7642/8372 finalizing=false t=1145s
indexing IndexingInProgress 7795/8372 finalizing=false t=1206s
indexing IndexingInProgress 8091/8372 finalizing=false t=1266s
indexing IndexingInProgress 8224/8372 finalizing=false t=1326s
indexing IndexingInProgress 8325/8372 finalizing=false t=1387s
index ready: IndexingComplete sawProgress=true after 1395s
initial query="אמר" sort=ResultsOrder.generation grouping=ResultGroupingMode.none facets=[/] results=100 total=855564 loading=false earlierButton=[] moreButton=[] cardsBuilt=7 firstCards=[#1 בראשית | בראשית, פרק ג, #2 בראשית | בראשית, פרק ג, #3 בראשית | בראשית, פרק ג, #4 בראשית | בראשית, פרק ג]
tree top-level tiles: [תנ״ך, מדרש, משנה, תלמוד בבלי, תלמוד ירושלמי, תוספתא, הלכה, שו״ת, קבלה, סדר התפילה, מחשבת ישראל, חסידות, ספרי מוסר, לימוד יומי, ספרות עזר]
top-level facet counts: {/בית שני: 160, /קבלה: 39678, /תנ״ך: 103779, /משנה: 15491, /תלמוד בבלי: 308740, /תלמוד ירושלמי: 30087, /מדרש: 36392, /: 855564, /הלכה: 120057, /חסידות: 31206, /סדר התפילה: 2132, /מחשבת ישראל: 15491, /ספרי מוסר: 10466, /שו״ת: 82027, /ספרות עזר: 56829, /לימוד יומי: 2166, /תוספתא: 863}
pre-shot before_0_initial navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[אינדוקס ספרים] progress=1 snackbars=0 dialogs=0
ready before_0_initial window=1440x900
click "הלכה" (count=120057)
after click query="אמר" sort=ResultsOrder.generation grouping=ResultGroupingMode.none facets=[/הלכה] results=100 total=120057 loading=false earlierButton=[] moreButton=[] cardsBuilt=4 firstCards=[#1 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ב, #2 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ז, #3 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק ח, #4 משנה תורה, הלכות יסודי התורה | משנה תורה, הלכות יסודי התורה, פרק י]
tree top-level tiles after click (*=selected): [תנ״ך, מדרש, משנה, תלמוד בבלי, תלמוד ירושלמי, תוספתא, הלכה*, שו״ת, קבלה, סדר התפילה, מחשבת ישראל, חסידות, ספרי מוסר, לימוד יומי]
pre-shot before_1_click_category navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} indexingTexts=[אינדוקס ספרים] progress=1 snackbars=0 dialogs=0
ready before_1_click_category window=1440x900
no "טען תוצאות קודמות" button in this phase
finished
```
## watch.log
```
11:31:23 watching /tmp/w/shots_before
11:32:09 captured 0_initial wid=8388611 size=1440x900
11:32:18 captured 1_click_category wid=8388611 size=1440x900
11:32:19 finished
11:35:15 watching /tmp/w/shots_after
11:36:06 captured 0_initial wid=8388611 size=1440x900
11:36:14 captured 1_click_category wid=8388611 size=1440x900
11:36:20 captured 1b_scrolled_up wid=8388611 size=1440x900
11:36:31 captured 2_load_earlier wid=8388611 size=1440x900
11:36:31 finished
```
## PNGs (qa-shots/re7915s-real @ 5d2d81667)
```
after_0_initial.png 1440x900 186149
after_1_click_category.png 1440x900 274911
after_1b_scrolled_up.png 1440x900 262267
after_2_load_earlier.png 1440x900 275275
before_0_initial.png 1440x900 186149
before_1_click_category.png 1440x900 257873
sbs_1_click_category.png 2880x900 532245
sbs_1_click_category.png = before_1 | after_1 (+append, dev left)
```
