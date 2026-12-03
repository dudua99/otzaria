DONE

# Real-app shots for PR #5672 v2 (issue #3797): hover X at the tab end (Linux)

Captured from the real Otzaria Linux desktop binary (flutter test integration_test/shots_5672_test.dart -d linux) on Xvfb :99 + openbox, window captured by shot_watch.sh (ImageMagick import). No widget-test rendering.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch x86_64 nproc 4 uid 0
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
Tools • Dart 3.14.0 • DevTools 2.61.0
rustc 1.99.0 (b940084d7 2026-09-28)
Ubuntu clang version 14.0.6
WPE runtime SDK 2.48.7 (sha verified, release-URL fallback); extra libs: lunar libicu72/libavif15/libdav1d6, libjpeg.so.62 from libjpeg-turbo 2.1.5 -DWITH_SIMD=OFF; CMAKE_INSTALL_PREFIX appended to the prepared CMakeCache
Native Ubuntu 24.04 build; LANG/LC_ALL=he_IL.UTF-8 LANGUAGE=he; RUST_BACKTRACE unset; font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
```

## Code
- BEFORE = upstream/dev a61eb1476a (Merge #6668)
- AFTER = feat/dense-tabs-close-active-only-3797-v2 99be3c5d70e1ccf7563b41fc196a30c489c62116 (dev + 4 commits; pushed)
- Library SeforimLibrary v41-20261126162443 DB only (parts + whole sha256 verified). Window 900x700 at 0,0, DPR 1.0, 20 text-book tabs, last selected, real mouse hover on tab[5].

## PNGs (qa-shots/5672-real2)
```
after_hover_dark.png 900x700 136286B
after_hover_light.png 900x700 141308B
before_hover_light.png 900x700 149308B
strip_before_after.png 900x86 14559B
zoom_tab_before_after.png 972x240 3530B
```
strip_before_after: crop 900x40+0+0, BEFORE top / 6px grey / AFTER bottom. zoom_tab_before_after: crop 80x40+585+0 x6 (point filter), BEFORE left | AFTER right.

## Not as planned
- BEFORE (first app start) showed the indexing indicator (no index installed; DB only); the test waited 2 min then shot (NOTE in log). Not in the tab strip. AFTER: none.

## [SHOTS] log BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 1
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
window size=900x700 pos=0,0 dark=false followSystem=false
text books 8270
title "בראשית" -> "בראשית"
title "שמות" -> "שמות"
title "ויקרא" -> "ויקרא"
title "במדבר" -> "במדבר"
title "דברים" -> "דברים"
title "משנה ברכות" -> "משנה ברכות"
title "משנה פאה" -> "משנה פאה"
title "משנה דמאי" -> "משנה דמאי"
title "משנה כלאים" -> "משנה כלאים"
title "משנה שביעית" -> "משנה שביעית"
title "ברכות" -> "ברכות"
title "שבת" -> "שבת"
title "עירובין" -> "עירובין"
title "פסחים" -> "פסחים"
title "יומא" -> "יומא"
title "סוכה" -> "סוכה"
title "ביצה" -> "ביצה"
title "ראש השנה" -> "ראש השנה"
title "תענית" -> "תענית"
title "מגילה" -> "מגילה"
opened 20 tabs: [בראשית, שמות, ויקרא, במדבר, דברים, משנה ברכות, משנה פאה, משנה דמאי, משנה כלאים, משנה שביעית, ברכות, שבת, עירובין, פסחים, יומא, סוכה, ביצה, ראש השנה, תענית, מגילה]
selected index=19 title="מגילה" count=20
before/rest titleBar rect=L0 T0 R900 B40 tabsInBar=20 blocTabs=20 current=19
before/rest tab[0] width=20.8 rect=L741 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
before/rest tab[1] width=17.8 rect=L716 T4 R734 B36 selected=false hovered=false title=[שמות] closeX=none
before/rest tab[2] width=17.8 rect=L692 T4 R709 B36 selected=false hovered=false title=[ויקרא] closeX=none
before/rest tab[3] width=17.8 rect=L667 T4 R685 B36 selected=false hovered=false title=[במדבר] closeX=none
before/rest tab[4] width=17.8 rect=L642 T4 R660 B36 selected=false hovered=false title=[דברים] closeX=none
before/rest tab[5] width=17.8 rect=L617 T4 R635 B36 selected=false hovered=false title=[משנה ברכות] closeX=none
before/rest tab[6] width=17.8 rect=L592 T4 R610 B36 selected=false hovered=false title=[משנה פאה] closeX=none
before/rest tab[7] width=17.8 rect=L568 T4 R585 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
before/rest tab[8] width=17.8 rect=L543 T4 R561 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
before/rest tab[9] width=17.8 rect=L518 T4 R536 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
before/rest tab[10] width=17.8 rect=L493 T4 R511 B36 selected=false hovered=false title=[ברכות] closeX=none
before/rest tab[11] width=17.8 rect=L469 T4 R486 B36 selected=false hovered=false title=[שבת] closeX=none
before/rest tab[12] width=17.8 rect=L444 T4 R462 B36 selected=false hovered=false title=[עירובין] closeX=none
before/rest tab[13] width=17.8 rect=L419 T4 R437 B36 selected=false hovered=false title=[פסחים] closeX=none
before/rest tab[14] width=17.8 rect=L394 T4 R412 B36 selected=false hovered=false title=[יומא] closeX=none
before/rest tab[15] width=17.8 rect=L369 T4 R387 B36 selected=false hovered=false title=[סוכה] closeX=none
before/rest tab[16] width=17.8 rect=L345 T4 R362 B36 selected=false hovered=false title=[ביצה] closeX=none
before/rest tab[17] width=17.8 rect=L320 T4 R338 B36 selected=false hovered=false title=[ראש השנה] closeX=none
before/rest tab[18] width=17.8 rect=L295 T4 R313 B36 selected=false hovered=false title=[תענית] closeX=none
before/rest tab[19] width=50.0 rect=L237 T4 R287 B36 selected=true hovered=false title=[מגילה] closeX=TabCloseButton rect=L242 T8 R254 B33 insideTabBody=true coversTabCentre=false gapToCentre=7.8
before/rest all tab widths < 80: true max=50.0 tabsStrip=L237 T4 R762 B36 tabsWithX=[19]
before hover at 626,20 on tab[5] "משנה ברכות"
before/hover_light titleBar rect=L0 T0 R900 B40 tabsInBar=20 blocTabs=20 current=19
before/hover_light tab[0] width=20.8 rect=L741 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
before/hover_light tab[1] width=17.8 rect=L716 T4 R734 B36 selected=false hovered=false title=[שמות] closeX=none
before/hover_light tab[2] width=17.8 rect=L692 T4 R709 B36 selected=false hovered=false title=[ויקרא] closeX=none
before/hover_light tab[3] width=17.8 rect=L667 T4 R685 B36 selected=false hovered=false title=[במדבר] closeX=none
before/hover_light tab[4] width=17.8 rect=L642 T4 R660 B36 selected=false hovered=false title=[דברים] closeX=none
before/hover_light tab[5] width=17.8 rect=L617 T4 R635 B36 selected=false hovered=true title=[משנה ברכות] closeX=TabCloseButton rect=L620 T8 R630 B33 insideTabBody=true coversTabCentre=true gapToCentre=-5.9
before/hover_light tab[6] width=17.8 rect=L592 T4 R610 B36 selected=false hovered=false title=[משנה פאה] closeX=none
before/hover_light tab[7] width=17.8 rect=L568 T4 R585 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
before/hover_light tab[8] width=17.8 rect=L543 T4 R561 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
before/hover_light tab[9] width=17.8 rect=L518 T4 R536 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
before/hover_light tab[10] width=17.8 rect=L493 T4 R511 B36 selected=false hovered=false title=[ברכות] closeX=none
before/hover_light tab[11] width=17.8 rect=L469 T4 R486 B36 selected=false hovered=false title=[שבת] closeX=none
before/hover_light tab[12] width=17.8 rect=L444 T4 R462 B36 selected=false hovered=false title=[עירובין] closeX=none
before/hover_light tab[13] width=17.8 rect=L419 T4 R437 B36 selected=false hovered=false title=[פסחים] closeX=none
before/hover_light tab[14] width=17.8 rect=L394 T4 R412 B36 selected=false hovered=false title=[יומא] closeX=none
before/hover_light tab[15] width=17.8 rect=L369 T4 R387 B36 selected=false hovered=false title=[סוכה] closeX=none
before/hover_light tab[16] width=17.8 rect=L345 T4 R362 B36 selected=false hovered=false title=[ביצה] closeX=none
before/hover_light tab[17] width=17.8 rect=L320 T4 R338 B36 selected=false hovered=false title=[ראש השנה] closeX=none
before/hover_light tab[18] width=17.8 rect=L295 T4 R313 B36 selected=false hovered=false title=[תענית] closeX=none
before/hover_light tab[19] width=50.0 rect=L237 T4 R287 B36 selected=true hovered=false title=[מגילה] closeX=TabCloseButton rect=L242 T8 R254 B33 insideTabBody=true coversTabCentre=false gapToCentre=7.8
before/hover_light all tab widths < 80: true max=50.0 tabsStrip=L237 T4 R762 B36 tabsWithX=[5, 19]
before/hover_light hovered tab body=L617 T4 R635 B36 centre=626.2 X=L620 T8 R630 B33 width=10.0
pre-shot hover_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
NOTE: busy indicator still on screen at shot hover_light (see above)
ready hover_light window=900x700 view=900x700 dpr=1.0
before: centre click at 626.2,20.0 on "משנה ברכות"; X under pointer: true
before after centre click: current 19 -> 18 (title "מגילה") hoveredTabStillOpen=false tabs 20 -> 19 countUnchanged=false
before/click titleBar rect=L0 T0 R900 B40 tabsInBar=19 blocTabs=19 current=18
before/click tab[0] width=20.8 rect=L741 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
before/click tab[1] width=17.8 rect=L716 T4 R734 B36 selected=false hovered=false title=[שמות] closeX=none
before/click tab[2] width=17.8 rect=L692 T4 R709 B36 selected=false hovered=false title=[ויקרא] closeX=none
before/click tab[3] width=17.8 rect=L667 T4 R685 B36 selected=false hovered=false title=[במדבר] closeX=none
before/click tab[4] width=17.8 rect=L642 T4 R660 B36 selected=false hovered=false title=[דברים] closeX=none
before/click tab[5] width=17.8 rect=L617 T4 R635 B36 selected=false hovered=true title=[משנה פאה] closeX=TabCloseButton rect=L620 T8 R630 B33 insideTabBody=true coversTabCentre=true gapToCentre=-5.9
before/click tab[6] width=17.8 rect=L592 T4 R610 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
before/click tab[7] width=17.8 rect=L568 T4 R585 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
before/click tab[8] width=17.8 rect=L543 T4 R561 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
before/click tab[9] width=17.8 rect=L518 T4 R536 B36 selected=false hovered=false title=[ברכות] closeX=none
before/click tab[10] width=17.8 rect=L493 T4 R511 B36 selected=false hovered=false title=[שבת] closeX=none
before/click tab[11] width=17.8 rect=L469 T4 R486 B36 selected=false hovered=false title=[עירובין] closeX=none
before/click tab[12] width=17.8 rect=L444 T4 R462 B36 selected=false hovered=false title=[פסחים] closeX=none
before/click tab[13] width=17.8 rect=L419 T4 R437 B36 selected=false hovered=false title=[יומא] closeX=none
before/click tab[14] width=17.8 rect=L394 T4 R412 B36 selected=false hovered=false title=[סוכה] closeX=none
before/click tab[15] width=17.8 rect=L369 T4 R387 B36 selected=false hovered=false title=[ביצה] closeX=none
before/click tab[16] width=17.8 rect=L345 T4 R362 B36 selected=false hovered=false title=[ראש השנה] closeX=none
before/click tab[17] width=17.8 rect=L320 T4 R338 B36 selected=false hovered=false title=[תענית] closeX=none
before/click tab[18] width=50.0 rect=L261 T4 R311 B36 selected=true hovered=false title=[מגילה] closeX=TabCloseButton rect=L267 T8 R278 B33 insideTabBody=true coversTabCentre=false gapToCentre=7.8
before/click all tab widths < 80: true max=50.0 tabsStrip=L261 T4 R762 B36 tabsWithX=[5, 18]
finished
```
## watch.log BEFORE
```
18:33:14 watching /tmp/shots_before
18:38:48 captured hover_light wid=8388611 size=900x700
18:38:52 finished
```
## [SHOTS] log AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
window size=900x700 pos=0,0 dark=false followSystem=false
text books 8270
title "בראשית" -> "בראשית"
title "שמות" -> "שמות"
title "ויקרא" -> "ויקרא"
title "במדבר" -> "במדבר"
title "דברים" -> "דברים"
title "משנה ברכות" -> "משנה ברכות"
title "משנה פאה" -> "משנה פאה"
title "משנה דמאי" -> "משנה דמאי"
title "משנה כלאים" -> "משנה כלאים"
title "משנה שביעית" -> "משנה שביעית"
title "ברכות" -> "ברכות"
title "שבת" -> "שבת"
title "עירובין" -> "עירובין"
title "פסחים" -> "פסחים"
title "יומא" -> "יומא"
title "סוכה" -> "סוכה"
title "ביצה" -> "ביצה"
title "ראש השנה" -> "ראש השנה"
title "תענית" -> "תענית"
title "מגילה" -> "מגילה"
opened 20 tabs: [בראשית, שמות, ויקרא, במדבר, דברים, משנה ברכות, משנה פאה, משנה דמאי, משנה כלאים, משנה שביעית, ברכות, שבת, עירובין, פסחים, יומא, סוכה, ביצה, ראש השנה, תענית, מגילה]
selected index=19 title="מגילה" count=20
after/rest titleBar rect=L0 T0 R900 B40 tabsInBar=20 blocTabs=20 current=19
after/rest tab[0] width=20.8 rect=L741 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
after/rest tab[1] width=17.8 rect=L716 T4 R734 B36 selected=false hovered=false title=[שמות] closeX=none
after/rest tab[2] width=17.8 rect=L692 T4 R709 B36 selected=false hovered=false title=[ויקרא] closeX=none
after/rest tab[3] width=17.8 rect=L667 T4 R685 B36 selected=false hovered=false title=[במדבר] closeX=none
after/rest tab[4] width=17.8 rect=L642 T4 R660 B36 selected=false hovered=false title=[דברים] closeX=none
after/rest tab[5] width=17.8 rect=L617 T4 R635 B36 selected=false hovered=false title=[משנה ברכות] closeX=none
after/rest tab[6] width=17.8 rect=L592 T4 R610 B36 selected=false hovered=false title=[משנה פאה] closeX=none
after/rest tab[7] width=17.8 rect=L568 T4 R585 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
after/rest tab[8] width=17.8 rect=L543 T4 R561 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
after/rest tab[9] width=17.8 rect=L518 T4 R536 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
after/rest tab[10] width=17.8 rect=L493 T4 R511 B36 selected=false hovered=false title=[ברכות] closeX=none
after/rest tab[11] width=17.8 rect=L469 T4 R486 B36 selected=false hovered=false title=[שבת] closeX=none
after/rest tab[12] width=17.8 rect=L444 T4 R462 B36 selected=false hovered=false title=[עירובין] closeX=none
after/rest tab[13] width=17.8 rect=L419 T4 R437 B36 selected=false hovered=false title=[פסחים] closeX=none
after/rest tab[14] width=17.8 rect=L394 T4 R412 B36 selected=false hovered=false title=[יומא] closeX=none
after/rest tab[15] width=17.8 rect=L369 T4 R387 B36 selected=false hovered=false title=[סוכה] closeX=none
after/rest tab[16] width=17.8 rect=L345 T4 R362 B36 selected=false hovered=false title=[ביצה] closeX=none
after/rest tab[17] width=17.8 rect=L320 T4 R338 B36 selected=false hovered=false title=[ראש השנה] closeX=none
after/rest tab[18] width=17.8 rect=L295 T4 R313 B36 selected=false hovered=false title=[תענית] closeX=none
after/rest tab[19] width=50.0 rect=L237 T4 R287 B36 selected=true hovered=false title=[מגילה] closeX=TabCloseButton rect=L242 T8 R254 B33 insideTabBody=true coversTabCentre=false gapToCentre=7.8
after/rest all tab widths < 80: true max=50.0 tabsStrip=L237 T4 R762 B36 tabsWithX=[19]
after hover at 626,20 on tab[5] "משנה ברכות"
after/hover_light titleBar rect=L0 T0 R900 B40 tabsInBar=20 blocTabs=20 current=19
after/hover_light tab[0] width=20.8 rect=L741 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
after/hover_light tab[1] width=17.8 rect=L716 T4 R734 B36 selected=false hovered=false title=[שמות] closeX=none
after/hover_light tab[2] width=17.8 rect=L692 T4 R709 B36 selected=false hovered=false title=[ויקרא] closeX=none
after/hover_light tab[3] width=17.8 rect=L667 T4 R685 B36 selected=false hovered=false title=[במדבר] closeX=none
after/hover_light tab[4] width=17.8 rect=L642 T4 R660 B36 selected=false hovered=false title=[דברים] closeX=none
after/hover_light tab[5] width=17.8 rect=L617 T4 R635 B36 selected=false hovered=true title=[משנה ברכות] closeX=TabCloseButton rect=L614 T8 R624 B33 insideTabBody=false coversTabCentre=false gapToCentre=1.9
after/hover_light tab[6] width=17.8 rect=L592 T4 R610 B36 selected=false hovered=false title=[משנה פאה] closeX=none
after/hover_light tab[7] width=17.8 rect=L568 T4 R585 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
after/hover_light tab[8] width=17.8 rect=L543 T4 R561 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
after/hover_light tab[9] width=17.8 rect=L518 T4 R536 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
after/hover_light tab[10] width=17.8 rect=L493 T4 R511 B36 selected=false hovered=false title=[ברכות] closeX=none
after/hover_light tab[11] width=17.8 rect=L469 T4 R486 B36 selected=false hovered=false title=[שבת] closeX=none
after/hover_light tab[12] width=17.8 rect=L444 T4 R462 B36 selected=false hovered=false title=[עירובין] closeX=none
after/hover_light tab[13] width=17.8 rect=L419 T4 R437 B36 selected=false hovered=false title=[פסחים] closeX=none
after/hover_light tab[14] width=17.8 rect=L394 T4 R412 B36 selected=false hovered=false title=[יומא] closeX=none
after/hover_light tab[15] width=17.8 rect=L369 T4 R387 B36 selected=false hovered=false title=[סוכה] closeX=none
after/hover_light tab[16] width=17.8 rect=L345 T4 R362 B36 selected=false hovered=false title=[ביצה] closeX=none
after/hover_light tab[17] width=17.8 rect=L320 T4 R338 B36 selected=false hovered=false title=[ראש השנה] closeX=none
after/hover_light tab[18] width=17.8 rect=L295 T4 R313 B36 selected=false hovered=false title=[תענית] closeX=none
after/hover_light tab[19] width=50.0 rect=L237 T4 R287 B36 selected=true hovered=false title=[מגילה] closeX=TabCloseButton rect=L242 T8 R254 B33 insideTabBody=true coversTabCentre=false gapToCentre=7.8
after/hover_light all tab widths < 80: true max=50.0 tabsStrip=L237 T4 R762 B36 tabsWithX=[5, 19]
after/hover_light hovered tab body=L617 T4 R635 B36 centre=626.2 X=L614 T8 R624 B33 width=10.0
pre-shot hover_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_light window=900x700 view=900x700 dpr=1.0
dark=true
after/hover_dark titleBar rect=L0 T0 R900 B40 tabsInBar=20 blocTabs=20 current=19
after/hover_dark tab[0] width=20.8 rect=L741 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
after/hover_dark tab[1] width=17.8 rect=L716 T4 R734 B36 selected=false hovered=false title=[שמות] closeX=none
after/hover_dark tab[2] width=17.8 rect=L692 T4 R709 B36 selected=false hovered=false title=[ויקרא] closeX=none
after/hover_dark tab[3] width=17.8 rect=L667 T4 R685 B36 selected=false hovered=false title=[במדבר] closeX=none
after/hover_dark tab[4] width=17.8 rect=L642 T4 R660 B36 selected=false hovered=false title=[דברים] closeX=none
after/hover_dark tab[5] width=17.8 rect=L617 T4 R635 B36 selected=false hovered=true title=[משנה ברכות] closeX=TabCloseButton rect=L614 T8 R624 B33 insideTabBody=false coversTabCentre=false gapToCentre=1.9
after/hover_dark tab[6] width=17.8 rect=L592 T4 R610 B36 selected=false hovered=false title=[משנה פאה] closeX=none
after/hover_dark tab[7] width=17.8 rect=L568 T4 R585 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
after/hover_dark tab[8] width=17.8 rect=L543 T4 R561 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
after/hover_dark tab[9] width=17.8 rect=L518 T4 R536 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
after/hover_dark tab[10] width=17.8 rect=L493 T4 R511 B36 selected=false hovered=false title=[ברכות] closeX=none
after/hover_dark tab[11] width=17.8 rect=L469 T4 R486 B36 selected=false hovered=false title=[שבת] closeX=none
after/hover_dark tab[12] width=17.8 rect=L444 T4 R462 B36 selected=false hovered=false title=[עירובין] closeX=none
after/hover_dark tab[13] width=17.8 rect=L419 T4 R437 B36 selected=false hovered=false title=[פסחים] closeX=none
after/hover_dark tab[14] width=17.8 rect=L394 T4 R412 B36 selected=false hovered=false title=[יומא] closeX=none
after/hover_dark tab[15] width=17.8 rect=L369 T4 R387 B36 selected=false hovered=false title=[סוכה] closeX=none
after/hover_dark tab[16] width=17.8 rect=L345 T4 R362 B36 selected=false hovered=false title=[ביצה] closeX=none
after/hover_dark tab[17] width=17.8 rect=L320 T4 R338 B36 selected=false hovered=false title=[ראש השנה] closeX=none
after/hover_dark tab[18] width=17.8 rect=L295 T4 R313 B36 selected=false hovered=false title=[תענית] closeX=none
after/hover_dark tab[19] width=50.0 rect=L237 T4 R287 B36 selected=true hovered=false title=[מגילה] closeX=TabCloseButton rect=L242 T8 R254 B33 insideTabBody=true coversTabCentre=false gapToCentre=7.8
after/hover_dark all tab widths < 80: true max=50.0 tabsStrip=L237 T4 R762 B36 tabsWithX=[5, 19]
after/hover_dark hovered tab body=L617 T4 R635 B36 centre=626.2 X=L614 T8 R624 B33 width=10.0
pre-shot hover_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_dark window=900x700 view=900x700 dpr=1.0
after: centre click at 626.2,20.0 on "משנה ברכות"; X under pointer: false
after after centre click: current 19 -> 5 (title "משנה ברכות") hoveredTabStillOpen=true tabs 20 -> 20 countUnchanged=true
after/click titleBar rect=L0 T0 R900 B40 tabsInBar=20 blocTabs=20 current=5
after/click tab[0] width=20.8 rect=L741 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
after/click tab[1] width=17.8 rect=L716 T4 R734 B36 selected=false hovered=false title=[שמות] closeX=none
after/click tab[2] width=17.8 rect=L692 T4 R709 B36 selected=false hovered=false title=[ויקרא] closeX=none
after/click tab[3] width=17.8 rect=L667 T4 R685 B36 selected=false hovered=false title=[במדבר] closeX=none
after/click tab[4] width=17.8 rect=L642 T4 R660 B36 selected=false hovered=false title=[דברים] closeX=none
after/click tab[5] width=50.0 rect=L584 T4 R634 B36 selected=true hovered=true title=[משנה ברכות] closeX=TabCloseButton rect=L589 T8 R601 B33 insideTabBody=true coversTabCentre=false gapToCentre=7.8
after/click tab[6] width=17.8 rect=L557 T4 R575 B36 selected=false hovered=false title=[משנה פאה] closeX=none
after/click tab[7] width=17.8 rect=L532 T4 R550 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
after/click tab[8] width=17.8 rect=L508 T4 R525 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
after/click tab[9] width=17.8 rect=L483 T4 R501 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
after/click tab[10] width=17.8 rect=L458 T4 R476 B36 selected=false hovered=false title=[ברכות] closeX=none
after/click tab[11] width=17.8 rect=L433 T4 R451 B36 selected=false hovered=false title=[שבת] closeX=none
after/click tab[12] width=17.8 rect=L409 T4 R426 B36 selected=false hovered=false title=[עירובין] closeX=none
after/click tab[13] width=17.8 rect=L384 T4 R402 B36 selected=false hovered=false title=[פסחים] closeX=none
after/click tab[14] width=17.8 rect=L359 T4 R377 B36 selected=false hovered=false title=[יומא] closeX=none
after/click tab[15] width=17.8 rect=L334 T4 R352 B36 selected=false hovered=false title=[סוכה] closeX=none
after/click tab[16] width=17.8 rect=L309 T4 R327 B36 selected=false hovered=false title=[ביצה] closeX=none
after/click tab[17] width=17.8 rect=L285 T4 R302 B36 selected=false hovered=false title=[ראש השנה] closeX=none
after/click tab[18] width=17.8 rect=L260 T4 R278 B36 selected=false hovered=false title=[תענית] closeX=none
after/click tab[19] width=17.8 rect=L235 T4 R253 B36 selected=false hovered=false title=[מגילה] closeX=none
after/click all tab widths < 80: true max=50.0 tabsStrip=L235 T4 R762 B36 tabsWithX=[5]
finished
```
## watch.log AFTER
```
18:38:59 watching /tmp/shots_after
18:41:19 captured hover_light wid=8388611 size=900x700
18:41:26 captured hover_dark wid=8388611 size=900x700
18:41:33 finished
```
## Test file (local only, integration_test/shots_5672_test.dart)
```dart
// Local-only helper for the #5672 v2 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_5672_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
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
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _hoverIndex = 5; // the 6th tab

