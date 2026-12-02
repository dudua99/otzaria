DONE

# Real-app screenshots for PR #5644 (issue #2387) — attached DB placement selector — Linux

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_5644_test.dart -d linux`, GTK runner on Xvfb :99 + openbox, Hebrew locale), window captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering.

## ⚠ The PR as it is differs from the task description
The task file describes segments "תחת ספרים אישיים" / "מיזוג לעץ הספרייה" plus an explanation line under the selector. The PR's actual commits (e316610 → 6562ab7, cherry-picked unchanged) do **not** contain an explanation line. What the AFTER code really does (lib/attached_libraries/view/attached_libraries_panel.dart diff):
- segment labels: "בנפרד ב׳ספרים אישיים׳" / "מיזוג לעץ הספרייה הכללי" (shortLabel "בנפרד" / "ממוזג" for narrow layouts)
- `maxLabelLines: 2`: labels wrap to 2 lines on narrow widths (logged: lines=2 at 360 px)
- `columnBelowWidth` is computed from the measured label widths (+360) instead of fixed 620. At 1000x760 the settings content pane is 683 px wide, so the selector sits below the title in **both** BEFORE and AFTER (logged `selectorBelowTitle=true`)
- tooltip: the AppSegmentedControl shows the full label as a tooltip only when a label is cut/shortened. At 360 px the tile has a Tooltip "בנפרד ב׳ספרים אישיים׳"; at 1000 none
- the 4th commit also renames "הדיווחים ששלחתי" → "הדיווחים שלי" (reports card, not shown in these shots)
Not in the PR, so not logged/captured: an explanation line, per-segment explanation tooltips.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
NAME="Ubuntu"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0          11           0           3          14
/dev/vda        252G   25G   45G  36% /
Build host: NATIVE Ubuntu 24.04 (not chroot, not docker), same workaround as the #5658/#5646 runs (bookworm sonames added to /opt/wpe-sdk/lib)
Flutter 3.47.9 • channel stable • https://github.com/flutter/flutter.git
Framework • revision c197ca5199 (5 weeks ago) • 2026-10-29 10:10:20 -0400
Engine • hash 9e025265bef30b838c0c1b68cad19decf97048f2 (revision 89c39edfdf) (1 months ago) • 2026-10-27 19:51:20.000Z
Tools • Dart 3.13.7 • DevTools 2.60.0
rustc 1.100.1 (20ddd0171 2026-11-25)
cargo 1.100.1 (3acc79c0c 2026-11-05)
Ubuntu clang version 14.0.6
WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf) in /opt/wpe-sdk
Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Locale: LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he (locale-gen he_IL.UTF-8); nav rail logged Hebrew in every phase
```

## Code
- BEFORE = upstream/dev `a022b343333d7c19b6dab7a1aea1a85fb657981c` (Otzaria/otzaria dev, fetched 2026-12-02)
- AFTER = local branch `shots-after` `0fe67fca09cf771d13d71618fc45c8e2c89a85a3` = upstream/dev + clean cherry-picks (no conflicts): e3166103 → 4118a06f, d2ae1c58 → f54c596d, 0ac3d132 → 8c448eee, 6562ab71 → 0fe67fca (never pushed). PR commits fetched from upstream `refs/pull/5644/head` (= 6562ab71c).
- Same Flutter 3.47.9, same library, same data root, window 1000x760 at (0,0), DPR 1.0 (view=1000x760 physical).

