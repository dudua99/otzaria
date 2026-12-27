DONE

8227f real-app shots. Same machine/setup as prbody/8296s-shots (Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + bookworm sonames, clang-14), library v41 seforim.db, window 1280x800, DPR 1, light theme, LANG=he_IL.UTF-8, Hebrew nav rail in every shot.
BEFORE: 5d32e38bf (upstream/dev). AFTER: 3401851f8 (wip/fix-8227f) = the two branch commits on 5d32e38bf plus a dart-format change of calendar_date_picker_panel.dart that was removed from the final branch (44132a72a, same code otherwise).
Flow: close all tabs, openToolTabById('builtin.calendar') (today = 27.12.2026, Sunday), scroll the daf yomi button into view, shot; AFTER only: real xdotool click on 'פרשת השבוע: שמות', the Torah book opens, shot.
Result (widget tree): BEFORE dafYomi=[דף היומי: תמורה ז] parasha=[]; AFTER dafYomi=[דף היומי: תמורה ז] parasha=[פרשת השבוע: שמות]; click -> new tab 'שמות', book "שמות" lines=1251 index=2 currentTitle="פרק א", first line "(א) וְאֵ֗לֶּה שְׁמוֹת֙ בְּנֵ֣י יִשְׂרָאֵ" (Exodus 1:1 = start of parashat Shemot).
Pixel diff of the calendar shots: AE=74509 in 338x665+28+111 = the side panel only (the new button; the panel scrolls 40 px further to show it). No FLUTTER ERROR lines; no indexing toast.
The test process exits 79 after exit(0) in the harness, as in earlier runs.

## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
phase=before
[calendar] tabs=[לוח שנה] dafYomi=[דף היומי: תמורה ז] parasha=[]
[calendar] daf rect=Rect.fromLTRB(129.8, 756.0, 236.2, 776.0)
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
pre-shot before_calendar navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_calendar window=1280x800 view=1280x800 dpr=1.0
done
```
## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
phase=after
[calendar] tabs=[לוח שנה] dafYomi=[דף היומי: תמורה ז] parasha=[פרשת השבוע: שמות]
[calendar] daf rect=Rect.fromLTRB(129.8, 716.0, 236.2, 736.0)
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
pre-shot after_calendar navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_calendar window=1280x800 view=1280x800 dpr=1.0
[calendar] click parasha at Offset(183.0, 766.0)
[parasha] tabs=[לוח שנה, שמות] current=שמות
[parasha] book="שמות" lines=1251 index=2 visible=[2, 3, 4] currentTitle="פרק א" firstLine="(א) וְאֵ֗לֶּה שְׁמוֹת֙ בְּנֵ֣י יִשְׂרָאֵ"
[parasha] title texts=[שמות, , פרק א]
pre-shot after_parasha_opened navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_parasha_opened window=1280x800 view=1280x800 dpr=1.0
done
```
## watch.log
```
05:42:34 watching /tmp/w/s27_before
05:44:59 captured before_calendar wid=8388611 size=1280x800
05:44:59 finished
05:38:46 watching /tmp/w/s27_after
05:41:31 captured after_calendar wid=8388611 size=1280x800
05:41:46 captured after_parasha_opened wid=8388611 size=1280x800
05:41:46 finished
```
## PNGs (qa-shots/8227-real @ 5851ee559)
- after_calendar.png 1280x800
- after_parasha_opened.png 1280x800
- before_calendar.png 1280x800
- crop_calendar_before_after.png 812x260
