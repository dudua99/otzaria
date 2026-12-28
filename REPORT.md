DONE

re8299 real-app shots. Ubuntu 24.04 native, x86_64, 4 cpu; Flutter 3.50.1; WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 in /opt/wpe-sdk/lib; clang-14. Library v44-20261218123905 seforim.db (part sha256 896855774120… / dfbd9a0eb8be…, archive 13ba97ef9317…, all = manifest), no search index. Xvfb + openbox, window 1280x800, DPR 1, light, LANG=he_IL.UTF-8, app language he.
BEFORE 6e2933a3e (upstream/dev), AFTER 924d221ca (wip/re-8299). Flow: open SidePanel.library, enterText into the panel field: 'פלא', then 'משנה'. Row texts logged top to bottom (y:text).

## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
phase=before theme=light LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
library panel shown=1
[pele] fields=1
[pele] query="פלא" rows (y:text, top to bottom):
  215:ספר הפלאה
  235:הלכה, משנה תורה
  271:ספר הפלאה
  291:הלכה, משנה תורה, מפרשים, אור שמח
  327:ספר הפלאה
  347:הלכה, משנה תורה, מפרשים, בן אריה
  383:ספר הפלאה
  403:הלכה, משנה תורה, מפרשים, ברכת אברהם
  439:ספר הפלאה
  459:הלכה, משנה תורה, מפרשים, הגהות מהר״ם פדווא
  495:ספר הפלאה
  515:הלכה, משנה תורה, מפרשים, השגות הראב״ד
  551:ספר הפלאה
  571:הלכה, משנה תורה, מפרשים, חידושים ומקורים מבעל מנחת חינוך
  607:ספר הפלאה
  627:הלכה, משנה תורה, מפרשים, חידושים מהגאון בעל מחנה אפרים
  663:ספר הפלאה
  683:הלכה, משנה תורה, מפרשים, חשק שלמה
  719:ספר הפלאה
  739:הלכה, משנה תורה, מפרשים, יד איתן
  775:ספר הפלאה
  795:הלכה, משנה תורה, מפרשים, יד דוד
pre-shot before_pele navRail he={ספרייה: 2, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} englishUi=false indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
ready before_pele window=1280x800 view=1280x800 dpr=1.0
[mishna] fields=1
[mishna] query="משנה" rows (y:text, top to bottom):
  219:משנה
  263:כסף משנה
  283:הלכה, משנה תורה, מפרשים
  319:לחם משנה
  339:הלכה, משנה תורה, מפרשים
  375:סדר משנה
  395:הלכה, משנה תורה, מפרשים
  431:משנה תורה
  451:הלכה
  487:מגיד משנה
  507:הלכה, משנה תורה, מפרשים
  543:משנה למלך
  563:הלכה, משנה תורה, מפרשים
  599:משנה ברורה
  619:הלכה, שולחן ערוך, מפרשים
  655:משנה הלכות
  675:שו״ת, מחברי זמננו
  711:יש סדר למשנה
  731:משנה, אחרונים
  767:משנה פאה
  787:משנה
  787:, 
  787:סדר זרעים
pre-shot before_mishna navRail he={ספרייה: 2, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} englishUi=false indexingTexts=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progressIndicators=1 snackbars=0 dialogs=0
ready before_mishna window=1280x800 view=1280x800 dpr=1.0
done
16:17:09 watching /tmp/shots_before_light
16:20:40 captured before_pele wid=8388611 size=1280x800
16:20:47 captured before_mishna wid=8388611 size=1280x800
16:20:48 finished
```
## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
phase=after theme=light LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
library panel shown=1
[pele] fields=1
[pele] query="פלא" rows (y:text, top to bottom):
  215:פלא יועץ
  235:רבי אליעזר פאפו
  251:ספרי מוסר
  251:, 
  251:אחרונים
  287:הפלאה שבערכין
  307:רבי חיים רבינוביץ
  323:תלמוד בבלי
  323:, 
  323:אחרונים
  359:הפלאה על כתובות
  379:רבי פנחס הלוי איש הורוויץ
  395:תלמוד בבלי
  395:, 
  395:אחרונים
  431:פירוש הפלאה על הגדה של פסח
  451:רבי פנחס הלוי איש הורוויץ
  467:סדר התפילה
  467:, 
  467:הגדה
  467:, 
  467:מפרשים
  503:הפלאה שבערכין על ספר הערוך
  523:רבי ישעיה פיק ברלין
  539:ספרות עזר
  539:, 
  539:מילונים
  575:הפלאה - קונטרס אחרון (הלכות כתובות)
  595:רבי פנחס הלוי איש הורוויץ
  611:הלכה
  611:, 
  611:שולחן ערוך
  611:, 
  611:מפרשים
  647:לב חיים פלג'י חלק ב
  667:רבי חיים ב"ר יעקב פלאג'י [החבי"ף]
  683:שו״ת
  683:, 
  683:אחרונים
  719:ביאור הרד"ל על פרקי דרבי אליעזר
  739:רבי דוד לוריא
  755:מדרש
  755:, 
  755:אגדה
  755:, 
  755:פרקי דרבי אליעזר
  755:, 
  755:מפרשים
  791:פר אחד על פרקי דרבי אליעזר
pre-shot after_pele navRail he={ספרייה: 2, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} englishUi=false indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_pele window=1280x800 view=1280x800 dpr=1.0
[mishna] fields=1
[mishna] query="משנה" rows (y:text, top to bottom):
  219:משנה
  263:כסף משנה
  283:הלכה, משנה תורה, מפרשים
  319:לחם משנה
  339:הלכה, משנה תורה, מפרשים
  375:סדר משנה
  395:הלכה, משנה תורה, מפרשים
  431:משנה תורה
  451:הלכה
  487:מגיד משנה
  507:הלכה, משנה תורה, מפרשים
  543:משנה למלך
  563:הלכה, משנה תורה, מפרשים
  599:משנה ברורה
  619:הלכה, שולחן ערוך, מפרשים
  655:משנה הלכות
  675:שו״ת, מחברי זמננו
  711:משנה פאה
  731:משנה
  731:, 
  731:סדר זרעים
  767:משנה חלה
  787:משנה
  787:, 
  787:סדר זרעים
pre-shot after_mishna navRail he={ספרייה: 2, איתור: 1, עיון: 2, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} englishUi=false indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_mishna window=1280x800 view=1280x800 dpr=1.0
done
16:24:24 watching /tmp/shots_after_light
16:26:15 captured after_pele wid=8388611 size=1280x800
16:26:21 captured after_mishna wid=8388611 size=1280x800
16:26:22 finished
```
## PNGs
- light_after_mishna.png 1280x800
- light_after_pele.png 1280x800
- light_before_mishna.png 1280x800
- light_before_pele.png 1280x800
- sbs_mishna_before_after.png 1280x400
- sbs_pele_before_after.png 1280x400

flutter test ends 'did not complete' only because the harness calls exit(0) after the last shot. 0 FLUTTER ERROR lines.
