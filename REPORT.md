DONE
Environment: Ubuntu 24.04.5 native, x86_64, 4 cpu, 15 GB; Flutter 3.50.1; clang-14; WPE 2.48.7 + bookworm sonames via tool/perf_probe/setup_linux_probe_env.sh (perf/action-probe-btn); library v44-20261218123905 seforim.db (archive sha256 13ba97ef… verified by fetch_real_library.sh), no prebuilt index (first BEFORE start indexed for ~3 min; that run was discarded; later runs: autoIndex off, no indexing text). Xvfb 1920x1080, openbox, LANG=he_IL.UTF-8, NotoSansHebrew-Regular. Debug build, DPR 1, light theme.
BEFORE: upstream/dev 8a2758fb26069fe5b9ea7bc3ac09d6bc4ae86436. AFTER: local cherry-pick of 2f553ff46..5ce5ea96a (10 commits) onto it -> 8c08a3dc2 (never pushed).
Harness: shots_re8307_test.dart = shots_8234_test.dart from prbody/8234-shots with a shorter sweep (wide 304/336, narrow 240/256/272/288).
Runs: before (wide), before_n (NARROW, SHOT_W=264), after, after_n. Each test process exits 79 after exit(0) as in earlier runs.

## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he textScale=1.0
tabs at start: 0
phase=before
[before] pdf open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
history previous={back: [{page: 3, dx: -8.0, dy: -8.0, zoom: 2.475152067285337}, {page: 5, dx: -8.0, dy: -8.0, zoom: 2.475152067285337}, {page: 7, dx: -8.0, dy: -8.0, zoom: 2.475152067285337}], forward: []} page=9 forward=null
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1600 Height: 1000 
window origin x=0 y=0
[before/bar] pdfScreens=1 paneWidth=1525.0 back=1 backRect=Rect.fromLTRB(1425.0, 48.0, 1469.0, 88.0) chevron=0 forwardVisible=0
pre-shot bar navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready bar window=1600x1000 view=1600x1000 dpr=1.0
[before/menu] no arrow on the back button
[before/split] shown=true currentTab=CombinedTab pdfScreens=1
[before/split] same tab object=true
history previous={back: [{page: 3, dx: -8.0, dy: -8.0, zoom: 1.208947374569639}, {page: 5, dx: -8.0, dy: -8.0, zoom: 1.208947374569639}, {page: 7, dx: -8.0, dy: -8.0, zoom: 1.208947374569639}], forward: []} page=9 forward=null
[before/split] after back click: page=7 forward=9
[before/sweep] paneWidth:forwardVisible [305:1, 334:1]
[before] split navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[before/split320] pdfScreens=1 paneWidth=321.0 back=1 backRect=Rect.fromLTRB(193.0, 52.0, 237.0, 92.0) chevron=0 forwardVisible=1
pre-shot split320 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready split320 window=1600x1000 view=1600x1000 dpr=1.0
[before/split320] more buttons=1 pane=321.0
[before/split320] menu forward entries=[]
pre-shot split320_more navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready split320_more window=1600x1000 view=1600x1000 dpr=1.0
done
11:09:09 watching /root/work/shots_before
11:09:58 captured bar wid=8388611 size=1600x1000
11:10:53 captured split320 wid=8388611 size=1600x1000
11:10:57 captured split320_more wid=8388611 size=1600x1000
11:10:59 finished
```

## before_n log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he textScale=1.0
tabs at start: 0
phase=before_n
[before_n/split] shown=true currentTab=CombinedTab pdfScreens=1
[before_n/split] same tab object=true
history previous={back: [{page: 3, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}, {page: 5, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}, {page: 7, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}], forward: []} page=8 forward=null
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1100 Height: 1000 
window origin x=0 y=0
[before_n/split] after back click: page=7 forward=8
[before_n/sweep] paneWidth:forwardVisible [242:0, 254:1, 270:1, 286:1]
[before_n] split navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[before_n/split320] pdfScreens=1 paneWidth=266.0 back=1 backRect=Rect.fromLTRB(138.0, 52.0, 182.0, 92.0) chevron=0 forwardVisible=1
pre-shot narrow264 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready narrow264 window=1100x1000 view=1100x1000 dpr=1.0
[before_n/split320] more buttons=1 pane=266.0
[before_n/split320] menu forward entries=[]
pre-shot narrow264_more navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready narrow264_more window=1100x1000 view=1100x1000 dpr=1.0
done
11:11:09 watching /root/work/shots_before_n
11:14:00 captured narrow264 wid=8388611 size=1100x1000
11:14:04 captured narrow264_more wid=8388611 size=1100x1000
11:14:06 finished
```

