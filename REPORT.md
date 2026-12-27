DONE

8333a real-app shots. Ubuntu 24.04 native build, x86_64, 4 cpu; Flutter 3.50.1; WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 in /opt/wpe-sdk/lib; clang-14. Library v41 seforim.db (sha256 verified), no search index. Xvfb + openbox, window 1280x800, DPR 1, light theme, LANG=he_IL.UTF-8, Hebrew nav rail in every shot.
BEFORE: e34af2750 (upstream/dev). AFTER: aca90987c (wip/fix-8333a = the branch commits on e34af2750; same code as the final branch).
Flow: two personal databases made from the test fixture (test/helpers/seforim_fixture_db.dart) with the same schema_meta.library_id 'mylib-mjq3k2a8' and library_name 'ספרי מיר' / 'ספרים לא רשמיים'. Settings opened by the app's own deep link otzaria://open/settings/library/attached-databases. (1) import 'ספרי מיר', then import 'ספרים לא רשמיים' -> shot of the message. (2) remove all, add a folder with both -> the second is 'מזהה כפול'; real xdotool hover on the chip -> shot.
Indexing texts in the log are the labels of the library settings page (not a toast); no FLUTTER ERROR lines in the runs used.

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
## after log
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
[import] texts with מזהה=[למסד הזה יש אותו מזהה (mylib-mjq3k2a8) כמו המסד "ספרי מיר" שכבר מצורף.
אם אלה שתי ספריות שונות, צור לשנייה מזהה חדש בכלי שבנה אותה ובנה אותה מחדש. @Rect.fromLTRB(438.0, 624.0, 846.0, 728.0)]
[import] close buttons=2
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
pre-shot after_import_message navRail he={ספרייה: 3, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
ready after_import_message window=1280x800 view=1280x800 dpr=1.0
[import] closed the message
attached after clear: 0 folders=0
[folder] libraries=[ספרי מיר|mylib-mjq3k2a8|ok, ספרים לא רשמיים|mylib-mjq3k2a8|duplicateSlug]
[folder] duplicate chips=1
[folder] chip tooltip=יש לו אותו מזהה (mylib-mjq3k2a8) כמו המסד "ספרי מיר", ולכן ספריו אינם מוצגים. אם אלה שתי ספריות שונות, צור לשנייה מזהה חדש בכלי שבנה אותה ובנה אותה מחדש
[folder] chip center=Offset(842.9, 746.5)
[folder] tooltip widgets with מזהה=[יש לו אותו מזהה (mylib-mjq3k2a8) כמו המסד "ספרי מיר", ולכן ספריו אינם מוצגים. אם אלה שתי ספריות שונות, צור לשנייה מזהה חדש בכלי שבנה אותה ובנה אותה מחדש]
[folder] tooltip overlay shown at=[Rect.fromLTRB(649.9, 660.5, 1035.9, 717.5)]
pre-shot after_duplicate_chip navRail he={ספרייה: 3, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[אינדוקס ספרי PDF, משאבי אינדוקס, מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס] progressIndicators=0 snackbars=0 dialogs=0
ready after_duplicate_chip window=1280x800 view=1280x800 dpr=1.0
attached after clear: 0 folders=0
done
```
## watch.log
```
13:31:38 watching /tmp/env/s_before
13:32:34 captured before_import_message wid=8388611 size=1280x800
13:33:00 captured before_duplicate_chip wid=8388611 size=1280x800
13:33:03 finished
13:24:26 watching /tmp/env/s_after
13:25:24 captured after_import_message wid=8388611 size=1280x800
13:25:50 captured after_duplicate_chip wid=8388611 size=1280x800
13:25:52 finished
```
## PNGs
- after_duplicate_chip.png 1280x800
- after_import_message.png 1280x800
- before_duplicate_chip.png 1280x800
- before_import_message.png 1280x800
- crop_duplicate_chip_before_after.png 560x320
- crop_import_message_before_after.png 900x440
Diff boxes (threshold 8%): import_message 500x120+390+616, duplicate_chip 407x71+639+655.

Harness: shots_8333a_test.dart (local only, never in the app branch).
