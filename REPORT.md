DONE

# Real-app screenshots for PR #5658 (issue #4993) — Linux, RE-RUN with Hebrew UI + search index

Captured from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_5658_test.dart -d linux`, GTK runner on Xvfb :99 + openbox), window captured with ImageMagick `import -window` by shot_watch.sh. No widget-test rendering. Supersedes run 1 (`prbody/5658-shots` / `qa-shots/5658-real`), whose shots had English navigation labels and an indexing toast.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
NAME="Ubuntu"
VERSION_ID="24.04"
VERSION="24.04.5 LTS (Noble Numbat)"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0           4           0          10          14
/dev/vda        252G   26G   44G  38% /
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
- BEFORE = upstream/dev `a022b343333d7c19b6dab7a1aea1a85fb657981c` (Otzaria/otzaria dev, fetched 2026-12-02; same as run 1)
- AFTER = local branch `shots-after` `329292ad6a3866456a5531f3495eaa5bb5f0c0db` = upstream/dev + clean cherry-picks (no conflicts) of f2e31ac39, 57dbf8a06, 2dcff95a1, 38cb40328 (never pushed; SHA differs from run 1 only by committer date)
- Same Flutter 3.47.9, same library, same window 1280x800 at (0,0), DPR 1.0 (view 1280x800 physical).

## Library
- SeforimLibrary `v41-20261126162443`. DB parts sha256 9ab3a8f4…/ae0cd413… verified, whole f768b8f8… verified → `/root/.local/share/otzaria/books/seforim.db` (4,352,114,688 B).
- Search index (NEW in this run): parts sha256 7420c6d0…/bcaaf635… verified, whole archive 2f5dbbec… verified; tar has top-level `index/` → extracted to `/root/.local/share/otzaria/index/` (53 files incl. meta.json, otzaria_index_meta.json). `library_loaded.marker` touched.
- Guard: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) — passed in both phases.

## Hebrew UI / no indexing (the reasons for this re-run)
- Locale env as above; the test additionally sets `SettingsRepository.keySettingsLanguage`='he' (`UpdateSettingsLanguageCode('he')`) and `keyAutoUpdateIndex`=false (`UpdateIndexUpdateMode(IndexUpdateMode.off)`) as soon as App is up. Logged: `platformLocale=he settingsLanguage=he autoIndex=false` in both phases.
- Before EVERY shot the test logs the navigation rail labels and any Text containing "אינדוקס"/"index" plus Circular/LinearProgressIndicator count, and aborts if not Hebrew or anything busy. Every pre-shot line: he={ספרייה, איתור, עיון, חיפוש, כלים, הגדרות all ≥1}, en={all 0}, hebrewUi=true, indexingTexts=[], progressIndicators=0, snackbars=0.
- Hebrew UI is RTL, so the context menu now opens to the right of its anchor: main menu L291 T197 R603 B545, submenu to its right (run 1 had it on the left).

## State captured
- Book "תוספות יום טוב על משנה מכות", TextBookTab index=6 (lines 0–5 have no "מפרשים נוספים על" entry; line 6 lists 10 siblings), showPageShapeView=false, split view. Parent entry "מפרשים נוספים על משנה מכות, א, א". Right-click = `tester.tapAt(line point, buttons: kSecondaryButton)`, submenu opened by tap + mouse hover; waited until no "טוען מפרשים…". Light/dark via `UpdateThemeMode`. DEBUG banner off, tour skipped, no dialogs/snackbars.

## Result summary
- BEFORE: submenu = 10 commentary entries; "הצג את כל המפרשים" absent.
- AFTER: entry 0 = "הצג את כל המפרשים" (enabled) + the same 10 (light and dark).
- AFTER open-all: new TextBookTab "משנה מכות" index=2, openCommentaryPane=true, activeCommentators = source + all 10 siblings; TabbedCommentaryPanel isPaneOpen=true rect L12 T110 R412 B785.

## PNGs (branch qa-shots/5658-real2, at root)
```
after_dark.png 1280x800 241770B
after_light.png 1280x800 248253B
after_open_all.png 1280x800 290076B
before_light.png 1280x800 249531B
submenu_before_after.png 1352x620 151291B
```
- `submenu_before_after.png`: crop 672x620+271+180 of before_light (left) | 8px grey divider | after_light (right). Rectangle = union of logged rects (main menu L291 T197 R603 B545; submenu BEFORE L603 T385 R923 B754, AFTER L603 T378 R923 B792) with padding; window coords = image coords.

## [SHOTS] log — BEFORE
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0
tabs closed; dark=false followSystem=false
books 8270
title candidates: [עיקר תוספות יום טוב על משנה מכות, תוספות יום טוב על משנה מכות]
book title used: "תוספות יום טוב על משנה מכות"
line 0 located by readerLineAt rows=26 y=108 x=603
line 0 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, קישורים, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 0: no "מפרשים נוספים על" entry
line 1 located by readerLineAt rows=13 y=141 x=603
line 1 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, קישורים, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 1: no "מפרשים נוספים על" entry
line 2 located by readerLineAt rows=19 y=141 x=603
line 2 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, קישורים, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 2: no "מפרשים נוספים על" entry
line 3 located by readerLineAt rows=38 y=141 x=603
line 3 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 3: no "מפרשים נוספים על" entry
line 4 located by readerLineAt rows=19 y=141 x=603
line 4 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, קישורים, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 4: no "מפרשים נוספים על" entry
line 5 located by readerLineAt rows=16 y=141 x=603
line 5 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, קישורים, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 5: no "מפרשים נוספים על" entry
line 6 located by readerLineAt rows=38 y=141 x=603
line 6 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, מעבר למקור: משנה מכות, א, א, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 6 submenu (10 commentaries): [רמב"ם על משנה מכות, פרק א, משנה א, בועז על משנה מכות, פרק א, ברטנורא על משנה מכות, פרק א, משנה א, הון עשיר על משנה מכות, פרק א, משנה א, יכין מכות, פרק א, סעיף א, לחם שמים על משנה מכות, פרק א, משנה א, מלאכת שלמה על משנה מכות, פרק א, משנה א, עיקר תוספות יום טוב על משנה מכות, פרק א, משנה א, רש״ש על משנה מכות, פרק א, משנה א, תוספות רבי עקיבא איגר על משנה מכות, פרק א, משנה א]
chosen line=6 splitView=true pageShape=false book="תוספות יום טוב על משנה מכות"
before/light parent entry: "מפרשים נוספים על משנה מכות, א, א"
before/light submenu texts in order: [רמב"ם על משנה מכות, פרק א, משנה א, בועז על משנה מכות, פרק א, ברטנורא על משנה מכות, פרק א, משנה א, הון עשיר על משנה מכות, פרק א, משנה א, יכין מכות, פרק א, סעיף א, לחם שמים על משנה מכות, פרק א, משנה א, מלאכת שלמה על משנה מכות, פרק א, משנה א, עיקר תוספות יום טוב על משנה מכות, פרק א, משנה א, רש״ש על משנה מכות, פרק א, משנה א, תוספות רבי עקיבא איגר על משנה מכות, פרק א, משנה א]
before/light "הצג את כל המפרשים" present: false index=-1
before/light rect mainMenu=L291 T197 R603 B545 submenu=L603 T385 R923 B754 tabs=1 dark=false dialogs=0 alerts=0 snackbars=0
pre-shot light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0
ready light window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log (before):
```
10:43:45 watching /tmp/shots_before
10:46:35 captured light wid=8388611 size=1280x800
10:46:36 finished
```

## [SHOTS] log — AFTER
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
env LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he platformLocale=he settingsLanguage=he autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0
tabs closed; dark=false followSystem=false
books 8270
title candidates: [עיקר תוספות יום טוב על משנה מכות, תוספות יום טוב על משנה מכות]
book title used: "תוספות יום טוב על משנה מכות"
line 0 located by readerLineAt rows=26 y=108 x=603
line 0 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, קישורים, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 0: no "מפרשים נוספים על" entry
line 1 located by readerLineAt rows=13 y=141 x=603
line 1 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, קישורים, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 1: no "מפרשים נוספים על" entry
line 2 located by readerLineAt rows=19 y=141 x=603
line 2 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, קישורים, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 2: no "מפרשים נוספים על" entry
line 3 located by readerLineAt rows=38 y=141 x=603
line 3 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 3: no "מפרשים נוספים על" entry
line 4 located by readerLineAt rows=19 y=141 x=603
line 4 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, קישורים, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 4: no "מפרשים נוספים על" entry
line 5 located by readerLineAt rows=16 y=141 x=603
line 5 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, קישורים, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 5: no "מפרשים נוספים על" entry
line 6 located by readerLineAt rows=38 y=141 x=603
line 6 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, מעבר למקור: משנה מכות, א, א, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
line 6 submenu (10 commentaries): [הצג את כל המפרשים, רמב"ם על משנה מכות, פרק א, משנה א, בועז על משנה מכות, פרק א, ברטנורא על משנה מכות, פרק א, משנה א, הון עשיר על משנה מכות, פרק א, משנה א, יכין מכות, פרק א, סעיף א, לחם שמים על משנה מכות, פרק א, משנה א, מלאכת שלמה על משנה מכות, פרק א, משנה א, עיקר תוספות יום טוב על משנה מכות, פרק א, משנה א, רש״ש על משנה מכות, פרק א, משנה א, תוספות רבי עקיבא איגר על משנה מכות, פרק א, משנה א]
chosen line=6 splitView=true pageShape=false book="תוספות יום טוב על משנה מכות"
after/light parent entry: "מפרשים נוספים על משנה מכות, א, א"
after/light submenu texts in order: [הצג את כל המפרשים, רמב"ם על משנה מכות, פרק א, משנה א, בועז על משנה מכות, פרק א, ברטנורא על משנה מכות, פרק א, משנה א, הון עשיר על משנה מכות, פרק א, משנה א, יכין מכות, פרק א, סעיף א, לחם שמים על משנה מכות, פרק א, משנה א, מלאכת שלמה על משנה מכות, פרק א, משנה א, עיקר תוספות יום טוב על משנה מכות, פרק א, משנה א, רש״ש על משנה מכות, פרק א, משנה א, תוספות רבי עקיבא איגר על משנה מכות, פרק א, משנה א]
after/light "הצג את כל המפרשים" present: true index=0
after/light "הצג את כל המפרשים" enabled=true
after/light rect mainMenu=L291 T197 R603 B545 submenu=L603 T378 R923 B792 tabs=1 dark=false dialogs=0 alerts=0 snackbars=0
pre-shot light navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0
ready light window=1280x800 view=1280x800 dpr=1.0
line 6 located by readerLineAt rows=38 y=141 x=603
line 6 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, מעבר למקור: משנה מכות, א, א, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
dark reopen submenu: [הצג את כל המפרשים, רמב"ם על משנה מכות, פרק א, משנה א, בועז על משנה מכות, פרק א, ברטנורא על משנה מכות, פרק א, משנה א, הון עשיר על משנה מכות, פרק א, משנה א, יכין מכות, פרק א, סעיף א, לחם שמים על משנה מכות, פרק א, משנה א, מלאכת שלמה על משנה מכות, פרק א, משנה א, עיקר תוספות יום טוב על משנה מכות, פרק א, משנה א, רש״ש על משנה מכות, פרק א, משנה א, תוספות רבי עקיבא איגר על משנה מכות, פרק א, משנה א]
after/dark parent entry: "מפרשים נוספים על משנה מכות, א, א"
after/dark submenu texts in order: [הצג את כל המפרשים, רמב"ם על משנה מכות, פרק א, משנה א, בועז על משנה מכות, פרק א, ברטנורא על משנה מכות, פרק א, משנה א, הון עשיר על משנה מכות, פרק א, משנה א, יכין מכות, פרק א, סעיף א, לחם שמים על משנה מכות, פרק א, משנה א, מלאכת שלמה על משנה מכות, פרק א, משנה א, עיקר תוספות יום טוב על משנה מכות, פרק א, משנה א, רש״ש על משנה מכות, פרק א, משנה א, תוספות רבי עקיבא איגר על משנה מכות, פרק א, משנה א]
after/dark "הצג את כל המפרשים" present: true index=0
after/dark "הצג את כל המפרשים" enabled=true
after/dark rect mainMenu=L291 T197 R603 B545 submenu=L603 T378 R923 B792 tabs=1 dark=true dialogs=0 alerts=0 snackbars=0
pre-shot dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 3, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0
ready dark window=1280x800 view=1280x800 dpr=1.0
line 6 located by readerLineAt rows=38 y=141 x=603
line 6 main menu: [העתק כ..., חיפוש, מפרשים על פסקה זו, מעבר למקור: משנה מכות, א, א, הוסף סימניה לקטע זה, דווח על טעות בספר, העתק את כל הפסקה]
tapping "הצג את כל המפרשים" found=1 tabsBefore=1
new tab type=TextBookTab title="משנה מכות" current=1/2
new tab book="משנה מכות" index=2 openCommentaryPane=true tab.commentators=[תוספות יום טוב על משנה מכות, רמב"ם על משנה מכות, בועז על משנה מכות, ברטנורא על משנה מכות, הון עשיר על משנה מכות, יכין מכות, לחם שמים על משנה מכות, מלאכת שלמה על משנה מכות, עיקר תוספות יום טוב על משנה מכות, רש״ש על משנה מכות, תוספות רבי עקיבא איגר על משנה מכות]
new tab activeCommentators=[תוספות יום טוב על משנה מכות, רמב"ם על משנה מכות, בועז על משנה מכות, ברטנורא על משנה מכות, הון עשיר על משנה מכות, יכין מכות, לחם שמים על משנה מכות, מלאכת שלמה על משנה מכות, עיקר תוספות יום טוב על משנה מכות, רש״ש על משנה מכות, תוספות רבי עקיבא איגר על משנה מכות] showSplitView=true pageShape=false
visible short " על " texts after open-all: {תוספות יום טוב על משנה מכות}
commentator names rendered on screen (RichText count): {תוספות יום טוב על משנה מכות: 2, רמב"ם על משנה מכות: 0, בועז על משנה מכות: 0, ברטנורא על משנה מכות: 0, הון עשיר על משנה מכות: 0, יכין מכות: 0, לחם שמים על משנה מכות: 0, מלאכת שלמה על משנה מכות: 0, עיקר תוספות יום טוב על משנה מכות: 0, רש״ש על משנה מכות: 0, תוספות רבי עקיבא איגר על משנה מכות: 0}
CombinedView count=1
short RichTexts naming a commentator: [תוספות יום טוב על משנה מכות, תוספות יום טוב על משנה מכות]
TabbedCommentaryPanel isPaneOpen=true initialTab=0 rect=L12 T110 R412 B785
panel texts (first 25, truncated 60): [מפרשים, קישורים, הערות, תוספות יום טוב על משנה מכות, פרק א, משנה א]
pre-shot open_all navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0
ready open_all window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log (after):
```
10:46:46 watching /tmp/shots_after
10:49:34 captured light wid=8388611 size=1280x800
10:49:47 captured dark wid=8388611 size=1280x800
10:50:09 captured open_all wid=8388611 size=1280x800
10:50:10 finished
```

## What did not go as planned
1. Fresh machine: everything (apt deps, Flutter, WPE SDK, lunar libs, libjpeg 6.2 build, library + index) reinstalled following SHOTS.md; the documented workaround worked unchanged. The WPE script's api.github.com download is 403; its release-URL fallback worked (sha verified). Rust: preinstalled rustc 1.100.1 used.
2. `prepare_native_build_dependencies.py` produced a CMakeCache without CMAKE_INSTALL_PREFIX; I appended `CMAKE_INSTALL_PREFIX:PATH=<repo>/build/linux/x64/debug/bundle` before the first build — no /usr/local install issue this time.
3. `flutter build linux --debug` ended with "ERROR: File modified during build. Build must be rerun." (I added the test file during the build) but the bundle was built; `flutter test -d linux` rebuilt as needed. Both phases ran once, cleanly, first try.
4. The extracted index directory was owned by uid ubuntu (from the tar); chowned to root.
5. Integration-test teardown noise only; no FLUTTER ERROR lines in either phase.

## Test file used (local only, integration_test/shots_5658_test.dart)
```dart
// Local-only helper for the #5658 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_5658_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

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
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _openAll = 'הצג את כל המפרשים';
const _siblingsPrefix = 'מפרשים נוספים על';
const _loading = 'טוען מפרשים…';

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

