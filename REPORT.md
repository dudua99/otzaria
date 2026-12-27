DONE

#8234 real-app shots (QA run of qa-8234). Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu; Flutter 3.50.1; rustc 1.100.1 (20ddd0171 2026-11-25); WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh, sha256 verified) + lunar libicu72 / libavif15 / libdav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; clang-14.
BEFORE: 29ee380c6 (upstream/dev), worktree /home/user/base. AFTER: fec8a655f = head of fix/pdf-back-history-menu-8234 (its base is exactly 29ee380c6, so no cherry-pick was needed; the last 3 commits only touch tests).
Library: v41-20261126162443 seforim.db (parts sha256 9ab3a8f4…, ae0cd413…; whole f768b8f8… verified); no search index; auto index update off in the harness. Display Xvfb 1920x1080, openbox. DPR 1, light theme, text scale 1.0. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular". LANG=he_IL.UTF-8; navigation rail Hebrew in every phase (logged before each shot).
PDF: a 12-page A4 file made by the harness with package:pdf ('Page N'), opened as PdfBook 'ספר לדוגמה'. History for every state: remember 3, 5, 7 (PdfLocationHistory.remember with the current zoom/offset), then goToPage(9).

States:
- bar (window 1600x1000): single PDF tab, top bar. before: back 44 px, no arrow; after: back 67 px with arrow.
- menu (after only): REAL xdotool click on the arrow, the menu shows עמוד 7 / עמוד 5 / עמוד 3 nearest first; mouse over עמוד 5; then a REAL click on עמוד 5 -> page 5, back [3], forward [9, 7].
- split322 (window 1600x1000): CombinedTab(בראשית | the PDF), REAL divider drag with xdotool to a PDF pane of 322 (target 320; the drag lands ±2). Then a REAL click on the back button (page 9 -> 7, forward 9). Forward is beside back in both phases. split322_more: the ⋮ menu of the PDF pane (no forward entry in either phase).
- sweep: the same split, pane dragged step by step; forwardVisible per pane width. At 1600 the pane cannot be narrower than 20% (~305).
- narrow262 (window 1100x1000): same split, pane 264 (target 262). before: forward beside back; after: forward folded, and the ⋮ menu (narrow262_more) has 'מעבר קדימה אל עמוד 8'.

Did not go as planned:
- The first BEFORE run was the first app start on this data root (indexing toast) and also failed at the split step (harness waited on the wrong condition). Its app stayed alive and overlapped the second run for ~1 min; both were killed and the run repeated. A further BEFORE run (no overlap, clean) used UpdateSplitRatio, which only saves the ratio and does not resize; its shots were discarded. The BEFORE shots used are from the next clean run (real divider drag). AFTER ran once for the main states.
- Narrow: AFTER sweep-only run first (to find the fold width), then BEFORE and AFTER with the 262 shot. In the narrow runs the jump to page 9 showed page 8 (the narrow pane shows two pages), so forward is 8 there.
- In the log the label of the split shot lines is 'split320' (harness label) also in the narrow runs; the real width is in paneWidth=.
- The test process exits with code 79 after exit(0) in the harness (all shots taken, 'done' logged), as in earlier runs.

## before main log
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
[before/sweep] paneWidth:forwardVisible [305:1, 307:1, 310:1, 314:1, 318:1, 322:1, 326:1, 330:1, 334:1, 338:1, 342:1, 346:1, 350:1, 354:1, 358:1]
[before] split navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[before/split320] pdfScreens=1 paneWidth=322.0 back=1 backRect=Rect.fromLTRB(194.0, 52.0, 238.0, 92.0) chevron=0 forwardVisible=1
pre-shot split320 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready split320 window=1600x1000 view=1600x1000 dpr=1.0
[before/split320] more buttons=1 pane=322.0
[before/split320] menu forward entries=[]
pre-shot split320_more navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready split320_more window=1600x1000 view=1600x1000 dpr=1.0
done
23:35:04 watching /tmp/shots_before
23:36:03 captured bar wid=8388611 size=1600x1000
23:42:03 captured split320 wid=8388611 size=1600x1000
23:42:07 captured split320_more wid=8388611 size=1600x1000
23:42:09 finished
```
FLUTTER ERROR lines: 0

## after main log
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
[after/sweep] paneWidth:forwardVisible [305:1, 307:1, 310:1, 314:1, 318:1, 322:1, 326:1, 330:1, 334:1, 338:1, 342:1, 346:1, 350:1, 354:1, 358:1]
[after] split navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[after/split320] pdfScreens=1 paneWidth=322.0 back=1 backRect=Rect.fromLTRB(171.0, 52.0, 238.0, 92.0) chevron=1 forwardVisible=1
pre-shot split320 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready split320 window=1600x1000 view=1600x1000 dpr=1.0
[after/split320] more buttons=1 pane=322.0
[after/split320] menu forward entries=[]
pre-shot split320_more navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready split320_more window=1600x1000 view=1600x1000 dpr=1.0
done
23:45:25 watching /tmp/shots_after
23:47:40 captured bar wid=8388611 size=1600x1000
23:47:44 captured menu wid=8388611 size=1600x1000
23:52:48 captured split320 wid=8388611 size=1600x1000
23:52:52 captured split320_more wid=8388611 size=1600x1000
23:52:53 finished
```
FLUTTER ERROR lines: 0

