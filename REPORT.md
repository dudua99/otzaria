DONE

# Real-app screenshots for PR #5672 (issue #3797) — dense tabs: X only on the active tab (Linux)

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_5672_test.dart -d linux`, GTK runner on Xvfb :99 + openbox), window captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
VERSION_ID="24.04"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0           4           0          10          14
/dev/vda        252G   24G   46G  35% /
Build host: NATIVE Ubuntu 24.04 (no chroot/docker), WPE SDK bookworm sonames supplied as in SHOTS.md
Flutter 3.47.9 • channel stable • https://github.com/flutter/flutter.git
Framework • revision c197ca5199 (5 weeks ago) • 2026-10-29 10:10:20 -0400
Engine • hash 9e025265bef30b838c0c1b68cad19decf97048f2 (revision 89c39edfdf) (1 months ago) • 2026-10-27 19:51:20.000Z
Tools • Dart 3.13.7 • DevTools 2.60.0
rustc 1.100.1 (20ddd0171 2026-11-25)
cargo 1.100.1 (3acc79c0c 2026-11-05)
Ubuntu clang version 14.0.6
WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf) in /opt/wpe-sdk
Extra libs in /opt/wpe-sdk/lib: libicu72 72.1-3ubuntu2, libavif15 0.11.1-1ubuntu2, libdav1d6 1.0.0-2 (Ubuntu lunar, old-releases), libjpeg.so.62 (libjpeg-turbo 2.1.5, -DWITH_SIMD=OFF); apt: libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0
Locale: he_IL.UTF-8 generated; Xvfb/openbox/flutter run with LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
```

## Code
- BEFORE = upstream/dev `a022b343333d7c19b6dab7a1aea1a85fb657981c` (Otzaria/otzaria dev, fetched 2026-12-02)
- AFTER = local branch `shots-after` `ff876303582fe2d56bb1fe1df5ed0750de69410a` = upstream/dev + clean cherry-picks (no conflicts) of 8de0b77b3, d666cfcee (never pushed). Diff vs dev in lib/: only `lib/navigation/view/custom_title_bar.dart` (closeVisibleByState drops `|| isTabHovered`).
- Same Flutter 3.47.9, same library, same window 900x700 at (0,0), DPR 1.0 (view 900x700 physical), light theme (AFTER also dark).

## Library
- SeforimLibrary `v41-20261126162443`, DB only. Parts sha256 9ab3a8f4…/ae0cd413… verified, whole f768b8f8… verified → `/root/.local/share/otzaria/books/seforim.db` (4,352,114,688 B). `library_loaded.marker` touched. No search index (task: DB only is enough).
- Guard: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) — passed in both phases.

## Result summary
- 14 tabs (בראשית … פסחים, exact titles from library.getAllBooks()), last (פסחים, index 13) selected. Inactive tabs 29.2–32.2px wide, selected 50px; all < 80px in both phases. Tab strip L237 T4 R762 B36; title bar L0 T0 R900 B40.
- Real mouse (PointerDeviceKind.mouse gesture, addPointer + moveTo) hovering tab[5] "משנה ברכות" at (563,20).
- BEFORE: tabs with X = [5, 13] — the hovered inactive tab shows a TabCloseButton at L552 T8 R562 B33 (icon 10x12).
- AFTER (light and dark): tabs with X = [13] only — hovered tab[5] has no close button.
- AFTER click: primary click at BEFORE's X center (556.6,20.0): current 13 → 5 ("משנה ברכות" selected), tab count 14 → 14 (nothing closed). The newly selected tab then shows its own X (tabsWithX=[5]).

## PNGs (branch qa-shots/5672-real, at root)
```
after_hover_dark.png 900x700 160723B
after_hover_light.png 900x700 164567B
before_hover_light.png 900x700 171281B
strip_before_after.png 900x86 13987B
```
- `strip_before_after.png`: crop 900x40+0+0 (title bar rect L0 T0 R900 B40 from the widget tree) of before_hover_light (top) | 6px grey gap | after_hover_light (bottom). Window coords = image coords.