final _letters = RegExp(r'[\u0590-\u05FFA-Za-z0-9]');

/// The siblings submenu's anchor (the AppSubmenuButton of the parent row).
Finder _siblingsAnchor() => find.ancestor(
  of: find.textContaining(_siblingsPrefix),
  matching: find.byWidgetPredicate(
    (w) => w.runtimeType.toString().startsWith('AppSubmenuButton'),
  ),
);

/// Buttons of the siblings submenu (its children are MenuItemButtons).
Finder _submenuButtons() =>
    find.descendant(of: _siblingsAnchor(), matching: find.byType(MenuItemButton));

/// Texts rendered inside the siblings submenu, in order.
List<String> _submenuTexts() {
  if (_siblingsAnchor().evaluate().isEmpty) return const [];
  return [
    for (final e in find
        .descendant(of: _submenuButtons(), matching: find.byType(RichText))
        .evaluate())
      (e.widget as RichText).text.toPlainText().trim(),
  ].where((t) => _letters.hasMatch(t)).toList();
}

/// Texts of the main context menu (MenuItemButtons outside the submenu).
List<String> _mainTexts() {
  final sub = _submenuButtons().evaluate().toSet();
  return [
    for (final b in find.byType(MenuItemButton).evaluate())
      if (!sub.contains(b))
        for (final e in find
            .descendant(of: find.byWidget(b.widget), matching: find.byType(RichText))
            .evaluate())
          (e.widget as RichText).text.toPlainText().trim(),
  ].where((t) => _letters.hasMatch(t)).toList();
}

