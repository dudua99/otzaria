DONE

# Real-app re-shoot for PR #5644 (5644r) — Linux

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
arch x86_64 nproc 4 uid 0
               total        used        free      shared  buff/cache   available
Mem:              15           0           7           0           8          14
/dev/vda        252G   27G   43G  39% /
Build: native Ubuntu 24.04, WPE SDK 2.48.7 in /opt/wpe-sdk + bookworm sonames (libicu72, libavif15, libdav1d6 from lunar; libjpeg.so.62 from libjpeg-turbo 2.1.5) — same as SHOTS.md
Flutter 3.47.9 • channel stable • https://github.com/flutter/flutter.git
rustc 1.100.1 (20ddd0171 2026-11-25)
Ubuntu clang version 14.0.6
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Locale LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he
```

## Code
- before = upstream/dev f88a364827205c258de43ecf9b4430d55518b2ae
- prfix0 = upstream/dev + PR commits e3166103 d2ae1c58 0ac3d132 6562ab71 fac2bced (cherry-picked, clean) = a740b5fd8d59cbbc046a1f7105d353cc2e8996d0 (local only)
- after = prfix0 + 5d15bcd7e = 1dc8fa3900529790498a6db3ba51c11bf4774a3f (local only)
- Library: SeforimLibrary v41-20261126162443 DB (sha256 verified: parts 9ab3a8f4…/ae0cd413…, whole f768b8f8…), no index. Attached DB /tmp/attached/musar_sample.db rebuilt with /tmp/env/mkdb.py (below): v41 schema + books 3743/3745/3764, library_name 'ספרי מוסר לדוגמה'.
- Window 1000x760 and 360x760, DPR 1.0

## [SHOTS] log (before)
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
nav item "הגדרות" label=1 button=1
hit path at Offset(963.0, 718.0) (first 6): [TextSpan, RenderParagraph, RenderFlex, RenderPositionedBox, RenderPadding, RenderPointerListener] button rect=L936 T699 R990 B737 view=Size(1000.0, 760.0)
settings not shown after tap; dispatching NavigateToScreen(Screen.settings)
settings open; "ספרייה" texts in settings=1
LibrarySettingsTab=1 AttachedLibrariesPanel=1
attached libraries at start: []
importing /tmp/attached/musar_sample.db via ImportAttachedLibraryFile
attached libraries: [ספרי מוסר לדוגמה • 3 books (placement=separateRoot) path=/tmp/attached/musar_sample.db ok=true rootFolder=null official=false]
before/light_1000 nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
before/light_1000 selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד" short="null", AttachedLibraryPlacement.mergeIntoLibrary: label="ממוזג" short="null"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=1
before/light_1000 selector texts on screen: ["בנפרד" lines=1 ellipsized=false L193 T669 R230 B689, "ממוזג" lines=1 ellipsized=false L106 T669 R139 B689]
before/light_1000 selector tooltips: {}
before/light_1000 tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד, ממוזג]
before/light_1000 rects: card=L16 T289 R699 B744 tile=L16 T613 R699 B744 title=L425 T621 R647 B645 selector=L88 T663 R266 B695 selectorBelowTitle=true view=1000x760 dark=false
before/light_1000 indexingTexts=outsideSettings=2 [אינדוקס ספרים, האינדוקס מושהה] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס, האינדוקס מושהה: 101/8270] progressIndicators=1 snackbars=0 dialogs=0
pre-shot light_1000 indexingTexts=outsideSettings=2 [אינדוקס ספרים, האינדוקס מושהה] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס, האינדוקס מושהה: 101/8270] progressIndicators=1 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready light_1000 window=1000x760 view=1000x760 dpr=1.0
narrow: requested 360x760, window now 360x760 (app minimum WindowPersistence.minSize=420x400)
LibrarySettingsTab not shown (mobile settings layout); tapping menu ListTile "ספרייה" (found=1)
before/light_narrow nav rail labels: [<no NavRailColumn>]
before/light_narrow selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד" short="null", AttachedLibraryPlacement.mergeIntoLibrary: label="ממוזג" short="null"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=1
before/light_narrow selector texts on screen: ["בנפרד" lines=1 ellipsized=false L255 T674 R292 B694, "ממוזג" lines=1 ellipsized=false L168 T674 R201 B694]
before/light_narrow selector tooltips: {}
before/light_narrow tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד, ממוזג]
before/light_narrow rects: card=L28 T-46 R344 B712 tile=L28 T436 R344 B712 title=L92 T448 R288 B494 selector=L150 T668 R328 B700 selectorBelowTitle=true view=360x760 dark=false
before/light_narrow indexingTexts=outsideSettings=2 [אינדוקס ספרים, האינדוקס מושהה] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס, האינדוקס מושהה: 101/8270] progressIndicators=1 snackbars=0 dialogs=0
pre-shot light_narrow indexingTexts=outsideSettings=2 [אינדוקס ספרים, האינדוקס מושהה] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס, האינדוקס מושהה: 101/8270] progressIndicators=1 snackbars=0 dialogs=0 nav=[<no NavRailColumn>]
ready light_narrow window=360x760 view=360x760 dpr=1.0
before/dark_narrow nav rail labels: [<no NavRailColumn>]
before/dark_narrow selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד" short="null", AttachedLibraryPlacement.mergeIntoLibrary: label="ממוזג" short="null"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=1
before/dark_narrow selector texts on screen: ["בנפרד" lines=1 ellipsized=false L255 T674 R292 B694, "ממוזג" lines=1 ellipsized=false L168 T674 R201 B694]
before/dark_narrow selector tooltips: {}
before/dark_narrow tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד, ממוזג]
before/dark_narrow rects: card=L28 T-46 R344 B712 tile=L28 T436 R344 B712 title=L92 T448 R288 B494 selector=L150 T668 R328 B700 selectorBelowTitle=true view=360x760 dark=true
before/dark_narrow indexingTexts=outsideSettings=2 [אינדוקס ספרים, האינדוקס מושהה] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס, האינדוקס מושהה: 101/8270] progressIndicators=1 snackbars=0 dialogs=0
pre-shot dark_narrow indexingTexts=outsideSettings=2 [אינדוקס ספרים, האינדוקס מושהה] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס, האינדוקס מושהה: 101/8270] progressIndicators=1 snackbars=0 dialogs=0 nav=[<no NavRailColumn>]
ready dark_narrow window=360x760 view=360x760 dpr=1.0
finished
```
watch.log (before):
```
17:59:38 watching /tmp/shots_before
18:02:43 candidate 8388609 10 10 10 10 IsUnMapped 
18:02:43 candidate 8388611 0 0 1000 760 IsViewable 
18:02:43 captured light_1000 wid=8388611 size=1000x760
18:02:56 candidate 8388609 10 10 10 10 IsUnMapped 
18:02:56 candidate 8388611 0 0 360 760 IsViewable 
18:02:56 captured light_narrow wid=8388611 size=360x760
18:03:04 candidate 8388609 10 10 10 10 IsUnMapped 
18:03:04 candidate 8388611 0 0 360 760 IsViewable 
18:03:04 captured dark_narrow wid=8388611 size=360x760
18:03:09 finished
```
## [SHOTS] log (prfix0)
```
phase=prfix0 paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
nav item "הגדרות" label=1 button=1
hit path at Offset(963.0, 718.0) (first 6): [TextSpan, RenderParagraph, RenderPositionedBox, RenderConstrainedBox, RenderExcludeSemantics, RenderSemanticsAnnotations] button rect=L936 T699 R990 B737 view=Size(1000.0, 760.0)
settings open; "ספרייה" texts in settings=1
LibrarySettingsTab=1 AttachedLibrariesPanel=1
attached libraries at start: [ספרי מוסר לדוגמה (separateRoot) path=/tmp/attached/musar_sample.db ok=true rootFolder=null]
attached libraries: [ספרי מוסר לדוגמה • 3 books (placement=separateRoot) path=/tmp/attached/musar_sample.db ok=true rootFolder=null official=false]
prfix0/light_1000 nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
prfix0/light_1000 selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=2
prfix0/light_1000 selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=1 ellipsized=false L504 T706 R641 B726, "מיזוג לעץ הספרייה הכללי" lines=1 ellipsized=false L297 T706 R446 B726]
prfix0/light_1000 selector tooltips: {}
prfix0/light_1000 tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי]
prfix0/light_1000 rects: card=L16 T258 R699 B744 tile=L16 T582 R699 B744 title=L428 T594 R643 B617 selector=L281 T700 R683 B732 selectorBelowTitle=true view=1000x760 dark=false
prfix0/light_1000 indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot light_1000 indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready light_1000 window=1000x760 view=1000x760 dpr=1.0
narrow: requested 360x760, window now 360x760 (app minimum WindowPersistence.minSize=420x400)
LibrarySettingsTab not shown (mobile settings layout); tapping menu ListTile "ספרייה" (found=1)
prfix0/light_narrow nav rail labels: [<no NavRailColumn>]
prfix0/light_narrow selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=2
prfix0/light_narrow selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=2 ellipsized=true L202 T660 R292 B700, "מיזוג לעץ הספרייה הכללי" lines=2 ellipsized=false L60 T660 R150 B700]
prfix0/light_narrow selector tooltips: {בנפרד ב׳ספרים אישיים׳}
prfix0/light_narrow tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי]
prfix0/light_narrow rects: card=L28 T-54 R344 B712 tile=L28 T428 R344 B712 title=L92 T440 R288 B486 selector=L44 T660 R328 B700 selectorBelowTitle=true view=360x760 dark=false
prfix0/light_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot light_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[<no NavRailColumn>]
ready light_narrow window=360x760 view=360x760 dpr=1.0
prfix0/dark_narrow nav rail labels: [<no NavRailColumn>]
prfix0/dark_narrow selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=2
prfix0/dark_narrow selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=2 ellipsized=true L202 T660 R292 B700, "מיזוג לעץ הספרייה הכללי" lines=2 ellipsized=false L60 T660 R150 B700]
prfix0/dark_narrow selector tooltips: {בנפרד ב׳ספרים אישיים׳}
prfix0/dark_narrow tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי]
prfix0/dark_narrow rects: card=L28 T-54 R344 B712 tile=L28 T428 R344 B712 title=L92 T440 R288 B486 selector=L44 T660 R328 B700 selectorBelowTitle=true view=360x760 dark=true
prfix0/dark_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot dark_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[<no NavRailColumn>]
ready dark_narrow window=360x760 view=360x760 dpr=1.0
finished
```
watch.log (prfix0):
```
18:05:52 watching /tmp/shots_prfix0
18:07:25 candidate 8388609 10 10 10 10 IsUnMapped 
18:07:25 candidate 8388611 0 0 1000 760 IsViewable 
18:07:25 captured light_1000 wid=8388611 size=1000x760
18:07:38 candidate 8388609 10 10 10 10 IsUnMapped 
18:07:38 candidate 8388611 0 0 360 760 IsViewable 
18:07:38 captured light_narrow wid=8388611 size=360x760
18:07:46 candidate 8388609 10 10 10 10 IsUnMapped 
18:07:46 candidate 8388611 0 0 360 760 IsViewable 
18:07:46 captured dark_narrow wid=8388611 size=360x760
18:07:51 finished
```
## [SHOTS] log (after)
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
nav item "הגדרות" label=1 button=1
hit path at Offset(963.0, 718.0) (first 6): [TextSpan, RenderParagraph, RenderPositionedBox, RenderConstrainedBox, RenderExcludeSemantics, RenderSemanticsAnnotations] button rect=L936 T699 R990 B737 view=Size(1000.0, 760.0)
settings open; "ספרייה" texts in settings=1
LibrarySettingsTab=1 AttachedLibrariesPanel=1
attached libraries at start: [ספרי מוסר לדוגמה (separateRoot) path=/tmp/attached/musar_sample.db ok=true rootFolder=null]
attached libraries: [ספרי מוסר לדוגמה • 3 books (placement=separateRoot) path=/tmp/attached/musar_sample.db ok=true rootFolder=null official=false]
after/light_1000 nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
after/light_1000 selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=2
after/light_1000 selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=1 ellipsized=false L504 T706 R641 B726, "מיזוג לעץ הספרייה הכללי" lines=1 ellipsized=false L297 T706 R446 B726]
after/light_1000 selector tooltips: {}
after/light_1000 tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי]
after/light_1000 rects: card=L16 T258 R699 B744 tile=L16 T582 R699 B744 title=L428 T594 R643 B617 selector=L281 T700 R683 B732 selectorBelowTitle=true view=1000x760 dark=false
after/light_1000 indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot light_1000 indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready light_1000 window=1000x760 view=1000x760 dpr=1.0
after/dark_1000 nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
after/dark_1000 selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=2
after/dark_1000 selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=1 ellipsized=false L504 T706 R641 B726, "מיזוג לעץ הספרייה הכללי" lines=1 ellipsized=false L297 T706 R446 B726]
after/dark_1000 selector tooltips: {}
after/dark_1000 tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי]
after/dark_1000 rects: card=L16 T258 R699 B744 tile=L16 T582 R699 B744 title=L428 T594 R643 B617 selector=L281 T700 R683 B732 selectorBelowTitle=true view=1000x760 dark=true
after/dark_1000 indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot dark_1000 indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready dark_1000 window=1000x760 view=1000x760 dpr=1.0
tapping segment "מיזוג לעץ הספרייה הכללי" (found=1)
placement now mergeIntoLibrary
after/light_1000_other nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
after/light_1000_other selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.mergeIntoLibrary bloc placement=mergeIntoLibrary maxLabelLines=2
after/light_1000_other selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=1 ellipsized=false L504 T706 R641 B726, "מיזוג לעץ הספרייה הכללי" lines=1 ellipsized=false L297 T706 R446 B726]
after/light_1000_other selector tooltips: {}
after/light_1000_other tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי]
after/light_1000_other rects: card=L16 T258 R699 B744 tile=L16 T582 R699 B744 title=L428 T594 R643 B617 selector=L281 T700 R683 B732 selectorBelowTitle=true view=1000x760 dark=false
after/light_1000_other indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot light_1000_other indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready light_1000_other window=1000x760 view=1000x760 dpr=1.0
tapping segment "בנפרד ב׳ספרים אישיים׳" (found=1)
placement now separateRoot
after/light_1000_back nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
after/light_1000_back selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=2
after/light_1000_back selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=1 ellipsized=false L504 T706 R641 B726, "מיזוג לעץ הספרייה הכללי" lines=1 ellipsized=false L297 T706 R446 B726]
after/light_1000_back selector tooltips: {}
after/light_1000_back tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי]
after/light_1000_back rects: card=L16 T258 R699 B744 tile=L16 T582 R699 B744 title=L428 T594 R643 B617 selector=L281 T700 R683 B732 selectorBelowTitle=true view=1000x760 dark=false
after/light_1000_back indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
narrow: requested 360x760, window now 360x760 (app minimum WindowPersistence.minSize=420x400)
LibrarySettingsTab not shown (mobile settings layout); tapping menu ListTile "ספרייה" (found=1)
after/light_narrow nav rail labels: [<no NavRailColumn>]
after/light_narrow selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=2
after/light_narrow selector texts on screen: ["בנפרד" lines=1 ellipsized=false L279 T674 R316 B694, "ממוזג" lines=1 ellipsized=false L220 T674 R253 B694]
after/light_narrow selector tooltips: {בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי}
after/light_narrow tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד, ממוזג]
after/light_narrow rects: card=L28 T-46 R344 B712 tile=L28 T436 R344 B712 title=L92 T448 R288 B494 selector=L206 T668 R328 B700 selectorBelowTitle=true view=360x760 dark=false
after/light_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot light_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[<no NavRailColumn>]
ready light_narrow window=360x760 view=360x760 dpr=1.0
after/dark_narrow nav rail labels: [<no NavRailColumn>]
after/dark_narrow selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=2
after/dark_narrow selector texts on screen: ["בנפרד" lines=1 ellipsized=false L279 T674 R316 B694, "ממוזג" lines=1 ellipsized=false L220 T674 R253 B694]
after/dark_narrow selector tooltips: {בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי}
after/dark_narrow tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד, ממוזג]
after/dark_narrow rects: card=L28 T-46 R344 B712 tile=L28 T436 R344 B712 title=L92 T448 R288 B494 selector=L206 T668 R328 B700 selectorBelowTitle=true view=360x760 dark=true
after/dark_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot dark_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[<no NavRailColumn>]
ready dark_narrow window=360x760 view=360x760 dpr=1.0
finished
```
watch.log (after):
```
18:03:23 watching /tmp/shots_after
18:05:03 candidate 8388609 10 10 10 10 IsUnMapped 
18:05:03 candidate 8388611 0 0 1000 760 IsViewable 
18:05:03 captured light_1000 wid=8388611 size=1000x760
18:05:11 candidate 8388609 10 10 10 10 IsUnMapped 
18:05:11 candidate 8388611 0 0 1000 760 IsViewable 
18:05:11 captured dark_1000 wid=8388611 size=1000x760
18:05:22 candidate 8388609 10 10 10 10 IsUnMapped 
18:05:22 candidate 8388611 0 0 1000 760 IsViewable 
18:05:22 captured light_1000_other wid=8388611 size=1000x760
18:05:39 candidate 8388609 10 10 10 10 IsUnMapped 
18:05:39 candidate 8388611 0 0 360 760 IsViewable 
18:05:39 captured light_narrow wid=8388611 size=360x760
18:05:48 candidate 8388609 10 10 10 10 IsUnMapped 
18:05:48 candidate 8388611 0 0 360 760 IsViewable 
18:05:48 captured dark_narrow wid=8388611 size=360x760
18:05:52 finished
```
## PNGs (qa-shots/5644-real2, 7fb643401)
```
after_dark_1000.png 1000x760
after_dark_narrow.png 360x760
after_light_1000.png 1000x760
after_light_1000_other.png 1000x760
after_light_narrow.png 360x760
before_dark_narrow.png 360x760
before_light_1000.png 1000x760
before_light_narrow.png 360x760
narrow_cut_vs_fixed.png 732x320
prfix0_dark_narrow.png 360x760
prfix0_light_1000.png 1000x760
prfix0_light_narrow.png 360x760
```

## Notes
- One clean run per phase (rc=0), no FLUTTER ERROR lines, exactly one viewable otzaria window per capture.
- narrow_cut_vs_fixed.png = crop y 410–730 of prfix0_light_narrow (left) and after_light_narrow (right).

## Test file (integration_test/shots_5644_test.dart, local only)
```dart
// Local-only helper for the #5644 re-shoot (5644r) screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_5644_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/attached_libraries/bloc/attached_libraries_bloc.dart';
import 'package:otzaria/attached_libraries/models/attached_library.dart';
import 'package:otzaria/attached_libraries/view/attached_libraries_panel.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/tabs/library_settings_tab.dart';
import 'package:otzaria/settings/view/settings_screen.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/controls/segmented_control.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _attachedDb = '/tmp/attached/musar_sample.db';
const _cardTitle = 'מסדי ספרים אישיים';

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

