DONE

#8158 real-app shots. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu; Flutter 3.50.1; rustc 1.97.0 (2d8144b78 2026-07-07); WPE 2.48.7 (api.github.com 403 → release-URL fallback, sha256 verified) + lunar icu72/avif15/dav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; clang-14; CMakeCache install prefix set to build/linux/x64/debug/bundle.
BEFORE: 4d8293300 (upstream/dev). AFTER: 78352430b (fix/notes-export-multi-book-8158 head; its parent a97004cc7 only adds tests).
Library v41-20261126162443 (DB only, sha256 of parts and archive verified; no index). Window 1280x800, DPR 1, light theme. Font: NotoSansHebrew-Regular.ttf. LANG=he_IL.UTF-8; navigation rail Hebrew in every phase.
Flow: 7 notes seeded once with PersonalNotesRepository.addNote (בראשית 3, שמות 2, תהילים 1, משלי 1); notes tool opened with openToolTabById('builtin.notes'); the screen's own "ייצוא לוורד" button (found by tooltip) opens PersonalNotesExportDialog; tap "לפי ספר".
BEFORE was run twice: in the first run the app started indexing before the harness turned auto-index off (indexing toast on screen), so its PNGs were discarded; the second BEFORE run and the AFTER run had no indexing text/progress at shot time. No FLUTTER ERROR lines.

## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
notes already seeded (בראשית has 3)
  stored "בראשית": 3
  stored "שמות": 2
  stored "תהילים": 1
  stored "משלי": 1
notes screen navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
word export button found=1
opened dialog=1 dropdowns=0 fields=[] buttons=[ביטול:enabled, ייצא:enabled] counts=[] tiles=[]
byBook dialog=1 dropdowns=1 fields=[] buttons=[ביטול:enabled, ייצא:enabled] counts=[] tiles=[]
phase=before
pre-shot bybook navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready bybook window=1280x800 view=1280x800 dpr=1.0
dropdown open entries [בראשית=2, שמות=2, תהילים=2, משלי=2]
pre-shot bybook_open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready bybook_open window=1280x800 view=1280x800 dpr=1.0
done
08:34:46 watching /tmp/sh/shots_before
08:35:34 captured bybook wid=8388611 size=1280x800
08:35:37 captured bybook_open wid=8388611 size=1280x800
08:35:38 finished
```

## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
tabs at start: 0
notes already seeded (בראשית has 3)
  stored "בראשית": 3
  stored "שמות": 2
  stored "תהילים": 1
  stored "משלי": 1
notes screen navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
word export button found=1
opened dialog=1 dropdowns=0 fields=[] buttons=[ביטול:enabled, ייצא:enabled] counts=[] tiles=[]
byBook dialog=1 dropdowns=0 fields=[חיפוש ספרים=""] buttons=[בחר הכל:enabled, נקה הכל:disabled, ביטול:enabled, ייצא:disabled] counts=[0 נבחרו] tiles=[בראשית|3 הערות|-, משלי|הערה אחת|-, שמות|2 הערות|-, תהילים|הערה אחת|-]
phase=after
two checked dialog=1 dropdowns=0 fields=[חיפוש ספרים=""] buttons=[בחר הכל:enabled, נקה הכל:enabled, ביטול:enabled, ייצא:enabled] counts=[2 נבחרו] tiles=[בראשית|3 הערות|V, משלי|הערה אחת|-, שמות|2 הערות|-, תהילים|הערה אחת|V]
pre-shot bybook navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready bybook window=1280x800 view=1280x800 dpr=1.0
search "שמ" dialog=1 dropdowns=0 fields=[חיפוש ספרים="שמ"] buttons=[בחר את המוצגים:enabled, נקה הכל:disabled, ביטול:enabled, ייצא:enabled] counts=[2 נבחרו] tiles=[שמות|2 הערות|-]
pre-shot bybook_search navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready bybook_search window=1280x800 view=1280x800 dpr=1.0
manual dialog=1 dropdowns=0 fields=[חיפוש הערות=""] buttons=[בחר הכל:enabled, נקה הכל:disabled, ביטול:enabled, ייצא:disabled] counts=[0 נבחרו] tiles=[בראשית — פרק א|בריאת העולם — הערה על הפסוק הראשון|-, בראשית — (ח) ויקרא אלהים לרקיע שמים|ויהי ערב ויהי בוקר|-, בראשית — (ו) ואד יעלה מן הארץ|הערה על שבת בראשית|-, משלי — (א) שלמה בן דוד מלך|משלי שלמה|-]
pre-shot manual navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready manual window=1280x800 view=1280x800 dpr=1.0
done
08:35:44 watching /tmp/sh/shots_after
08:38:08 captured bybook wid=8388611 size=1280x800
08:38:10 captured bybook_search wid=8388611 size=1280x800
08:38:13 captured manual wid=8388611 size=1280x800
08:38:14 finished
```

## PNGs (qa-shots/8158-real @ abb6b31cb)
8158_after_before.png 2560x800
after_bybook.png 1280x800
after_bybook_search.png 1280x800
after_manual.png 1280x800
before_bybook.png 1280x800
before_bybook_open.png 1280x800

8158_after_before.png = after_bybook | before_bybook side by side.
before_bybook_open = the old single-book dropdown opened.
Image differences (compare -metric AE): before_bybook vs after_bybook 267163; after_bybook vs after_bybook_search 13998.