Rect? _mainMenuRect(WidgetTester tester) {
  final sub = _submenuButtons().evaluate().toSet();
  Rect? out;
  for (final b in find.byType(MenuItemButton).evaluate()) {
    if (sub.contains(b)) continue;
    final box = b.renderObject;
    if (box is! RenderBox || !box.hasSize || !box.attached) continue;
    final r = box.localToGlobal(Offset.zero) & box.size;
    out = out == null ? r : out.expandToInclude(r);
  }
  final parent = find.textContaining(_siblingsPrefix);
  if (parent.evaluate().isNotEmpty) {
    final r = tester.getRect(parent.first);
    out = out == null ? r : out.expandToInclude(r);
  }
  return out;
}

Rect? _unionRect(WidgetTester tester, Finder f) {
  Rect? out;
  for (final e in f.evaluate()) {
    final box = e.renderObject;
    if (box is! RenderBox || !box.hasSize || !box.attached) continue;
    final r = box.localToGlobal(Offset.zero) & box.size;
    out = out == null ? r : out.expandToInclude(r);
  }
  return out;
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

/// Global point on the text of [line] in the reading view, or null.
Offset? _linePoint(WidgetTester tester, int line) {
  final views = find.byType(CombinedView);
  if (views.evaluate().isEmpty) return null;
  final root = tester.renderObject(views.first) as RenderBox;
  final rootRect = root.localToGlobal(Offset.zero) & root.size;
  final x = rootRect.center.dx;
  final ys = <double>[];
  for (var y = rootRect.top + 2; y < rootRect.bottom - 2; y += 3) {
    final hit = readerLineAt(root, Offset(x, y));
    if (hit != null && hit.lineIndex == line) ys.add(y);
    if (ys.isNotEmpty && (hit == null || hit.lineIndex != line)) break;
  }
  if (ys.isNotEmpty) {
    // first rendered text row of the line (a little below its top)
    final y = ys.length > 6 ? ys.first + 10 : (ys.first + ys.last) / 2;
    _note('line $line located by readerLineAt rows=${ys.length} y=${y.round()} x=${x.round()}');
    return Offset(x, y);
  }
  final seg = find.byKey(PageStorageKey<String>('segment-$line'));
  if (seg.evaluate().isNotEmpty) {
    final r = tester.getRect(seg.first);
    final y = r.top + (r.height < 30 ? r.height / 2 : 14);
    _note('line $line located by segment key rect=${_r(r)} y=${y.round()}');
    return Offset(r.center.dx, y);
  }
  return null;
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
/// Returns true when the UI is Hebrew and nothing busy is on screen.
bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  _note('$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
      'indexingTexts=$busy progressIndicators=$prog '
      'snackbars=${find.byType(SnackBar).evaluate().length}');
  return heOk && !enAny && busy.isEmpty && prog == 0;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('sibling commentaries open-all (#5658) $_phase', timeout: Timeout.none, (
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
    // The welcome tour would cover the screen: mark it skipped before it starts.
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    // No automatic indexing (the v41 index is installed) and Hebrew UI chrome.
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    // Guard: the run must use the per-user Linux data root with the v41 library.
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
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
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'tabs closed; dark=${settings.state.isDarkMode} followSystem=${settings.state.followSystemTheme}',
    );

    final books = library.getAllBooks();
    _note('books ${books.length}');
    final candidates = books
        .whereType<TextBook>()
        .where((b) => b.title.contains('תוספות יום טוב') && b.title.contains('מכות'))
        .map((b) => b.title)
        .toList();
    _note('title candidates: $candidates');
    final book = books.whereType<TextBook>().firstWhere(
      (b) => b.title == 'תוספות יום טוב על משנה מכות',
      orElse: () => books.whereType<TextBook>().firstWhere(
        (b) => b.title.contains('תוספות יום טוב') && b.title.contains('מכות'),
      ),
    );
    _note('book title used: "${book.title}"');
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));

    TextBookTab? tab;
    Offset? point;

    /// Opens the context menu on [line] and its siblings submenu; returns the
    /// submenu texts, or null when the line has no siblings entry.
    Future<List<String>?> openMenu(int line) async {
      point = _linePoint(tester, line);
      if (point == null) {
        _note('line $line: not located');
        return null;
      }
      await tester.tapAt(point!, buttons: kSecondaryButton);
      await _pumpFor(tester, const Duration(seconds: 2));
      final main = _mainTexts();
      _note('line $line main menu: $main');
      final entry = find.textContaining(_siblingsPrefix);
      if (entry.evaluate().isEmpty) return null;
      final entryRect = tester.getRect(entry.first);
      await tester.tap(entry.first);
      await _pumpFor(tester, const Duration(milliseconds: 500));
      // keep a mouse hovering the parent row, as a user would
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: entryRect.center);
      await mouse.moveTo(entryRect.center);
      await _waitUntil(
        tester,
        () {
          final t = _submenuTexts();
          return t.isNotEmpty && !t.contains(_loading);
        },
        timeout: const Duration(seconds: 60),
        throwOnTimeout: false,
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      await mouse.removePointer();
      return _submenuTexts();
    }

    int? chosen;
    List<String> submenu = const [];
    for (var i = 0; i <= 20 && chosen == null; i++) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      tab = TextBookTab(book: book, index: i, showPageShapeView: false);
      tabs.add(AddTab(tab!));
      ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => tab!.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 4));
      final texts = await openMenu(i);
      if (texts == null) {
        _note('line $i: no "$_siblingsPrefix" entry');
        await _closeMenus(tester);
        continue;
      }
      final commentaries = texts
          .where((t) => t != _openAll && t != _loading && t != 'אין מפרשים נוספים')
          .toList();
      _note('line $i submenu (${commentaries.length} commentaries): $texts');
      if (commentaries.length >= 3) {
        chosen = i;
        submenu = texts;
      } else {
        await _closeMenus(tester);
      }
    }
    if (chosen == null) {
      _note('ABORT: no line 0..20 with >=3 sibling commentaries');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(4);
    }
    final st = tab!.bloc.state as TextBookLoaded;
    _note(
      'chosen line=$chosen splitView=${st.showSplitView} pageShape=${st.showPageShapeView} '
      'book="${st.book.title}"',
    );

    Future<void> logState(String label) async {
      final entry = find.textContaining(_siblingsPrefix);
      final parent = entry.evaluate().isEmpty
          ? '-'
          : (entry.evaluate().first.widget as Text).data;
      final texts = _submenuTexts();
      final mainRect = _mainMenuRect(tester);
      final subRect = _unionRect(tester, _submenuButtons());
      _note('$label parent entry: "$parent"');
      _note('$label submenu texts in order: $texts');
      _note('$label "$_openAll" present: ${texts.contains(_openAll)} '
          'index=${texts.indexOf(_openAll)}');
      final openAllBtn = find.ancestor(
        of: find.text(_openAll),
        matching: find.byType(MenuItemButton),
      );
      if (openAllBtn.evaluate().isNotEmpty) {
        final b = openAllBtn.evaluate().first.widget as MenuItemButton;
        _note('$label "$_openAll" enabled=${b.onPressed != null}');
      }
      _note('$label rect mainMenu=${mainRect == null ? '-' : _r(mainRect)} '
          'submenu=${subRect == null ? '-' : _r(subRect)} tabs=${tabs.state.tabs.length} '
          'dark=${settings.state.isDarkMode} dialogs=${find.byType(Dialog).evaluate().length} '
          'alerts=${find.byType(AlertDialog).evaluate().length} snackbars=${find.byType(SnackBar).evaluate().length}');
    }

    await logState('$_phase/light');
    await _shot(tester, 'light');

    if (_phase == 'after') {
      // dark theme, same menu
      await _closeMenus(tester);
      settings.add(const UpdateThemeMode(ThemeMode.dark));
      await _pumpFor(tester, const Duration(seconds: 3));
      final again = await openMenu(chosen);
      _note('dark reopen submenu: $again');
      await logState('after/dark');
      await _shot(tester, 'dark');
      await _closeMenus(tester);
      settings.add(const UpdateThemeMode(ThemeMode.light));
      await _pumpFor(tester, const Duration(seconds: 3));

      // open all
      await openMenu(chosen);
      final before = tabs.state.tabs.length;
      final btn = find.text(_openAll);
      _note('tapping "$_openAll" found=${btn.evaluate().length} tabsBefore=$before');
      await tester.tap(btn.first);
      await _waitUntil(
        tester,
        () => tabs.state.tabs.length > before,
        timeout: const Duration(seconds: 60),
        throwOnTimeout: false,
      );
      final newTab = tabs.state.tabs.last;
      _note('new tab type=${newTab.runtimeType} title="${newTab.title}" '
          'current=${tabs.state.currentTabIndex}/${tabs.state.tabs.length}');
      if (newTab is TextBookTab) {
        await _waitUntil(
          tester,
          () => newTab.bloc.state is TextBookLoaded,
          throwOnTimeout: false,
        );
        await _pumpFor(tester, const Duration(seconds: 8));
        final s = newTab.bloc.state;
        _note('new tab book="${newTab.book.title}" index=${newTab.index} '
            'openCommentaryPane=${(newTab as dynamic).openCommentaryPane} tab.commentators=${newTab.commentators}');
        if (s is TextBookLoaded) {
          _note('new tab activeCommentators=${s.activeCommentators} '
              'showSplitView=${s.showSplitView} pageShape=${s.showPageShapeView}');
        }
      }
      final panelTexts = <String>{
        for (final e in find.byType(Text).evaluate())
          if (((e.widget as Text).data ?? '').contains(' על ') &&
              ((e.widget as Text).data ?? '').length < 60)
            (e.widget as Text).data!,
      };
      _note('visible short " על " texts after open-all: $panelTexts');
      if (newTab is TextBookTab && newTab.bloc.state is TextBookLoaded) {
        final active = (newTab.bloc.state as TextBookLoaded).activeCommentators;
        final rich = [
          for (final e in find.byType(RichText).evaluate())
            (e.widget as RichText).text.toPlainText(),
        ];
        final hits = <String, int>{
          for (final c in active)
            c: rich.where((t) => t.contains(c)).length,
        };
        _note('commentator names rendered on screen (RichText count): $hits');
        final views = find.byType(CombinedView).evaluate().length;
        _note('CombinedView count=$views');
        final heads = <String>[
          for (final t in rich)
            if (t.length < 80 && active.any((c) => t.contains(c))) t.trim(),
        ];
        _note('short RichTexts naming a commentator: ${heads.take(30).toList()}');
        final panels = find.byType(TabbedCommentaryPanel);
        for (final e in panels.evaluate()) {
          final w = e.widget as TabbedCommentaryPanel;
          final box = e.renderObject;
          final rect = box is RenderBox && box.hasSize && box.attached
              ? _r(box.localToGlobal(Offset.zero) & box.size)
              : '-';
          _note('TabbedCommentaryPanel isPaneOpen=${w.isPaneOpen} initialTab=${w.initialTabIndex} rect=$rect');
        }
        if (panels.evaluate().isNotEmpty) {
          final inPanel = [
            for (final e in find
                .descendant(of: panels.first, matching: find.byType(RichText))
                .evaluate())
              if (e.renderObject is RenderBox &&
                  (e.renderObject as RenderBox).hasSize)
                (e.widget as RichText).text.toPlainText().trim(),
          ].where((t) => _letters.hasMatch(t)).toList();
          _note('panel texts (first 25, truncated 60): ${[for (final t in inPanel.take(25)) t.length > 60 ? '${t.substring(0, 60)}…' : t]}');
        }
      }
      await _shot(tester, 'open_all');
    }

    await _closeMenus(tester);
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