String _r(Rect? r) => r == null
    ? '-'
    : 'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

String _textOf(Widget w) {
  if (w is Text) return (w.data ?? w.textSpan?.toPlainText() ?? '').trim();
  if (w is RichText) return w.text.toPlainText().trim();
  return '';
}

/// Rendered line count of a Text element (RenderParagraph height / line height).
int _lines(Element e) {
  RenderParagraph? rp;
  void visit(Element el) {
    if (rp != null) return;
    final ro = el.renderObject;
    if (ro is RenderParagraph) {
      rp = ro;
      return;
    }
    el.visitChildElements(visit);
  }

  visit(e);
  final p = rp;
  if (p == null || !p.hasSize) return -1;
  final lineH = p.getFullHeightForCaret(const TextPosition(offset: 0));
  if (lineH <= 0) return -1;
  _lastExceeded = p.didExceedMaxLines;
  return (p.size.height / lineH).round();
}

bool? _lastExceeded;

List<String> _navLabels() {
  final rail = find.byType(NavRailColumn);
  if (rail.evaluate().isEmpty) return const ['<no NavRailColumn>'];
  return [
    for (final e in find
        .descendant(of: rail.first, matching: find.byType(Text))
        .evaluate())
      _textOf(e.widget),
  ].where((t) => _letters.hasMatch(t)).toList();
}