## after sweep only (1100) log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he textScale=1.0
tabs at start: 0
phase=after
[after/split] shown=true currentTab=CombinedTab pdfScreens=1
[after/split] same tab object=true
history previous={back: [{page: 3, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}, {page: 5, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}, {page: 7, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}], forward: []} page=8 forward=null
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1100 Height: 1000 
window origin x=0 y=0
[after/split] after back click: page=7 forward=8
[after/sweep] paneWidth:forwardVisible [218:0, 222:0, 230:0, 238:0, 246:0, 254:0, 262:0, 270:0, 278:1, 286:1, 295:1, 302:1, 310:1, 318:1, 326:1, 334:1, 342:1, 350:1, 358:1]
ABORT: sweep only
23:53:56 watching /tmp/shots_after_sweep
00:00:41 finished
```
FLUTTER ERROR lines: 0

## before narrow (1100) log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he textScale=1.0
tabs at start: 0
phase=before
[before/split] shown=true currentTab=CombinedTab pdfScreens=1
[before/split] same tab object=true
history previous={back: [{page: 3, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}, {page: 5, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}, {page: 7, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}], forward: []} page=8 forward=null
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1100 Height: 1000 
window origin x=0 y=0
[before/split] after back click: page=7 forward=8
[before/sweep] paneWidth:forwardVisible [218:0, 222:0, 230:0, 238:0, 246:0, 254:1, 262:1, 270:1, 278:1, 286:1, 295:1, 302:1, 310:1, 318:1, 326:1, 334:1, 342:1, 350:1, 358:1]
[before] split navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[before/split320] pdfScreens=1 paneWidth=264.0 back=1 backRect=Rect.fromLTRB(136.0, 52.0, 180.0, 92.0) chevron=0 forwardVisible=1
pre-shot narrow262 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready narrow262 window=1100x1000 view=1100x1000 dpr=1.0
[before/split320] more buttons=1 pane=264.0
[before/split320] menu forward entries=[]
pre-shot narrow262_more navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready narrow262_more window=1100x1000 view=1100x1000 dpr=1.0
done
00:01:42 watching /tmp/shots_before_narrow
00:08:23 captured narrow262 wid=8388611 size=1100x1000
00:08:27 captured narrow262_more wid=8388611 size=1100x1000
00:08:28 finished
```
FLUTTER ERROR lines: 0

## after narrow (1100) log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he textScale=1.0
tabs at start: 0
phase=after
[after/split] shown=true currentTab=CombinedTab pdfScreens=1
[after/split] same tab object=true
history previous={back: [{page: 3, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}, {page: 5, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}, {page: 7, dx: -8.0, dy: -8.0, zoom: 0.7999665306692199}], forward: []} page=8 forward=null
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1100 Height: 1000 
window origin x=0 y=0
[after/split] after back click: page=7 forward=8
[after/sweep] paneWidth:forwardVisible [218:0, 222:0, 230:0, 238:0, 246:0, 254:0, 262:0, 270:0, 278:1, 286:1, 295:1, 302:1, 310:1, 318:1, 326:1, 334:1, 342:1, 350:1, 358:1]
[after] split navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[after/split320] pdfScreens=1 paneWidth=264.0 back=1 backRect=Rect.fromLTRB(113.0, 52.0, 180.0, 92.0) chevron=1 forwardVisible=0
pre-shot narrow262 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready narrow262 window=1100x1000 view=1100x1000 dpr=1.0
[after/split320] more buttons=1 pane=264.0
[after/split320] menu forward entries=[מעבר קדימה אל עמוד 8]
pre-shot narrow262_more navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 2, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready narrow262_more window=1100x1000 view=1100x1000 dpr=1.0
done
00:09:07 watching /tmp/shots_after_narrow
00:15:30 captured narrow262 wid=8388611 size=1100x1000
00:15:34 captured narrow262_more wid=8388611 size=1100x1000
00:15:36 finished
```
FLUTTER ERROR lines: 0

## PNGs (qa-shots/8234-real @ 3569ae769)
after_bar.png 1600x1000
after_menu.png 1600x1000
after_narrow262.png 1100x1000
after_narrow262_more.png 1100x1000
after_split322.png 1600x1000
after_split322_more.png 1600x1000
bar_before_after.png 400x160
before_bar.png 1600x1000
before_narrow262.png 1100x1000
before_narrow262_more.png 1100x1000
before_split322.png 1600x1000
before_split322_more.png 1600x1000
menu_crop.png 500x260
narrow262_before_after.png 360x150
bar_before_after.png = crop 400x80+1200+30 of before_bar (top) and after_bar (bottom).
narrow262_before_after.png = crop 360x75+0+35 of before_narrow262 (top) and after_narrow262 (bottom).
menu_crop.png = crop 500x260+1100+30 of after_menu.

Harness: shots_8234_test.dart in this branch (local only, never committed to the app).