## Library and attached DB
- SeforimLibrary release `v41-20261126162443`, DB only. Parts sha256 verified (9ab3a8f4…, ae0cd413…), whole f768b8f8… verified → `$HOME/.local/share/otzaria/books/seforim.db` (4,352,114,688 bytes). library_loaded.marker touched. No search index (not needed); no indexing toast appeared (outside-settings "אינדוקס" texts = 0 before every shot; the 3 "אינדוקס" texts counted are settings labels of the library page itself).
- Guard in test: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) — passed in both phases.
- **Attached DB: the official "מחברי זמננו" could NOT be installed.** `https://github.com/Otzaria/zmanenu-library/releases/latest/download/manifest.json` → HTTP 404, and `git ls-remote https://github.com/Otzaria/zmanenu-library` shows only `refs/heads/main` (no tags ⇒ no releases, so there is no offline package either). Instead I attached a small seforim.db-format DB built from the v41 library: `/tmp/attached/musar_sample.db` (4.6 MB) = full v41 schema + 3 books (מסילת ישרים id 3764, שערי תשובה 3745, אורחות צדיקים 3743) with their lines/TOC/categories (ספרי מוסר › ראשונים/אחרונים), links omitted, `schema_meta` library_id=`qa.sample.musar`, library_name=`ספרי מוסר לדוגמה`, no library_folder (so the placement selector is shown). Attached the app's way: `AttachedLibrariesBloc` event `ImportAttachedLibraryFile('/tmp/attached/musar_sample.db')`, once (first BEFORE run); every later run found it attached in the same data root. Logged: `ספרי מוסר לדוגמה • 3 books (placement=separateRoot) ok=true rootFolder=null official=false`. Placement is reset to separateRoot at the start of each phase if needed (was already separateRoot).