String _noise() {
  final all = find.textContaining('אינדוקס').evaluate().toList();
  final inSettings = find
      .descendant(
        of: find.byType(MySettingsScreen),
        matching: find.textContaining('אינדוקס'),
      )
      .evaluate()
      .toSet();
  final outside = [for (final e in all) if (!inSettings.contains(e)) _textOf(e.widget)];
  final settingsLabels = [for (final e in inSettings) _textOf(e.widget)];
  final idx = 'outsideSettings=${outside.length} $outside settingsLabels=$settingsLabels';
  final prog = find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  return 'indexingTexts=$idx progressIndicators=$prog snackbars=$snacks '
      'dialogs=${find.byType(Dialog).evaluate().length}';
}

Finder _tile() => find.byWidgetPredicate(
  (w) => w.runtimeType.toString() == '_AttachedLibraryTile',
);

Finder _seg() => find.descendant(
  of: _tile().first,
  matching: find.byWidgetPredicate((w) => w is AppSegmentedControl),
);

Rect? _cardRect() {
  // Closest ancestor of the tile whose rect also contains the card title.
  final title = find.text(_cardTitle);
  if (title.evaluate().isEmpty || _tile().evaluate().isEmpty) return null;
  final tr = _rectOf(title.evaluate().first);
  if (tr == null) return null;
  Rect? found;
  tester_visitAncestors(_tile().evaluate().first, (e) {
    final r = _rectOf(e);
    if (r != null && r.top <= tr.top + 0.5 && r.bottom >= tr.bottom - 0.5 &&
        r.left <= tr.left + 0.5 && r.right >= tr.right - 0.5) {
      found = r;
      return false;
    }
    return true;
  });
  return found;
}