## after log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he textScale=1.0
tabs at start: 0
phase=after
[after] pdf open navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
history previous={back: [{page: 3, dx: -8.0, dy: -8.0, zoom: 2.475152067285337}, {page: 5, dx: -8.0, dy: -8.0, zoom: 2.475152067285337}, {page: 7, dx: -8.0, dy: -8.0, zoom: 2.475152067285337}], forward: []} page=9 forward=null
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1600 Height: 1000 
window origin x=0 y=0
[after/bar] pdfScreens=1 paneWidth=1525.0 back=1 backRect=Rect.fromLTRB(1402.0, 48.0, 1469.0, 88.0) chevron=1 forwardVisible=0
pre-shot bar navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready bar window=1600x1000 view=1600x1000 dpr=1.0
[after/menu] title="מיקומים קודמים בספר" entries={עמוד 7: 1, עמוד 5: 1, עמוד 3: 1} tops=[112.0, 148.0, 184.0]
pre-shot menu navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready menu window=1600x1000 view=1600x1000 dpr=1.0
[after/menu] after picking עמוד 5: page=5 previous={back: [{page: 3, dx: -8.0, dy: -8.0, zoom: 2.475152067285337}], forward: [{page: 9, dx: -8.0, dy: -8.0, zoom: 2.475152067285337}, {page: 7, dx: -8.0, dy: -8.0, zoom: 2.475152067285337}]} forward next=7
[after/split] shown=true currentTab=CombinedTab pdfScreens=1
[after/split] same tab object=true
history previous={back: [{page: 3, dx: -8.0, dy: -8.0, zoom: 1.208947374569639}, {page: 5, dx: -8.0, dy: -8.0, zoom: 1.208947374569639}, {page: 7, dx: -8.0, dy: -8.0, zoom: 1.208947374569639}], forward: []} page=9 forward=null
[after/split] after back click: page=7 forward=9
[after/sweep] paneWidth:forwardVisible [305:1, 334:1]
[after] split navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[after/split320] pdfScreens=1 paneWidth=321.0 back=1 backRect=Rect.fromLTRB(170.0, 52.0, 237.0, 92.0) chevron=1 forwardVisible=1
pre-shot split320 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready split320 window=1600x1000 view=1600x1000 dpr=1.0
[after/split320] more buttons=1 pane=321.0
[after/split320] menu forward entries=[]
pre-shot split320_more navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready split320_more window=1600x1000 view=1600x1000 dpr=1.0
done
11:14:47 watching /root/work/shots_after
11:17:37 captured bar wid=8388611 size=1600x1000
11:17:41 captured menu wid=8388611 size=1600x1000
11:18:42 captured split320 wid=8388611 size=1600x1000
11:18:47 captured split320_more wid=8388611 size=1600x1000
11:18:48 finished
```

## after_n log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he textScale=1.0
tabs at start: 0
phase=after_n
[after_n/split] shown=true currentTab=CombinedTab pdfScreens=1
[after_n/split] same tab object=true
history previous={back: [{page: 3, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}, {page: 5, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}, {page: 7, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}], forward: []} page=8 forward=null
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1100 Height: 1000 
window origin x=0 y=0
[after_n/split] after back click: page=7 forward=8
[after_n/sweep] paneWidth:forwardVisible [242:0, 254:0, 270:0, 286:1]
[after_n] split navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[after_n/split320] pdfScreens=1 paneWidth=266.0 back=1 backRect=Rect.fromLTRB(115.0, 52.0, 182.0, 92.0) chevron=1 forwardVisible=0
pre-shot narrow264 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready narrow264 window=1100x1000 view=1100x1000 dpr=1.0
[after_n/split320] more buttons=1 pane=266.0
[after_n/split320] menu forward entries=[מעבר קדימה אל עמוד 8]
pre-shot narrow264_more navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready narrow264_more window=1100x1000 view=1100x1000 dpr=1.0
done
11:19:33 watching /root/work/shots_after_n
11:22:31 captured narrow264 wid=8388611 size=1100x1000
11:22:36 captured narrow264_more wid=8388611 size=1100x1000
11:22:37 finished
```