## State captured
- Hebrew UI, light theme (UpdateThemeMode), DEBUG banner off, tour skipped, index auto-update off (UpdateIndexUpdateMode(off) after the 10 s startup wait), all tabs closed.
- Settings opened by tapping the IconButton of nav-rail item "הגדרות" (fallback NavigateToScreen(Screen.settings) exists in the test but was not needed in the final runs), then the "ספרייה" entry of the settings side list; `Scrollable.ensureVisible` on AttachedLibrariesPanel (alignment 0). At 1000x760 the whole card is visible (card L16 T289–B744 BEFORE, T258–B744 AFTER).
- AFTER `_other`: tapped the "מיזוג לעץ הספרייה הכללי" segment → bloc placement mergeIntoLibrary → shot → tapped back → separateRoot.
- Narrow: `windowManager.setSize(360x760)` was accepted (window=view=360x760; the app's WindowPersistence.minSize 420x400 was not enforced under openbox). At 360 the Settings screen switches to its mobile layout (no nav rail, menu list); the test taps the "ספרייה" ListTile and scrolls to the panel. The card is taller than the viewport there (card T-46/-54 … B712); the attached-DB row (tile) is fully visible (tile T436–B712 BEFORE, T428–B712 AFTER).

## Result summary
| | BEFORE | AFTER |
|---|---|---|
| segment labels (1000) | "בנפרד" / "ממוזג", 1 line each | "בנפרד ב׳ספרים אישיים׳" / "מיזוג לעץ הספרייה הכללי", 1 line each |
| selector rect (1000) | L88 T663 R266 B695 (178 px), below title | L281 T700 R683 B732 (402 px), below title |
| segment labels (360) | "בנפרד" / "ממוזג", 1 line | full labels, **2 lines** each, selector L44–R328 |
| tooltip on segment | none | at 360: Tooltip "בנפרד ב׳ספרים אישיים׳"; at 1000: none |
| explanation line | none | none (not part of the PR) |
| dark (1000) | – | same texts/rects, dark=true |
| other value | – | placement=mergeIntoLibrary, selector shows the merge segment selected |

## PNGs (branch qa-shots/5644-real, at root)
```
after_dark_1000.png 1000x760 97414B
after_light_1000_other.png 1000x760 96349B
after_light_1000.png 1000x760 96343B
after_light_narrow.png 360x760 48901B
before_light_1000.png 1000x760 99054B
before_light_narrow.png 360x760 46249B
card_before_after.png 1400x503 104009B
```
- `card_before_after.png`: crop 700x503+8+250 of before_light_1000 (left) and after_light_1000 (right), +append. Rectangle = union of the logged card rects (BEFORE L16 T289 R699 B744, AFTER L16 T258 R699 B744) padded by 8 px (window coords = image coords).

## [SHOTS] log — BEFORE (final run)
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=he locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
nav item "הגדרות" label=1 button=1
hit path at Offset(963.0, 718.0) (first 6): [TextSpan, RenderParagraph, RenderPositionedBox, RenderConstrainedBox, RenderExcludeSemantics, RenderSemanticsAnnotations] button rect=L936 T699 R990 B737 view=Size(1000.0, 760.0)
settings open; "ספרייה" texts in settings=1
LibrarySettingsTab=1 AttachedLibrariesPanel=1
attached libraries at start: [ספרי מוסר לדוגמה (separateRoot) path=/tmp/attached/musar_sample.db ok=true rootFolder=null]
attached libraries: [ספרי מוסר לדוגמה • 3 books (placement=separateRoot) path=/tmp/attached/musar_sample.db ok=true rootFolder=null official=false]
before/light_1000 nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
before/light_1000 selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד" short="null", AttachedLibraryPlacement.mergeIntoLibrary: label="ממוזג" short="null"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=1
before/light_1000 selector texts on screen: ["בנפרד" lines=1 L193 T669 R230 B689, "ממוזג" lines=1 L106 T669 R139 B689]
before/light_1000 selector tooltips: {}
before/light_1000 tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד, ממוזג]
before/light_1000 rects: card=L16 T289 R699 B744 tile=L16 T613 R699 B744 title=L425 T621 R647 B645 selector=L88 T663 R266 B695 selectorBelowTitle=true view=1000x760 dark=false
before/light_1000 indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot light_1000 indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready light_1000 window=1000x760 view=1000x760 dpr=1.0
narrow: requested 360x760, window now 360x760 (app minimum WindowPersistence.minSize=420x400)
LibrarySettingsTab not shown (mobile settings layout); tapping menu ListTile "ספרייה" (found=1)
before/light_narrow nav rail labels: [<no NavRailColumn>]
before/light_narrow selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד" short="null", AttachedLibraryPlacement.mergeIntoLibrary: label="ממוזג" short="null"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=1
before/light_narrow selector texts on screen: ["בנפרד" lines=1 L255 T674 R292 B694, "ממוזג" lines=1 L168 T674 R201 B694]
before/light_narrow selector tooltips: {}
before/light_narrow tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד, ממוזג]
before/light_narrow rects: card=L28 T-46 R344 B712 tile=L28 T436 R344 B712 title=L92 T448 R288 B494 selector=L150 T668 R328 B700 selectorBelowTitle=true view=360x760 dark=false
before/light_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot light_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[<no NavRailColumn>]
ready light_narrow window=360x760 view=360x760 dpr=1.0
finished
```
watch.log (before):
```
12:27:36 watching /tmp/shots_before
12:29:30 candidate 8388609 10 10 10 10 IsUnMapped 
12:29:30 candidate 8388611 0 0 1000 760 IsViewable 
12:29:30 captured light_1000 wid=8388611 size=1000x760
12:29:43 candidate 8388609 10 10 10 10 IsUnMapped 
12:29:43 candidate 8388611 0 0 360 760 IsViewable 
12:29:43 captured light_narrow wid=8388611 size=360x760
12:29:45 finished
```

## [SHOTS] log — AFTER (final run)
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=he locale=he LANG=he_IL.UTF-8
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
after/light_1000 selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=1 L504 T706 R641 B726, "מיזוג לעץ הספרייה הכללי" lines=1 L297 T706 R446 B726]
after/light_1000 selector tooltips: {}
after/light_1000 tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי]
after/light_1000 rects: card=L16 T258 R699 B744 tile=L16 T582 R699 B744 title=L428 T594 R643 B617 selector=L281 T700 R683 B732 selectorBelowTitle=true view=1000x760 dark=false
after/light_1000 indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot light_1000 indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready light_1000 window=1000x760 view=1000x760 dpr=1.0
after/dark_1000 nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
after/dark_1000 selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=2
after/dark_1000 selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=1 L504 T706 R641 B726, "מיזוג לעץ הספרייה הכללי" lines=1 L297 T706 R446 B726]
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
after/light_1000_other selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=1 L504 T706 R641 B726, "מיזוג לעץ הספרייה הכללי" lines=1 L297 T706 R446 B726]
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
after/light_1000_back selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=1 L504 T706 R641 B726, "מיזוג לעץ הספרייה הכללי" lines=1 L297 T706 R446 B726]
after/light_1000_back selector tooltips: {}
after/light_1000_back tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי]
after/light_1000_back rects: card=L16 T258 R699 B744 tile=L16 T582 R699 B744 title=L428 T594 R643 B617 selector=L281 T700 R683 B732 selectorBelowTitle=true view=1000x760 dark=false
after/light_1000_back indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
narrow: requested 360x760, window now 360x760 (app minimum WindowPersistence.minSize=420x400)
LibrarySettingsTab not shown (mobile settings layout); tapping menu ListTile "ספרייה" (found=1)
after/light_narrow nav rail labels: [<no NavRailColumn>]
after/light_narrow selector options=[AttachedLibraryPlacement.separateRoot: label="בנפרד ב׳ספרים אישיים׳" short="בנפרד", AttachedLibraryPlacement.mergeIntoLibrary: label="מיזוג לעץ הספרייה הכללי" short="ממוזג"] current=AttachedLibraryPlacement.separateRoot bloc placement=separateRoot maxLabelLines=2
after/light_narrow selector texts on screen: ["בנפרד ב׳ספרים אישיים׳" lines=2 L202 T660 R292 B700, "מיזוג לעץ הספרייה הכללי" lines=2 L60 T660 R150 B700]
after/light_narrow selector tooltips: {בנפרד ב׳ספרים אישיים׳}
after/light_narrow tile texts: [ספרי מוסר לדוגמה  •  3 ספרים, זמין, אין מקור עדכונים, קטגוריות, תוכן עניינים, קישורים, כותרות, גרסאות, מחברים, דורות, ראשי תיבות, הפניות, מפרשי ברירת מחדל, /tmp/attached/musar_sample.db, בנפרד ב׳ספרים אישיים׳, מיזוג לעץ הספרייה הכללי]
after/light_narrow rects: card=L28 T-54 R344 B712 tile=L28 T428 R344 B712 title=L92 T440 R288 B486 selector=L44 T660 R328 B700 selectorBelowTitle=true view=360x760 dark=false
after/light_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
pre-shot light_narrow indexingTexts=outsideSettings=0 [] settingsLabels=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0 nav=[<no NavRailColumn>]
ready light_narrow window=360x760 view=360x760 dpr=1.0
finished
```
watch.log (after):
```
12:29:57 watching /tmp/shots_after
12:31:50 candidate 8388609 10 10 10 10 IsUnMapped 
12:31:50 candidate 8388611 0 0 1000 760 IsViewable 
12:31:51 captured light_1000 wid=8388611 size=1000x760
12:31:58 candidate 8388609 10 10 10 10 IsUnMapped 
12:31:58 candidate 8388611 0 0 1000 760 IsViewable 
12:31:58 captured dark_1000 wid=8388611 size=1000x760
12:32:09 candidate 8388609 10 10 10 10 IsUnMapped 
12:32:09 candidate 8388611 0 0 1000 760 IsViewable 
12:32:10 captured light_1000_other wid=8388611 size=1000x760
12:32:27 candidate 8388609 10 10 10 10 IsUnMapped 
12:32:27 candidate 8388611 0 0 360 760 IsViewable 
12:32:27 captured light_narrow wid=8388611 size=360x760
12:32:30 finished
```