const _wanted = [
  'בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'משנה ברכות', 'משנה פאה',
  'משנה דמאי', 'משנה כלאים', 'משנה שביעית', 'ברכות', 'שבת', 'עירובין', 'פסחים',
  'יומא', 'סוכה', 'ביצה', 'ראש השנה', 'תענית', 'מגילה',
];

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

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains('index'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

/// Logs navigation rail labels and busy state. Returns (hebrew, idle).
(bool, bool) _uiCheck(String label) {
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
  return (heOk && !enAny, busy.isEmpty && prog == 0);
}

Finder _titleBar() => find.byType(CustomTitleBar);
Finder _tabsInBar() =>
    find.descendant(of: _titleBar(), matching: find.byType(Tab));
Finder _allCloses() => find.descendant(
  of: _titleBar(),
  matching: find.byWidgetPredicate(
    (w) => w.runtimeType.toString() == 'TabCloseButton',
  ),
);

/// The close buttons that belong to tab [i]: their centre lies inside the
/// tab's slot (its body widened by 4px each side, the outer padding).
List<Rect> _closesOf(WidgetTester tester, int i) {
  final r = tester.getRect(_tabsInBar().at(i)).inflate(4);
  return [
    for (final e in _allCloses().evaluate())
      if (r.contains(tester.getRect(find.byWidget(e.widget)).center))
        tester.getRect(find.byWidget(e.widget)),
  ];
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('dense tabs hover X (#5672) $_phase', timeout: Timeout.none, (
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
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase paths portable=${AppPaths.isPortable} '
        'root=${await AppPaths.getDataRootPath()} lib=$libPath');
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
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('env LANG=${Platform.environment['LANG']} LC_ALL=${Platform.environment['LC_ALL']} '
        'LANGUAGE=${Platform.environment['LANGUAGE']} platformLocale=${PlatformDispatcher.instance.locale} '
        'settingsLanguage=${settings.state.settingsLanguageCode} '
        'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}');
    _uiCheck('$_phase/startup');

    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(900, 700));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final ws = await windowManager.getSize();
    final wp = await windowManager.getPosition();
    _note('window size=${ws.width.round()}x${ws.height.round()} pos=${wp.dx.round()},${wp.dy.round()} '
        'dark=${settings.state.isDarkMode} followSystem=${settings.state.followSystemTheme}');

    final books = library.getAllBooks().whereType<TextBook>().toList();
    _note('text books ${books.length}');
    final chosen = <TextBook>[];
    for (final t in _wanted) {
      final b = books.where((b) => b.title == t).firstOrNull;
      _note('title "$t" -> ${b == null ? 'MISSING' : '"${b.title}"'}');
      if (b != null) chosen.add(b);
    }

    double maxWidth() {
      final ws = [
        for (final e in _tabsInBar().evaluate()) tester.getRect(find.byWidget(e.widget)).width,
      ];
      return ws.isEmpty ? 0 : ws.reduce((a, b) => a > b ? a : b);
    }

    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    var opened = 0;
    for (final b in chosen) {
      if (opened >= 20) break;
      final tab = TextBookTab(book: b, index: 0, showPageShapeView: false);
      tabs.add(AddTab(tab));
      opened++;
      await _waitUntil(
        tester,
        () => tab.bloc.state is TextBookLoaded,
        timeout: const Duration(seconds: 60),
        throwOnTimeout: false,
      );
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    _note('opened $opened tabs: ${[for (final t in tabs.state.tabs) t.title]}');
    tabs.add(SetCurrentTab(tabs.state.tabs.length - 1));
    await _pumpFor(tester, const Duration(seconds: 4));
    _note('selected index=${tabs.state.currentTabIndex} '
        'title="${tabs.state.tabs[tabs.state.currentTabIndex].title}" count=${tabs.state.tabs.length}');

    // Keep the real X pointer away from the window.
    try {
      await Process.run('xdotool', ['mousemove', '1900', '1060']);
    } catch (_) {}

    Rect? hoveredRect;
    Map<String, dynamic> logTabs(String label) {
      final bar = tester.getRect(_titleBar().first);
      final n = _tabsInBar().evaluate().length;
      _note('$label titleBar rect=${_r(bar)} tabsInBar=$n blocTabs=${tabs.state.tabs.length} '
          'current=${tabs.state.currentTabIndex}');
      Rect? strip;
      Rect? xRect;
      for (var i = 0; i < n; i++) {
        final t = _tabsInBar().at(i);
        final r = tester.getRect(t);
        strip = strip == null ? r : strip.expandToInclude(r);
        final titles = [
          for (final e in find.descendant(of: t, matching: find.byType(RichText)).evaluate())
            (e.widget as RichText).text.toPlainText().trim(),
        ].where((s) => s.isNotEmpty).toList();
        final closes = _closesOf(tester, i);
        String closeInfo = 'none';
        if (closes.isNotEmpty) {
          final cr = closes.first;
          closeInfo = 'TabCloseButton rect=${_r(cr)} insideTabBody=${r.contains(cr.topLeft) && r.contains(cr.bottomRight - const Offset(0.01, 0.01))} '
              'coversTabCentre=${cr.left <= r.center.dx && r.center.dx <= cr.right} '
              'gapToCentre=${(cr.right <= r.center.dx ? r.center.dx - cr.right : cr.left - r.center.dx).toStringAsFixed(1)}';
          if (i == _hoverIndex) xRect = cr;
        }
        _note('$label tab[$i] width=${r.width.toStringAsFixed(1)} rect=${_r(r)} '
            'selected=${i == tabs.state.currentTabIndex} hovered=${i == _hoverIndex && hoveredRect != null} '
            'title=${titles.take(1).toList()} closeX=$closeInfo');
      }
      final widths = [for (var i = 0; i < n; i++) tester.getRect(_tabsInBar().at(i)).width];
      _note('$label all tab widths < 80: ${widths.every((w) => w < 80)} '
          'max=${widths.reduce((a, b) => a > b ? a : b).toStringAsFixed(1)} '
          'tabsStrip=${strip == null ? '-' : _r(strip)} '
          'tabsWithX=${[for (var i = 0; i < n; i++) if (_closesOf(tester, i).isNotEmpty) i]}');
      return {'x': xRect};
    }

    logTabs('$_phase/rest');

    // Real mouse hover on the 6th tab.
    final hovered = _tabsInBar().at(_hoverIndex);
    hoveredRect = tester.getRect(hovered);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(450, 400));
    await tester.pump();
    await mouse.moveTo(hoveredRect.center);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('$_phase hover at ${hoveredRect.center.dx.round()},${hoveredRect.center.dy.round()} '
        'on tab[$_hoverIndex] "${tabs.state.tabs[_hoverIndex].title}"');

    Future<void> shot(String name) async {
      await _pumpFor(tester, const Duration(seconds: 2));
      final info = logTabs('$_phase/$name');
      final x = info['x'] as Rect?;
      _note('$_phase/$name hovered tab body=${_r(hoveredRect!)} centre=${hoveredRect!.center.dx.toStringAsFixed(1)} '
          'X=${x == null ? 'none' : '${_r(x)} width=${x.width.toStringAsFixed(1)}'}');
      var (he, idle) = _uiCheck('pre-shot $name');
      final until = DateTime.now().add(const Duration(minutes: 2));
      while (he && !idle && DateTime.now().isBefore(until)) {
        await _pumpFor(tester, const Duration(seconds: 5));
        (he, idle) = _uiCheck('pre-shot $name (waiting)');
      }
      if (!he) {
        _note('ABORT: UI not Hebrew before shot $name');
        File('$_dir/finished.txt').writeAsStringSync('fail');
        exit(5);
      }
      if (!idle) _note('NOTE: busy indicator still on screen at shot $name (see above)');
      final size = await windowManager.getSize();
      final view = tester.view;
      _note('ready $name window=${size.width.round()}x${size.height.round()} '
          'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}');
      File('$_dir/ready_$name.txt').writeAsStringSync(name);
      await _waitUntil(
        tester,
        () => File('$_dir/done_$name.txt').existsSync(),
        timeout: const Duration(seconds: 90),
      );
    }

    await shot('hover_light');

    if (_phase == 'after') {
      settings.add(const UpdateThemeMode(ThemeMode.dark));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('dark=${settings.state.isDarkMode}');
      await shot('hover_dark');
      settings.add(const UpdateThemeMode(ThemeMode.light));
      await _pumpFor(tester, const Duration(seconds: 3));

    }

    // Both phases: a real primary click on the centre of the hovered tab.
    {
      final p = hoveredRect.center;
      final countBefore = tabs.state.tabs.length;
      final curBefore = tabs.state.currentTabIndex;
      final hoveredTitle = tabs.state.tabs[_hoverIndex].title;
      await mouse.moveTo(p);
      await _pumpFor(tester, const Duration(milliseconds: 500));
      _note('$_phase: centre click at ${p.dx.toStringAsFixed(1)},${p.dy.toStringAsFixed(1)} on "$hoveredTitle"; '
          'X under pointer: ${_closesOf(tester, _hoverIndex).any((r) => r.contains(p))}');
      await mouse.down(p);
      await tester.pump(const Duration(milliseconds: 80));
      await mouse.up();
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('$_phase after centre click: current $curBefore -> ${tabs.state.currentTabIndex} '
          '(title "${tabs.state.tabs[tabs.state.currentTabIndex].title}") '
          'hoveredTabStillOpen=${tabs.state.tabs.any((t) => t.title == hoveredTitle)} '
          'tabs $countBefore -> ${tabs.state.tabs.length} countUnchanged=${countBefore == tabs.state.tabs.length}');
      logTabs('$_phase/click');
    }

    await mouse.removePointer();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