void tester_visitAncestors(Element e, bool Function(Element) f) {
  e.visitAncestorElements(f);
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('attached DB placement selector (#5644) $_phase',
      timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      final msg = d.exceptionAsString();
      _note('FLUTTER ERROR ${msg.replaceAll('\n', ' ').substring(0, msg.length.clamp(0, 200))}');
      // Debug-only framework assertion in semantics geometry after a window
      // resize (not an app error); logged and not forwarded.
      if (msg.contains('identical(childRenderObject, parentRenderObject)')) {
        _note('ignored framework semantics assertion (debug build)');
        return;
      }
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false; // no DEBUG ribbon
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    final expected =
        '${Platform.environment['HOME']}/.local/share/otzaria/books';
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
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('language code=${settings.state.settingsLanguageCode} '
        'locale=${Platform.localeName} LANG=${Platform.environment['LANG']}');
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
    await windowManager.setSize(const Size(1000, 760));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs closed; dark=${settings.state.isDarkMode} '
        'autoUpdateIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)} '
        'indexUpdateMode=${IndexUpdateMode.readStored()}');

    // Settings via the nav rail item "הגדרות".
    final rail = find.byType(NavRailColumn);
    final label = find.descendant(of: rail.first, matching: find.text('הגדרות'));
    final item = find.ancestor(of: label, matching: find.byType(NavRailItem));
    final btn = find.descendant(of: item, matching: find.byType(IconButton));
    _note('nav item "הגדרות" label=${label.evaluate().length} button=${btn.evaluate().length}');
    final c = tester.getCenter(btn.first);
    final hit = HitTestResult();
    WidgetsBinding.instance.hitTestInView(hit, c, tester.view.viewId);
    _note('hit path at $c (first 6): ${hit.path.take(6).map((e) => e.target.runtimeType).toList()} '
        'button rect=${_r(tester.getRect(btn.first))} view=${tester.view.physicalSize}');
    await tester.tap(btn.first, warnIfMissed: false);
    final ok = await _waitUntil(
      tester,
      () => find.byType(MySettingsScreen).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 8),
      throwOnTimeout: false,
    );
    if (!ok) {
      _note('settings not shown after tap; dispatching NavigateToScreen(Screen.settings)');
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.settings));
      await _waitUntil(
        tester,
        () => find.byType(MySettingsScreen).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30),
      );
    }
    await _pumpFor(tester, const Duration(seconds: 2));
    final libTab = find.descendant(
      of: find.byType(MySettingsScreen),
      matching: find.text('ספרייה'),
    );
    _note('settings open; "ספרייה" texts in settings=${libTab.evaluate().length}');
    await tester.tap(libTab.first, warnIfMissed: false);
    await _waitUntil(
      tester,
      () => find.byType(LibrarySettingsTab).evaluate().isNotEmpty,
      timeout: const Duration(seconds: 30),
    );
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('LibrarySettingsTab=${find.byType(LibrarySettingsTab).evaluate().length} '
        'AttachedLibrariesPanel=${find.byType(AttachedLibrariesPanel).evaluate().length}');

    Future<void> reveal() async {
      if (find.byType(LibrarySettingsTab).evaluate().isEmpty) {
        // Narrow window: settings shows its mobile menu; open "ספרייה" there.
        final entry = find.descendant(
          of: find.byType(MySettingsScreen),
          matching: find.widgetWithText(ListTile, 'ספרייה'),
        );
        _note('LibrarySettingsTab not shown (mobile settings layout); '
            'tapping menu ListTile "ספרייה" (found=${entry.evaluate().length})');
        await tester.tap(entry.first);
        await _waitUntil(
          tester,
          () => find.byType(LibrarySettingsTab).evaluate().isNotEmpty,
          timeout: const Duration(seconds: 30),
        );
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      final panel = find.byType(AttachedLibrariesPanel);
      if (panel.evaluate().isEmpty) {
        // Lazily built list: drag down until the panel exists.
        final scrollable = find
            .descendant(
              of: find.byType(LibrarySettingsTab),
              matching: find.byType(Scrollable),
            )
            .first;
        await tester.scrollUntilVisible(
          panel,
          400,
          scrollable: scrollable,
          maxScrolls: 60,
        );
      }
      await Scrollable.ensureVisible(
        tester.element(find.byType(AttachedLibrariesPanel)),
        alignment: 0.0,
      );
      await _pumpFor(tester, const Duration(seconds: 1));
      // If the card is shorter than the viewport, show it whole (bottom aligned
      // if the top alignment cuts it).
      final card = _cardRect();
      final view = tester.view.physicalSize / tester.view.devicePixelRatio;
      if (card != null && card.bottom > view.height) {
        await Scrollable.ensureVisible(
          tester.element(_tile().first),
          alignment: 1.0,
        );
        await _pumpFor(tester, const Duration(seconds: 1));
      }
    }

    await reveal();
    final bloc = tester
        .element(find.byType(AttachedLibrariesPanel))
        .read<AttachedLibrariesBloc>();
    _note('attached libraries at start: ${[for (final l in bloc.state.libraries) '${l.displayName} (${l.placement.name}) path=${l.path} ok=${l.isOk} rootFolder=${l.rootFolder}']}');
    if (bloc.state.libraries.isEmpty) {
      _note('importing $_attachedDb via ImportAttachedLibraryFile');
      bloc.add(const ImportAttachedLibraryFile(_attachedDb));
      await _waitUntil(
        tester,
        () => bloc.state.libraries.isNotEmpty && _tile().evaluate().isNotEmpty,
        timeout: const Duration(minutes: 3),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    var lib = bloc.state.libraries.first;
    if (lib.placement != AttachedLibraryPlacement.separateRoot) {
      _note('resetting placement to separateRoot (was ${lib.placement.name})');
      bloc.add(SetAttachedLibraryPlacement(lib, AttachedLibraryPlacement.separateRoot));
      await _waitUntil(
        tester,
        () => bloc.state.libraries.first.placement ==
            AttachedLibraryPlacement.separateRoot,
        timeout: const Duration(seconds: 30),
      );
    }
    // Let any notice snackbar / dialog go away.
    await _waitUntil(
      tester,
      () => find.byType(SnackBar).evaluate().isEmpty &&
          find.byType(Dialog).evaluate().isEmpty,
      timeout: const Duration(seconds: 30),
      throwOnTimeout: false,
    );
    final dlg = find.byType(Dialog);
    if (dlg.evaluate().isNotEmpty) {
      _note('a dialog is open: texts=${[for (final e in find.descendant(of: dlg.first, matching: find.byType(Text)).evaluate()) _textOf(e.widget)].take(8).toList()}; closing');
      Navigator.of(tester.element(dlg.first)).pop();
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    lib = bloc.state.libraries.first;
    _note('attached libraries: ${[for (final l in bloc.state.libraries) '${l.displayName} • ${l.bookCount} books (placement=${l.placement.name}) path=${l.path} ok=${l.isOk} rootFolder=${l.rootFolder} official=${l.isOfficial}']}');

    Future<void> logState(String tag) async {
      await reveal();
      final view = tester.view.physicalSize / tester.view.devicePixelRatio;
      final tile = _tile();
      final seg = _seg();
      _note('$tag nav rail labels: ${_navLabels()}');
      if (tile.evaluate().isEmpty || seg.evaluate().isEmpty) {
        _note('$tag tile=${tile.evaluate().length} seg=${seg.evaluate().length}');
        return;
      }
      final control = seg.evaluate().first.widget as AppSegmentedControl;
      final segTexts = [
        for (final e in find
            .descendant(of: seg.first, matching: find.byType(Text))
            .evaluate())
          if (_textOf(e.widget).isNotEmpty)
            '"${_textOf(e.widget)}" lines=${_lines(e)} ellipsized=$_lastExceeded ${_r(_rectOf(e))}',
      ];
      final tips = {
        for (final e in find
            .descendant(of: seg.first, matching: find.byType(Tooltip))
            .evaluate())
          (e.widget as Tooltip).message,
      };
      _note('$tag selector options=${[for (final o in control.options) '${o.value}: label="${o.label}" short="${o.shortLabel}"']} '
          'current=${control.currentValue} bloc placement=${bloc.state.libraries.first.placement.name} '
          'maxLabelLines=${control.maxLabelLines}');
      _note('$tag selector texts on screen: $segTexts');
      _note('$tag selector tooltips: $tips');
      final allTexts = [
        for (final e in find
            .descendant(of: tile.first, matching: find.byType(Text))
            .evaluate())
          if (_textOf(e.widget).isNotEmpty) _textOf(e.widget),
      ];
      _note('$tag tile texts: $allTexts');
      final titleText = find.descendant(
        of: tile.first,
        matching: find.textContaining(bloc.state.libraries.first.displayName),
      );
      final titleRect =
          titleText.evaluate().isEmpty ? null : _rectOf(titleText.evaluate().first);
      final segRect = _rectOf(seg.evaluate().first);
      final below = titleRect != null &&
          segRect != null &&
          segRect.top >= titleRect.bottom - 1;
      _note('$tag rects: card=${_r(_cardRect())} tile=${_r(_rectOf(tile.evaluate().first))} '
          'title=${_r(titleRect)} selector=${_r(segRect)} selectorBelowTitle=$below '
          'view=${view.width.round()}x${view.height.round()} dark=${settings.state.isDarkMode}');
      _note('$tag ${_noise()}');
    }

    Future<void> shot(String name) async {
      await _pumpFor(tester, const Duration(seconds: 3));
      final size = await windowManager.getSize();
      final view = tester.view;
      _note('pre-shot $name ${_noise()} nav=${_navLabels()}');
      _note(
        'ready $name window=${size.width.round()}x${size.height.round()} '
        'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
      );
      File('$_dir/ready_$name.txt').writeAsStringSync(name);
      await _waitUntil(
        tester,
        () => File('$_dir/done_$name.txt').existsSync(),
        timeout: const Duration(seconds: 90),
      );
    }

    Future<void> tapOther(AttachedLibraryPlacement target) async {
      final control = _seg().evaluate().first.widget as AppSegmentedControl;
      final opt = control.options.firstWhere((o) => o.value == target);
      var t = find.descendant(of: _seg().first, matching: find.text(opt.label));
      if (t.evaluate().isEmpty && opt.shortLabel != null) {
        t = find.descendant(of: _seg().first, matching: find.text(opt.shortLabel!));
      }
      _note('tapping segment "${opt.label}" (found=${t.evaluate().length})');
      await tester.tap(t.first);
      await _waitUntil(
        tester,
        () => bloc.state.libraries.first.placement == target,
        timeout: const Duration(seconds: 30),
        throwOnTimeout: false,
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      await _waitUntil(
        tester,
        () => find.byType(SnackBar).evaluate().isEmpty,
        timeout: const Duration(seconds: 20),
        throwOnTimeout: false,
      );
      _note('placement now ${bloc.state.libraries.first.placement.name}');
    }

    await logState('$_phase/light_1000');
    await shot('light_1000');

    if (_phase == 'after') {
      settings.add(const UpdateThemeMode(ThemeMode.dark));
      await _pumpFor(tester, const Duration(seconds: 3));
      await logState('after/dark_1000');
      await shot('dark_1000');
      settings.add(const UpdateThemeMode(ThemeMode.light));
      await _pumpFor(tester, const Duration(seconds: 3));

      await tapOther(AttachedLibraryPlacement.mergeIntoLibrary);
      await logState('after/light_1000_other');
      await shot('light_1000_other');
      await tapOther(AttachedLibraryPlacement.separateRoot);
      await logState('after/light_1000_back');
    }

    await windowManager.setSize(const Size(360, 760));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 3));
    final narrow = await windowManager.getSize();
    _note('narrow: requested 360x760, window now ${narrow.width.round()}x${narrow.height.round()} '
        '(app minimum WindowPersistence.minSize=420x400)');
    await logState('$_phase/light_narrow');
    await shot('light_narrow');
    settings.add(const UpdateThemeMode(ThemeMode.dark));
    await _pumpFor(tester, const Duration(seconds: 3));
    await logState('$_phase/dark_narrow');
    await shot('dark_narrow');
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));

    await windowManager.setSize(const Size(1000, 760));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
## mkdb.py
```python
import sqlite3, os
src='/root/.local/share/otzaria/books/seforim.db'; dst='/tmp/attached/musar_sample.db'
if os.path.exists(dst): os.remove(dst)
c=sqlite3.connect(dst); c.execute(f"attach 'file:{src}?mode=ro' as s")
ids=(3764,3745,3743)
print(c.execute(f"select id,title,categoryId from s.book where id in {ids}").fetchall())
objs=c.execute("select type,name,tbl_name,sql from s.sqlite_master where sql is not null and name not like 'sqlite_%'").fetchall()
for t,n,tb,sql in objs:
    if t=='table': c.execute(sql)
I=f"in {ids}"
cats=[r[0] for r in c.execute(f"select distinct cc.ancestorId from s.category_closure cc where cc.descendantId in (select categoryId from s.book where id {I})")]
C="("+",".join(map(str,cats))+")"
q={
 'schema_meta':"select * from s.schema_meta",
 'category':f"select * from s.category where id in {C}",
 'category_closure':f"select * from s.category_closure where ancestorId in {C} and descendantId in {C}",
 'book':f"select * from s.book where id {I}",
 'line':f"select * from s.line where bookId {I}",
 'line_ref':f"select * from s.line_ref where bookId {I}",
 'line_dh':f"select * from s.line_dh where bookId {I}",
 'tocEntry':f"select * from s.tocEntry where bookId {I}",
 'tocText':f"select * from s.tocText where id in (select textId from s.tocEntry where bookId {I})",
 'line_toc':f"select * from s.line_toc where lineId in (select id from s.line where bookId {I})",
 'line_content':f"select * from s.line_content where id in (select id from s.line where bookId {I})",
 'zstd_dict':"select * from s.zstd_dict",
 'connection_type':"select * from s.connection_type",
 'source':f"select * from s.source where id in (select sourceId from s.book where id {I})",
}
for tb in ['book_author','book_topic','book_pub_place','book_pub_date','book_generation','book_acronym','book_version','book_has_links','book_banner','book_protection']:
    q[tb]=f"select * from s.{tb} where bookId {I}"
q['author']=f"select * from s.author where id in (select authorId from s.book_author where bookId {I})"
q['topic']=f"select * from s.topic where id in (select topicId from s.book_topic where bookId {I})"
q['generation']=f"select * from s.generation where id in (select generationId from s.book_generation where bookId {I})"
q['pub_place']=f"select * from s.pub_place where id in (select pubPlaceId from s.book_pub_place where bookId {I})"
q['pub_date']=f"select * from s.pub_date where id in (select pubDateId from s.book_pub_date where bookId {I})"
for tb,s in q.items(): c.execute(f"insert into main.{tb} {s}")
c.execute("insert or replace into main.schema_meta values('library_id','qa.sample.musar')")
c.execute("insert or replace into main.schema_meta values('library_name','ספרי מוסר לדוגמה')")
c.commit()
for t,n,tb,sql in objs:
    if t in('index','trigger','view'): c.execute(sql)
c.commit()
print(c.execute("select * from schema_meta").fetchall(), c.execute("select count(*) from line").fetchone())
c.execute("detach s"); c.execute("vacuum"); c.close(); print(os.path.getsize(dst))
```