## What did not go as planned
1. Environment: same as the #5646 report — native Ubuntu 24.04; WPE SDK given the bookworm sonames (apt noble: libwoff1, libgstreamer-plugins-bad1.0-0, libgav1-1, libyuv0; lunar debs from old-releases.ubuntu.com: libicu72 72.1-3ubuntu2 (pool/main), libavif15 0.11.1-1ubuntu2 and libdav1d6 1.0.0-2 (pool/universe); libjpeg.so.62 built from libjpeg-turbo 2.1.5 with -DWITH_SIMD=OFF). No missing libs in `ldd`, `pkg-config --exists wpe-webkit-2.0 wpe-platform-2.0 wpe-platform-headless-2.0 wpe-1.0` ok, `flutter build linux --debug` passed first time. api.github.com 403 → WPE script's release-URL fallback worked; sha matched. CMakeCache from prepare_native_build_dependencies.py already had `CMAKE_INSTALL_PREFIX:PATH=<repo>/build/linux/x64/debug/bundle` this time.
2. Official attached library "מחברי זמננו" not installable (no release in Otzaria/zmanenu-library) → used a 3-book sample DB built from v41 (details above). Its name "ספרי מוסר לדוגמה" appears in the tile title.
3. The task's description of the AFTER UI (explanation line, other labels) does not match the PR commits; captured and logged what the PR really renders (see top section).
4. Test iterations (no PNGs from them are published): (a) run 1: tap on nav-rail "הגדרות" seemed to miss (hit-test warning at (963,718)) — added a hit-path log + NavigationBloc fallback; in later runs the tap opened Settings directly (hit path = the item's label text inside the button). (b) my first card-rect helper returned a wrong widget — fixed (closest ancestor of the tile containing the card title). (c) at 360 px a debug-only framework assertion `identical(childRenderObject, parentRenderObject)` in `_SemanticsGeometry` fired once after the resize — the test logs and ignores exactly that assertion (it did not fire in the final runs: 0 FLUTTER ERROR lines); (d) at 360 px Settings uses its mobile layout — test now opens "ספרייה" from the mobile menu.
5. **Stale windows**: the crashed iteration runs left Otzaria processes running, and shot_watch's `xdotool … | tail -1` picked an old window in an intermediate BEFORE run (its "narrow" PNG came out 1000x760). Detected via `identify`, then I added candidate-window logging (`xwininfo`) to my copy of shot_watch.sh, killed all `bundle/otzaria` processes before each run, and re-ran BOTH phases cleanly. In the final runs' watch.log there is exactly one viewable otzaria window (8388611) and it follows the test's resize 1000→360, so the published PNGs are from the right process.
6. Final runs: BEFORE rc=0, AFTER rc=0, each a single clean run.
7. Language setting: logged `language code=system` in early runs, `he` in the final runs (the stored setting in the shared data root was set to 'he' during an iteration run); UI Hebrew in all cases.

## Test file used (local only, integration_test/shots_5644_test.dart)
```dart
// Local-only helper for the #5644 screenshots (never committed).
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
  return (p.size.height / lineH).round();
}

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
            '"${_textOf(e.widget)}" lines=${_lines(e)} ${_r(_rectOf(e))}',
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

    await windowManager.setSize(const Size(1000, 760));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```

## shot_watch.sh used (notes/linuxshots/shot_watch.sh + candidate-window logging)
```bash
#!/usr/bin/env bash
# Usage: shot_watch.sh <SHOTS_DIR> <OUT_DIR> <prefix>
# The screenshot test writes <SHOTS_DIR>/ready_<name>.txt and waits for done_<name>.txt.
# This script captures the Otzaria window (the real app on $DISPLAY) to <OUT_DIR>/<prefix>_<name>.png,
# then writes done_<name>.txt. It exits when <SHOTS_DIR>/finished.txt appears.
set -u
D=$1; O=$2; P=$3
mkdir -p "$D" "$O"
log() { echo "$(date -u +%H:%M:%S) $*" >> "$D/watch.log"; }
log "watching $D"
while [ ! -f "$D/finished.txt" ]; do
  for r in "$D"/ready_*.txt; do
    [ -e "$r" ] || continue
    n=$(basename "$r" .txt); n=${n#ready_}
    [ -f "$D/done_$n.txt" ] && continue
    f="$O/${P}_$n.png"
    # The app's top-level window; fall back to the whole screen.
    wid=$(xdotool search --onlyvisible --classname otzaria 2>/dev/null | tail -1)
    [ -n "$wid" ] || wid=$(xdotool search --onlyvisible --class otzaria 2>/dev/null | tail -1)
    for c in $(xdotool search --classname otzaria 2>/dev/null); do
      log "candidate $c $(xwininfo -id $c 2>/dev/null | awk '/Absolute upper-left X|Absolute upper-left Y|Width:|Height:|Map State/{printf "%s ", $NF}')"
    done
    if [ -n "$wid" ]; then
      import -window "$wid" "$f" 2>>"$D/watch.log"
    else
      import -window root "$f" 2>>"$D/watch.log"
    fi
    log "captured $n wid=${wid:-root} size=$(identify -format '%wx%h' "$f" 2>/dev/null)"
    : > "$D/done_$n.txt"
  done
  sleep 0.5
done
log "finished"
```
