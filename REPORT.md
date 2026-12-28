DONE

8349s real-app shots for open PR #8349 (head b1c0f10ae: the id removed from the message and the tooltip). Same harness and flow as qa-shots/8333-real (shots_8333a_test.dart, renamed shots_8349s_test.dart, unchanged).
Ubuntu 24.04 native build, x86_64, 4 cpu; Flutter 3.50.1; WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh, release-URL fallback) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62) in /opt/wpe-sdk/lib; clang-14. Library v41 seforim.db (both part sha256 verified), no search index. Xvfb + openbox, window 1280x800, DPR 1, light theme, LANG=he_IL.UTF-8, Hebrew nav rail in every shot.
BEFORE: e34af2750 (merge-base of the PR = the base the PR was written on). AFTER: b1c0f10ae (the PR head itself).

Not as planned:
- run 1 of AFTER on a fresh data root showed the tour (tour visible: 1) and the 'אינדוקס ספרים' toast + a progress indicator; its PNGs were discarded. Run 2 (used) is clean: tour 0, progressIndicators=0, snackbars=0, dialogs=0; the indexing texts in the log are labels of the library settings page.
- every run (BEFORE on e34af2750 too) logs a framework semantics assertion during the first frames ('identical(childRenderObject, parentRenderObject)' in _SemanticsGeometry.computeChildGeometry, then 'node.built'), It is the same on the base, i.e. not from the PR; debug-only semantics, no effect on painting. flutter test then ends 'Some tests failed' (EXIT 79) only because the harness calls exit(0) after the last shot ('did not complete'); no test assertion failed.

## after log (run 2)
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
phase=after
attached after clear: 0 folders=0
deep link handled=true
[import] after first libraries=[ספרי מיר|mylib-mjq3k2a8|ok]
card title rect=Rect.fromLTRB(769.8, 531.0, 911.5, 555.0)
[import] after second libraries=[ספרי מיר|mylib-mjq3k2a8|ok]
[import] snackbar texts=[]
[import] texts with מזהה=[למסד הזה יש אותו מזהה כמו המסד "ספרי מיר" שכבר מצורף.
[import] close buttons=2
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
pre-shot after_import_message navRail he={ספרייה: 3, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
ready after_import_message window=1280x800 view=1280x800 dpr=1.0
[import] closed the message
attached after clear: 0 folders=0
[folder] libraries=[ספרי מיר|mylib-mjq3k2a8|ok, ספרים לא רשמיים|mylib-mjq3k2a8|duplicateSlug]
[folder] duplicate chips=1
[folder] chip tooltip=יש לו אותו מזהה כמו המסד "ספרי מיר", ולכן ספריו אינם מוצגים. אם אלה שתי ספריות שונות, צור לשנייה מזהה חדש בכלי שבנה אותה ובנה אותה מחדש
[folder] chip center=Offset(842.9, 746.5)
[folder] tooltip widgets with מזהה=[יש לו אותו מזהה כמו המסד "ספרי מיר", ולכן ספריו אינם מוצגים. אם אלה שתי ספריות שונות, צור לשנייה מזהה חדש בכלי שבנה אותה ובנה אותה מחדש]
[folder] tooltip overlay shown at=[Rect.fromLTRB(649.9, 660.5, 1035.9, 717.5)]
pre-shot after_duplicate_chip navRail he={ספרייה: 3, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
ready after_duplicate_chip window=1280x800 view=1280x800 dpr=1.0
attached after clear: 0 folders=0
done
```
## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
phase=before
attached after clear: 0 folders=0
deep link handled=true
[import] after first libraries=[ספרי מיר|mylib-mjq3k2a8|ok]
card title rect=Rect.fromLTRB(769.8, 531.0, 911.5, 555.0)
[import] after second libraries=[ספרי מיר|mylib-mjq3k2a8|ok]
[import] snackbar texts=[]
[import] texts with מזהה=[מסד עם אותו מזהה כבר מצורף לספרייה @Rect.fromLTRB(472.3, 702.0, 779.7, 728.0)]
[import] close buttons=1
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
pre-shot before_import_message navRail he={ספרייה: 3, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
ready before_import_message window=1280x800 view=1280x800 dpr=1.0
attached after clear: 0 folders=0
[folder] libraries=[ספרי מיר|mylib-mjq3k2a8|ok, ספרים לא רשמיים|mylib-mjq3k2a8|duplicateSlug]
[folder] duplicate chips=1
[folder] chip tooltip=null
[folder] chip center=Offset(842.9, 746.5)
[folder] tooltip widgets with מזהה=[]
[folder] tooltip overlay shown at=[]
pre-shot before_duplicate_chip navRail he={ספרייה: 3, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
ready before_duplicate_chip window=1280x800 view=1280x800 dpr=1.0
attached after clear: 0 folders=0
done
```
## PNGs
- after_duplicate_chip.png 1280x800
- after_import_message.png 1280x800
- before_duplicate_chip.png 1280x800
- before_import_message.png 1280x800
- crop_duplicate_chip_before_after.png 560x320
- crop_import_message_before_after.png 900x440
Diff boxes (fuzz 8%): import_message 500x120+390+616, duplicate_chip 407x71+639+655. Crops: 900x220+190+570 and 560x160+563+610, before on top, after below.

Harness: shots_8349s_test.dart on qa-shots/8333b-real (local only, never in the app branch).