## [SHOTS] log — BEFORE
(25 identical "pre-shot hover_light (waiting)" lines collapsed to one — see note 1)
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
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
opened 14 tabs: [בראשית, שמות, ויקרא, במדבר, דברים, משנה ברכות, משנה פאה, משנה דמאי, משנה כלאים, משנה שביעית, ברכות, שבת, עירובין, פסחים]
selected index=13 title="פסחים" count=14
before/rest titleBar rect=L0 T0 R900 B40 tabsInBar=14 blocTabs=14 current=13
before/rest tab[0] width=32.2 rect=L730 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
before/rest tab[1] width=29.2 rect=L694 T4 R723 B36 selected=false hovered=false title=[שמות] closeX=none
before/rest tab[2] width=29.2 rect=L657 T4 R687 B36 selected=false hovered=false title=[ויקרא] closeX=none
before/rest tab[3] width=29.2 rect=L621 T4 R650 B36 selected=false hovered=false title=[במדבר] closeX=none
before/rest tab[4] width=29.2 rect=L585 T4 R614 B36 selected=false hovered=false title=[דברים] closeX=none
before/rest tab[5] width=29.2 rect=L549 T4 R578 B36 selected=false hovered=false title=[משנה ברכות] closeX=none
before/rest tab[6] width=29.2 rect=L512 T4 R542 B36 selected=false hovered=false title=[משנה פאה] closeX=none
before/rest tab[7] width=29.2 rect=L476 T4 R505 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
before/rest tab[8] width=29.2 rect=L440 T4 R469 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
before/rest tab[9] width=29.2 rect=L404 T4 R433 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
before/rest tab[10] width=29.2 rect=L367 T4 R397 B36 selected=false hovered=false title=[ברכות] closeX=none
before/rest tab[11] width=29.2 rect=L331 T4 R360 B36 selected=false hovered=false title=[שבת] closeX=none
before/rest tab[12] width=29.2 rect=L295 T4 R324 B36 selected=false hovered=false title=[עירובין] closeX=none
before/rest tab[13] width=50.0 rect=L237 T4 R287 B36 selected=true hovered=false title=[פסחים] closeX=TabCloseButton rect=L242 T8 R254 B33 dismissIcon=1 iconSize=12x12
before/rest all tab widths < 80: true max=50.0 tabsStrip=L237 T4 R762 B36 tabsWithX=[13]
before hover at 563,20 on tab[5] "משנה ברכות"
before/hover_light titleBar rect=L0 T0 R900 B40 tabsInBar=14 blocTabs=14 current=13
before/hover_light tab[0] width=32.2 rect=L730 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
before/hover_light tab[1] width=29.2 rect=L694 T4 R723 B36 selected=false hovered=false title=[שמות] closeX=none
before/hover_light tab[2] width=29.2 rect=L657 T4 R687 B36 selected=false hovered=false title=[ויקרא] closeX=none
before/hover_light tab[3] width=29.2 rect=L621 T4 R650 B36 selected=false hovered=false title=[במדבר] closeX=none
before/hover_light tab[4] width=29.2 rect=L585 T4 R614 B36 selected=false hovered=false title=[דברים] closeX=none
before/hover_light tab[5] width=29.2 rect=L549 T4 R578 B36 selected=false hovered=true title=[משנה ברכות] closeX=TabCloseButton rect=L552 T8 R562 B33 dismissIcon=1 iconSize=10x12
before/hover_light tab[6] width=29.2 rect=L512 T4 R542 B36 selected=false hovered=false title=[משנה פאה] closeX=none
before/hover_light tab[7] width=29.2 rect=L476 T4 R505 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
before/hover_light tab[8] width=29.2 rect=L440 T4 R469 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
before/hover_light tab[9] width=29.2 rect=L404 T4 R433 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
before/hover_light tab[10] width=29.2 rect=L367 T4 R397 B36 selected=false hovered=false title=[ברכות] closeX=none
before/hover_light tab[11] width=29.2 rect=L331 T4 R360 B36 selected=false hovered=false title=[שבת] closeX=none
before/hover_light tab[12] width=29.2 rect=L295 T4 R324 B36 selected=false hovered=false title=[עירובין] closeX=none
before/hover_light tab[13] width=50.0 rect=L237 T4 R287 B36 selected=true hovered=false title=[פסחים] closeX=TabCloseButton rect=L242 T8 R254 B33 dismissIcon=1 iconSize=12x12
before/hover_light all tab widths < 80: true max=50.0 tabsStrip=L237 T4 R762 B36 tabsWithX=[5, 13]
before: X of hovered tab at L552 T8 R562 B33 center=556.6,20.0 (saved)
pre-shot hover_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
pre-shot hover_light (waiting) navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
NOTE: busy indicator still on screen at shot hover_light (see above)
ready hover_light window=900x700 view=900x700 dpr=1.0
finished
```
watch.log (before):
```
11:05:45 watching /tmp/shots_before
11:12:16 captured hover_light wid=8388611 size=900x700
11:12:17 finished
```

## [SHOTS] log — AFTER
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
opened 14 tabs: [בראשית, שמות, ויקרא, במדבר, דברים, משנה ברכות, משנה פאה, משנה דמאי, משנה כלאים, משנה שביעית, ברכות, שבת, עירובין, פסחים]
selected index=13 title="פסחים" count=14
after/rest titleBar rect=L0 T0 R900 B40 tabsInBar=14 blocTabs=14 current=13
after/rest tab[0] width=32.2 rect=L730 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
after/rest tab[1] width=29.2 rect=L694 T4 R723 B36 selected=false hovered=false title=[שמות] closeX=none
after/rest tab[2] width=29.2 rect=L657 T4 R687 B36 selected=false hovered=false title=[ויקרא] closeX=none
after/rest tab[3] width=29.2 rect=L621 T4 R650 B36 selected=false hovered=false title=[במדבר] closeX=none
after/rest tab[4] width=29.2 rect=L585 T4 R614 B36 selected=false hovered=false title=[דברים] closeX=none
after/rest tab[5] width=29.2 rect=L549 T4 R578 B36 selected=false hovered=false title=[משנה ברכות] closeX=none
after/rest tab[6] width=29.2 rect=L512 T4 R542 B36 selected=false hovered=false title=[משנה פאה] closeX=none
after/rest tab[7] width=29.2 rect=L476 T4 R505 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
after/rest tab[8] width=29.2 rect=L440 T4 R469 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
after/rest tab[9] width=29.2 rect=L404 T4 R433 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
after/rest tab[10] width=29.2 rect=L367 T4 R397 B36 selected=false hovered=false title=[ברכות] closeX=none
after/rest tab[11] width=29.2 rect=L331 T4 R360 B36 selected=false hovered=false title=[שבת] closeX=none
after/rest tab[12] width=29.2 rect=L295 T4 R324 B36 selected=false hovered=false title=[עירובין] closeX=none
after/rest tab[13] width=50.0 rect=L237 T4 R287 B36 selected=true hovered=false title=[פסחים] closeX=TabCloseButton rect=L242 T8 R254 B33 dismissIcon=1 iconSize=12x12
after/rest all tab widths < 80: true max=50.0 tabsStrip=L237 T4 R762 B36 tabsWithX=[13]
after hover at 563,20 on tab[5] "משנה ברכות"
after/hover_light titleBar rect=L0 T0 R900 B40 tabsInBar=14 blocTabs=14 current=13
after/hover_light tab[0] width=32.2 rect=L730 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
after/hover_light tab[1] width=29.2 rect=L694 T4 R723 B36 selected=false hovered=false title=[שמות] closeX=none
after/hover_light tab[2] width=29.2 rect=L657 T4 R687 B36 selected=false hovered=false title=[ויקרא] closeX=none
after/hover_light tab[3] width=29.2 rect=L621 T4 R650 B36 selected=false hovered=false title=[במדבר] closeX=none
after/hover_light tab[4] width=29.2 rect=L585 T4 R614 B36 selected=false hovered=false title=[דברים] closeX=none
after/hover_light tab[5] width=29.2 rect=L549 T4 R578 B36 selected=false hovered=true title=[משנה ברכות] closeX=none
after/hover_light tab[6] width=29.2 rect=L512 T4 R542 B36 selected=false hovered=false title=[משנה פאה] closeX=none
after/hover_light tab[7] width=29.2 rect=L476 T4 R505 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
after/hover_light tab[8] width=29.2 rect=L440 T4 R469 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
after/hover_light tab[9] width=29.2 rect=L404 T4 R433 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
after/hover_light tab[10] width=29.2 rect=L367 T4 R397 B36 selected=false hovered=false title=[ברכות] closeX=none
after/hover_light tab[11] width=29.2 rect=L331 T4 R360 B36 selected=false hovered=false title=[שבת] closeX=none
after/hover_light tab[12] width=29.2 rect=L295 T4 R324 B36 selected=false hovered=false title=[עירובין] closeX=none
after/hover_light tab[13] width=50.0 rect=L237 T4 R287 B36 selected=true hovered=false title=[פסחים] closeX=TabCloseButton rect=L242 T8 R254 B33 dismissIcon=1 iconSize=12x12
after/hover_light all tab widths < 80: true max=50.0 tabsStrip=L237 T4 R762 B36 tabsWithX=[13]
pre-shot hover_light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_light window=900x700 view=900x700 dpr=1.0
dark=true
after/hover_dark titleBar rect=L0 T0 R900 B40 tabsInBar=14 blocTabs=14 current=13
after/hover_dark tab[0] width=32.2 rect=L730 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
after/hover_dark tab[1] width=29.2 rect=L694 T4 R723 B36 selected=false hovered=false title=[שמות] closeX=none
after/hover_dark tab[2] width=29.2 rect=L657 T4 R687 B36 selected=false hovered=false title=[ויקרא] closeX=none
after/hover_dark tab[3] width=29.2 rect=L621 T4 R650 B36 selected=false hovered=false title=[במדבר] closeX=none
after/hover_dark tab[4] width=29.2 rect=L585 T4 R614 B36 selected=false hovered=false title=[דברים] closeX=none
after/hover_dark tab[5] width=29.2 rect=L549 T4 R578 B36 selected=false hovered=true title=[משנה ברכות] closeX=none
after/hover_dark tab[6] width=29.2 rect=L512 T4 R542 B36 selected=false hovered=false title=[משנה פאה] closeX=none
after/hover_dark tab[7] width=29.2 rect=L476 T4 R505 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
after/hover_dark tab[8] width=29.2 rect=L440 T4 R469 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
after/hover_dark tab[9] width=29.2 rect=L404 T4 R433 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
after/hover_dark tab[10] width=29.2 rect=L367 T4 R397 B36 selected=false hovered=false title=[ברכות] closeX=none
after/hover_dark tab[11] width=29.2 rect=L331 T4 R360 B36 selected=false hovered=false title=[שבת] closeX=none
after/hover_dark tab[12] width=29.2 rect=L295 T4 R324 B36 selected=false hovered=false title=[עירובין] closeX=none
after/hover_dark tab[13] width=50.0 rect=L237 T4 R287 B36 selected=true hovered=false title=[פסחים] closeX=TabCloseButton rect=L242 T8 R254 B33 dismissIcon=1 iconSize=12x12
after/hover_dark all tab widths < 80: true max=50.0 tabsStrip=L237 T4 R762 B36 tabsWithX=[13]
pre-shot hover_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready hover_dark window=900x700 view=900x700 dpr=1.0
after: click point from BEFORE X center: 556.6,20.0
after: X under pointer before click: 0
after click: current 13 -> 5 (title "משנה ברכות") selectedIsHovered=true tabs 14 -> 14 countUnchanged=true
after/click titleBar rect=L0 T0 R900 B40 tabsInBar=14 blocTabs=14 current=5
after/click tab[0] width=32.2 rect=L730 T4 R762 B36 selected=false hovered=false title=[בראשית] closeX=none
after/click tab[1] width=29.2 rect=L694 T4 R723 B36 selected=false hovered=false title=[שמות] closeX=none
after/click tab[2] width=29.2 rect=L657 T4 R687 B36 selected=false hovered=false title=[ויקרא] closeX=none
after/click tab[3] width=29.2 rect=L621 T4 R650 B36 selected=false hovered=false title=[במדבר] closeX=none
after/click tab[4] width=29.2 rect=L585 T4 R614 B36 selected=false hovered=false title=[דברים] closeX=none
after/click tab[5] width=50.0 rect=L526 T4 R576 B36 selected=true hovered=true title=[משנה ברכות] closeX=TabCloseButton rect=L532 T8 R544 B33 dismissIcon=1 iconSize=12x12
after/click tab[6] width=29.2 rect=L489 T4 R518 B36 selected=false hovered=false title=[משנה פאה] closeX=none
after/click tab[7] width=29.2 rect=L452 T4 R482 B36 selected=false hovered=false title=[משנה דמאי] closeX=none
after/click tab[8] width=29.2 rect=L416 T4 R445 B36 selected=false hovered=false title=[משנה כלאים] closeX=none
after/click tab[9] width=29.2 rect=L380 T4 R409 B36 selected=false hovered=false title=[משנה שביעית] closeX=none
after/click tab[10] width=29.2 rect=L344 T4 R373 B36 selected=false hovered=false title=[ברכות] closeX=none
after/click tab[11] width=29.2 rect=L307 T4 R337 B36 selected=false hovered=false title=[שבת] closeX=none
after/click tab[12] width=29.2 rect=L271 T4 R300 B36 selected=false hovered=false title=[עירובין] closeX=none
after/click tab[13] width=29.2 rect=L235 T4 R264 B36 selected=false hovered=false title=[פסחים] closeX=none
after/click all tab widths < 80: true max=50.0 tabsStrip=L235 T4 R762 B36 tabsWithX=[5]
finished
```
watch.log (after):
```
11:12:28 watching /tmp/shots_after
11:14:57 captured hover_light wid=8388611 size=900x700
11:15:03 captured hover_dark wid=8388611 size=900x700
11:15:09 finished
```

