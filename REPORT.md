DONE

#8225 real-app shots. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu; Flutter 3.50.1; rustc 1.101.0 (4fe83d837 2026-12-22); WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh, sha256 verified) + lunar libicu72 72.1-3ubuntu2 / libavif15 0.11.1-1ubuntu2 / libdav1d6 1.0.0-2 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; clang-14; CMakeCache install prefix set to build/linux/x64/debug/bundle.
BEFORE: 8e3de824c (upstream/dev). AFTER: 5978aae2f = cherry-pick of ec9929f3e + 24528d607 (fix/pdf-outline-collapse-all-8225) onto the same dev, local only, clean.
Library: v44-20261218123905 seforim.db only (part sha256 896855774120baf6... / dfbd9a0eb8bec6d4... verified against seforim-schema7.db.zst.manifest.json); no search index, auto index update off in the harness. Window 1280x800, DPR 1, light theme. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular". LANG=he_IL.UTF-8; navigation rail Hebrew in every phase.

PDF: the library has no PDF here, so a test PDF with a nested outline was generated (my own content, reportlab, script below): 18 pages, outline 3 levels: 3 roots (מסכת ראשונה/שנייה/שלישית) x 3 chapters (פרק א-ג) x 2 leaves (משנה א-ב). sha256 c083ffc0ecefe762f4b8f41e613fbd99a10b9815c47951de5da72884a20d7b38. Opened as PdfBookTab(PdfBook(title: 'בדיקת תוכן עניינים מקונן', path), pageNumber: 1, openLeftPane: true); the navigation tab of the left pane (OutlineView) shows by default.
Flow AFTER: shot of the pane; real mouse hover (xdotool) on the button -> tooltip; real click -> collapsed, hover again -> tooltip 'הרחב הכל', shot; real click -> expanded, shot (mouse moved away).

Did not go as planned: the first BEFORE run was the first app start on this data root (tour shown, 'אינדוקס ספרים' toast). It was repeated; only the second BEFORE run is used (tour 0, no indexing text). AFTER ran once.

## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
phase=before
tab open: title="בדיקת תוכן עניינים מקונן" showLeftPane=true outline roots=[מסכת ראשונה, מסכת שנייה, מסכת שלישית] outlineViews=1
[before_outline] outlineRect=Rect.fromLTRB(905.0, 140.0, 1205.0, 800.0) collapseAllButtons=0 headerTooltips=[] visibleTexts(14)=[חיפוש סימניה..., בדיקת תוכן עניינים מקונן, מסכת ראשונה, פרק א, משנה א, משנה ב, פרק ב, פרק ג, מסכת שנייה, פרק א, פרק ב, פרק ג, מסכת שלישית, פרק א] tooltipOverlayKollapse=0 tooltipOverlayExpand=0
pre-shot before_outline navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_outline window=1280x800 view=1280x800 dpr=1.0
done
10:06:39 watching /tmp/shots_before
10:07:19 captured before_outline wid=8388611 size=1280x800
10:07:19 finished
```

## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
phase=after
tab open: title="בדיקת תוכן עניינים מקונן" showLeftPane=true outline roots=[מסכת ראשונה, מסכת שנייה, מסכת שלישית] outlineViews=1
[after_outline] outlineRect=Rect.fromLTRB(905.0, 140.0, 1205.0, 800.0) collapseAllButtons=1 isCollapsed=false rect=Rect.fromLTRB(931.0, 216.0, 963.0, 248.0) headerTooltips=[] visibleTexts(14)=[חיפוש סימניה..., בדיקת תוכן עניינים מקונן, מסכת ראשונה, פרק א, משנה א, משנה ב, פרק ב, פרק ג, מסכת שנייה, פרק א, פרק ב, פרק ג, מסכת שלישית, פרק א] tooltipOverlayKollapse=0 tooltipOverlayExpand=0
pre-shot after_outline navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_outline window=1280x800 view=1280x800 dpr=1.0
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
[after_tooltip] outlineRect=Rect.fromLTRB(905.0, 140.0, 1205.0, 800.0) collapseAllButtons=1 isCollapsed=false rect=Rect.fromLTRB(931.0, 216.0, 963.0, 248.0) headerTooltips=[] visibleTexts(14)=[חיפוש סימניה..., בדיקת תוכן עניינים מקונן, מסכת ראשונה, פרק א, משנה א, משנה ב, פרק ב, פרק ג, מסכת שנייה, פרק א, פרק ב, פרק ג, מסכת שלישית, פרק א] tooltipOverlayKollapse=1 tooltipOverlayExpand=0
pre-shot after_tooltip navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_tooltip window=1280x800 view=1280x800 dpr=1.0
[after_collapsed] outlineRect=Rect.fromLTRB(905.0, 140.0, 1205.0, 800.0) collapseAllButtons=1 isCollapsed=true rect=Rect.fromLTRB(931.0, 216.0, 963.0, 248.0) headerTooltips=[] visibleTexts(5)=[חיפוש סימניה..., בדיקת תוכן עניינים מקונן, מסכת ראשונה, מסכת שנייה, מסכת שלישית] tooltipOverlayKollapse=0 tooltipOverlayExpand=0
[after_collapsed_tooltip] outlineRect=Rect.fromLTRB(905.0, 140.0, 1205.0, 800.0) collapseAllButtons=1 isCollapsed=true rect=Rect.fromLTRB(931.0, 216.0, 963.0, 248.0) headerTooltips=[] visibleTexts(5)=[חיפוש סימניה..., בדיקת תוכן עניינים מקונן, מסכת ראשונה, מסכת שנייה, מסכת שלישית] tooltipOverlayKollapse=0 tooltipOverlayExpand=1
pre-shot after_collapsed navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_collapsed window=1280x800 view=1280x800 dpr=1.0
[after_expanded] outlineRect=Rect.fromLTRB(905.0, 140.0, 1205.0, 800.0) collapseAllButtons=1 isCollapsed=false rect=Rect.fromLTRB(931.0, 216.0, 963.0, 248.0) headerTooltips=[] visibleTexts(14)=[חיפוש סימניה..., בדיקת תוכן עניינים מקונן, מסכת ראשונה, פרק א, משנה א, משנה ב, פרק ב, משנה א, משנה ב, פרק ג, משנה א, משנה ב, מסכת שנייה, פרק א] tooltipOverlayKollapse=0 tooltipOverlayExpand=0
pre-shot after_expanded navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_expanded window=1280x800 view=1280x800 dpr=1.0
done
10:08:42 watching /tmp/shots_after
10:10:33 captured after_outline wid=8388611 size=1280x800
10:10:36 captured after_tooltip wid=8388611 size=1280x800
10:10:43 captured after_collapsed wid=8388611 size=1280x800
10:10:47 captured after_expanded wid=8388611 size=1280x800
10:10:47 finished
```

FLUTTER ERROR lines: before=0 after=0

## PNGs (qa-shots/8225-real @ 6b5fc8c83)
after_collapsed.png 1280x800
after_expanded.png 1280x800
after_outline.png 1280x800
after_tooltip.png 1280x800
before_outline.png 1280x800
outline_header_before_after.png 1080x320
outline_header_before_after.png = crop 360x320+870+130 of before_outline | after_outline | after_collapsed, left to right.

Harness: shots_8225_test.dart and mkpdf.py in this branch (local only, never committed to the app).
