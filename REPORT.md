DONE

8373s real-app shots, English UI (settings language en), for fix/english-save-for-later-8373 @ 5a886b3e1.
Ubuntu 24.04 native build, x86_64, 4 cpu; Flutter 3.50.1; WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 in /opt/wpe-sdk/lib; clang-14. Library v41 seforim.db (sha256 verified), no search index. Xvfb + openbox, window 1280x800, DPR 1, light theme. LANG=he_IL.UTF-8 on the machine, app language set to English in the harness (UpdateSettingsLanguageCode('en')); the nav rail is English in every shot (englishUi=true).
BEFORE: 68c5cad04 (upstream/dev = the branch base). AFTER: 5a886b3e1 (branch head).
Flow: (1) showAppReportDialog from the main window, online; (2) the same with offline mode ON (UpdateOfflineMode(true)); (3) book 6037 'ריבב״ן על שקלים' (source ToratEmetToOtzaria -> target Otzaria) opened by the app's deep link otzaria://open/book/6037?index=3, then ErrorReportHelper.showErrorReportDialog for line 3 with no selected text, the same call the report shortcut makes, offline mode still ON. keyQueueErrorReportsWhenOffline=true (default).

Not as planned: the first BEFORE/AFTER pair had a different screen behind the dialog (the first run had no restored tab); both phases were run again and the second pair is used (both with the restored book tab behind). flutter test ends 'did not complete' only because the harness calls exit(0) after the last shot. No FLUTTER ERROR / EXCEPTION lines in the runs used. The app-report shots differ over the whole dialog by sub-pixel text shifts, so the crops are of the button row only.

## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=en offline=false queueWhenOffline=true
phase=after
dialog-rect keys: send/queue logged with @rect
home texts=[ריבב״ן על שקלים, Library, Find, Learn, Search, Tools, Extensions, Settings, …, פרק א, משנה א, רבנו יהודה הרופא למשפחת ענוים]
[online] dialogs=1 queue="Save for later @Rect.fromLTRB(729.1, 692.0, 867.3, 724.0)" send="Send @Rect.fromLTRB(875.3, 692.0, 976.0, 724.0)"
[online] texts=[Report a software problem, An accurate description makes the problem easier to find and fix., This form is for the app and its built-in tools (such as the calendar and gematria). Plugins are installed separately and made by others — report a plugin problem to its developer, through the plugin itself., Bug, Crash, Performance, Suggestion, Describe the problem in one sentence, What did you expect, and what happened instead?, What did you do before the problem appeared?, name@example.com, Paste or click to choose an image, Up to 10 MiB per file and 20 MiB for all attachments together., Paste image from clipboard, Take screenshot, Record screen (GIF), Include program and system
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
pre-shot after_app_report_online navRail he={ספרייה: 0, איתור: 0, עיון: 0, חיפוש: 0, כלים: 0, הגדרות: 0} en={Library: 1, Find: 1, Learn: 1, Search: 1, Tools: 1, Settings: 1} englishUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready after_app_report_online window=1280x800 view=1280x800 dpr=1.0
app report open after close: 0
[offline] offline=true
[offline] dialogs=1 queue="" send="Save for later @Rect.fromLTRB(819.8, 692.0, 976.0, 724.0)"
[offline] texts=[Report a software problem, An accurate description makes the problem easier to find and fix., This form is for the app and its built-in tools (such as the calendar and gematria). Plugins are installed separately and made by others — report a plugin problem to its developer, through the plugin itself., Bug, Crash, Performance, Suggestion, Describe the problem in one sentence, What did you expect, and what happened instead?, What did you do before the problem appeared?, name@example.com, Paste or click to choose an image, Up to 10 MiB per file and 20 MiB for all attachments together., Paste image from clipboard, Take screenshot, Record screen (GIF), Include program and syste
pre-shot after_app_report_offline navRail he={ספרייה: 0, איתור: 0, עיון: 0, חיפוש: 0, כלים: 0, הגדרות: 0} en={Library: 1, Find: 1, Learn: 1, Search: 1, Tools: 1, Settings: 1} englishUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready after_app_report_offline window=1280x800 view=1280x800 dpr=1.0
app report open after close: 0
[book] deep link handled=true
[book] title=ריבב״ן על שקלים lines=230
[book] buttons=[Discard draft @Rect.fromLTRB(398.0, 692.0, 485.7, 712.0), Save draft and leave @Rect.fromLTRB(529.7, 692.0, 667.8, 712.0), Save for later sending to Otzaria @Rect.fromLTRB(741.8, 692.0, 960.0, 712.0)]
[book] dialogs=1
pre-shot after_book_report_offline navRail he={ספרייה: 0, איתור: 0, עיון: 0, חיפוש: 0, כלים: 0, הגדרות: 0} en={Library: 1, Find: 1, Learn: 1, Search: 1, Tools: 1, Settings: 1} englishUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready after_book_report_offline window=1280x800 view=1280x800 dpr=1.0
done
```
## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=en offline=false queueWhenOffline=true
phase=before
dialog-rect keys: send/queue logged with @rect
home texts=[ריבב״ן על שקלים, Library, Find, Learn, Search, Tools, Extensions, Settings, …, פרק א, משנה א, רבנו יהודה הרופא למשפחת ענוים]
[online] dialogs=1 queue="Queue report @Rect.fromLTRB(729.4, 692.0, 867.3, 724.0)" send="Send @Rect.fromLTRB(875.3, 692.0, 976.0, 724.0)"
[online] texts=[Report a software problem, An accurate description makes the problem easier to find and fix., This form is for the app and its built-in tools (such as the calendar and gematria). Plugins are installed separately and made by others — report a plugin problem to its developer, through the plugin itself., Bug, Crash, Performance, Suggestion, Describe the problem in one sentence, What did you expect, and what happened instead?, What did you do before the problem appeared?, name@example.com, Paste or click to choose an image, Up to 10 MiB per file and 20 MiB for all attachments together., Paste image from clipboard, Take screenshot, Record screen (GIF), Include program and system
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
pre-shot before_app_report_online navRail he={ספרייה: 0, איתור: 0, עיון: 0, חיפוש: 0, כלים: 0, הגדרות: 0} en={Library: 1, Find: 1, Learn: 1, Search: 1, Tools: 1, Settings: 1} englishUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready before_app_report_online window=1280x800 view=1280x800 dpr=1.0
app report open after close: 0
[offline] offline=true
[offline] dialogs=1 queue="" send="Queue report @Rect.fromLTRB(820.1, 692.0, 976.0, 724.0)"
[offline] texts=[Report a software problem, An accurate description makes the problem easier to find and fix., This form is for the app and its built-in tools (such as the calendar and gematria). Plugins are installed separately and made by others — report a plugin problem to its developer, through the plugin itself., Bug, Crash, Performance, Suggestion, Describe the problem in one sentence, What did you expect, and what happened instead?, What did you do before the problem appeared?, name@example.com, Paste or click to choose an image, Up to 10 MiB per file and 20 MiB for all attachments together., Paste image from clipboard, Take screenshot, Record screen (GIF), Include program and syste
pre-shot before_app_report_offline navRail he={ספרייה: 0, איתור: 0, עיון: 0, חיפוש: 0, כלים: 0, הגדרות: 0} en={Library: 1, Find: 1, Learn: 1, Search: 1, Tools: 1, Settings: 1} englishUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready before_app_report_offline window=1280x800 view=1280x800 dpr=1.0
app report open after close: 0
[book] deep link handled=true
[book] title=ריבב״ן על שקלים lines=230
[book] buttons=[Discard draft @Rect.fromLTRB(495.8, 692.0, 583.5, 712.0), Save draft and leave @Rect.fromLTRB(627.5, 692.0, 765.6, 712.0), Queue for Otzaria @Rect.fromLTRB(839.6, 692.0, 960.0, 712.0)]
[book] dialogs=1
pre-shot before_book_report_offline navRail he={ספרייה: 0, איתור: 0, עיון: 0, חיפוש: 0, כלים: 0, הגדרות: 0} en={Library: 1, Find: 1, Learn: 1, Search: 1, Tools: 1, Settings: 1} englishUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=1
ready before_book_report_offline window=1280x800 view=1280x800 dpr=1.0
done
```
## PNGs
- after_app_report_offline.png 1280x800
- after_app_report_online.png 1280x800
- after_book_report_offline.png 1280x800
- before_app_report_offline.png 1280x800
- before_app_report_online.png 1280x800
- before_book_report_offline.png 1280x800
- crop_app_report_offline_before_after.png 640x160
- crop_app_report_online_before_after.png 640x160
- crop_book_report_offline_before_after.png 720x260
Crops: app report 640x80+380+668, book report 720x130+276+600; before on top, after below.

Harness: shots_8373_test.dart on qa-shots/8373-real (local only, never in the app branch).