## What did not go as planned
1. BEFORE (first app start on this machine): `keyAutoUpdateIndex=false` is written by the test only after `app.main()`, so the app had already started indexing the library (no index installed — DB only, as the task allows). The "אינדוקס ספרים / התוכנה בתהליך אינדוקס" indicator was on screen; the test waited 2 minutes for it, then took the shot anyway (logged as NOTE). It is not in the tab strip: the strip crop (`strip_before_after.png`, top 40px) is unaffected, but `before_hover_light.png` shows the indexing indicator somewhere in the window. In AFTER (second start, setting persisted) no indexing text and no progress indicator were on screen.
2. Fresh machine: everything installed following SHOTS.md; the documented workaround worked unchanged. WPE script api.github.com download 403 → release-URL fallback worked (sha verified). Rust: preinstalled rustc updated with `rustup update stable` to 1.100.1.
3. `prepare_native_build_dependencies.py` produced a CMakeCache without CMAKE_INSTALL_PREFIX; appended `CMAKE_INSTALL_PREFIX:PATH=<repo>/build/linux/x64/debug/bundle` before the first build. Both phases ran once, cleanly, first try; no FLUTTER ERROR lines.
4. The real X pointer was moved away (`xdotool mousemove 1900 1060`, outside the 900x700 window) so only the test's synthetic mouse hovers the tab. The cursor is not in the captures.

## Test file used (local only, integration_test/shots_5672_test.dart)
```dart
// Local-only helper for the #5672 screenshots (never committed).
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
const _xPointFile = '/tmp/shots_5672_xpoint.txt';
const _hoverIndex = 5; // the 6th tab

const _wanted = [
  'בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'משנה ברכות', 'משנה פאה',
  'משנה דמאי', 'משנה כלאים', 'משנה שביעית', 'ברכות', 'שבת', 'עירובין', 'פסחים',
  // spares, used only if the tabs are still >= 80px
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
Finder _closeIn(Finder tab) => find.descendant(
  of: tab,
  matching: find.byWidgetPredicate(
    (w) => w.runtimeType.toString() == 'TabCloseButton',
  ),
);
Finder _dismissIconIn(Finder tab) => find.descendant(
  of: tab,
  matching: find.byIcon(FluentIcons.dismiss_24_regular),
);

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
      if (opened >= 14 && maxWidth() < 80) break;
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
        final close = _closeIn(t);
        final icon = _dismissIconIn(t);
        String closeInfo = 'none';
        if (close.evaluate().isNotEmpty) {
          final cr = tester.getRect(close.first);
          final box = icon.evaluate().isEmpty ? null : icon.evaluate().first.renderObject as RenderBox?;
          closeInfo = 'TabCloseButton rect=${_r(cr)} dismissIcon=${icon.evaluate().length}'
              '${box != null && box.hasSize ? ' iconSize=${box.size.width.round()}x${box.size.height.round()}' : ''}';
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
          'tabsWithX=${[for (var i = 0; i < n; i++) if (_closeIn(_tabsInBar().at(i)).evaluate().isNotEmpty) i]}');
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
      if (_phase == 'before' && name == 'hover_light' && info['x'] != null) {
        final x = info['x'] as Rect;
        File(_xPointFile).writeAsStringSync('${x.center.dx} ${x.center.dy}');
        _note('before: X of hovered tab at ${_r(x)} center=${x.center.dx.toStringAsFixed(1)},${x.center.dy.toStringAsFixed(1)} (saved)');
      }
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

      // Click where the X was in BEFORE.
      Offset p;
      final f = File(_xPointFile);
      if (f.existsSync()) {
        final parts = f.readAsStringSync().split(' ');
        p = Offset(double.parse(parts[0]), double.parse(parts[1]));
        _note('after: click point from BEFORE X center: ${p.dx.toStringAsFixed(1)},${p.dy.toStringAsFixed(1)}');
      } else {
        p = Offset(hoveredRect.left + 6, hoveredRect.center.dy);
        _note('after: BEFORE X point file missing; using left edge +6: $p');
      }
      final countBefore = tabs.state.tabs.length;
      final curBefore = tabs.state.currentTabIndex;
      await mouse.moveTo(p);
      await _pumpFor(tester, const Duration(milliseconds: 500));
      _note('after: X under pointer before click: ${_closeIn(hovered).evaluate().length}');
      await mouse.down(p);
      await tester.pump(const Duration(milliseconds: 80));
      await mouse.up();
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('after click: current ${curBefore} -> ${tabs.state.currentTabIndex} '
          '(title "${tabs.state.tabs[tabs.state.currentTabIndex].title}") '
          'selectedIsHovered=${tabs.state.currentTabIndex == _hoverIndex} '
          'tabs $countBefore -> ${tabs.state.tabs.length} countUnchanged=${countBefore == tabs.state.tabs.length}');
      logTabs('after/click');
    }

    await mouse.removePointer();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
