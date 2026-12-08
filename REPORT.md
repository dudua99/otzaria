DONE

# Real-app measurement #5594c (quarter-screen cap) — Linux, Xvfb+openbox, he_IL, library v41-20261126162443, window 1280x800 DPR 1, Flutter 3.50.1
BEFORE = upstream/dev 3c7da6fac; AFTER = fix/scrollbar-drag-quarter-screen-5594c a2d3408d5. Same procedure/test as prbody/5594-shots (shots_5594_test.dart with --dart-define=BOOK, rec_watch.sh). Real X mouse input via xdotool.

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 1
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
exact "בבא מציעא" matches: [בבא מציעא [סדר נזיקין | תלמוד בבלי, סדר נזיקין]]
open tabs: [TextBookTab:"בבא מציעא"] current=0 book="בבא מציעא" [תלמוד בבלי, סדר נזיקין] lines=3896 toc=1 continuous=false supportsContinuous=true split=true pageShape=false commentators=2
x window id=8388611 client=1280x800+0+0 windowManager=1280x800 view=1280x800 dpr=1.0
pane=L0 T96 R1205 B795 track=L1193 T96 R1205 B795 thumb=L1195 T96 R1203 B131
pre-record nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
start: firstItem=0 line=0 heRef="בבא מציעא" items=3896 offset=0 max=252476 viewport=699 thumb=L1195 T96 R1203 B131 track=L1193 T96 R1205 B795
step1 slow down 60px: xdotool drag from (1199,113) by 60 px in 30 steps, 50ms apart
step1 slow down 60px: xdotool rc=0 scrollUpdates=5 total=22804px maxSingleJump=6082px perDragPx=380.1
after step1: firstItem=400 line=400 heRef="בבא מציעא, דף יב:" items=3896 offset=22766 max=252244 viewport=699 thumb=L1195 T156 R1203 B191 track=L1193 T96 R1205 B795
pre-shot step1 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
step2 fast down 250px: xdotool drag from (1199,173) by 250 px in 10 steps, 20ms apart
step2 fast down 250px: xdotool rc=0 scrollUpdates=2 total=94970px maxSingleJump=85474px perDragPx=379.9
after step2: firstItem=1846 line=1846 heRef="בבא מציעא, דף נו:" items=3896 offset=117678 max=252202 viewport=699 thumb=L1195 T406 R1203 B441 track=L1193 T96 R1205 B795
step3 slow up 30px: xdotool drag from (1199,423) by -30 px in 15 steps, 50ms apart
step3 slow up 30px: xdotool rc=0 scrollUpdates=5 total=-11360px maxSingleJump=4522px perDragPx=378.7
after step3: firstItem=1677 line=1677 heRef="בבא מציעא, דף נא." items=3896 offset=106317 max=252252 viewport=699 thumb=L1195 T376 R1203 B411 track=L1193 T96 R1205 B795
step4: xdotool click on track at (1199,775) window y=775 track=L1193 T96 R1205 B795 thumb=L1195 T376 R1203 B411
after step4 click: firstItem=3873 line=3873 heRef="בבא מציעא, דף קיח." items=3896 offset=251293 max=252250 viewport=699 thumb=L1195 T758 R1203 B792 track=L1193 T96 R1205 B795
end indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
TABLE
| start: firstItem=0 line=0 heRef="בבא מציעא" items=3896 offset=0 max=252476 viewport=699 thumb=L1195 T96 R1203 B131 track=L1193 T96 R1205 B795
| step1 slow down 60px: scrollUpdates=5 totalMoved=22804px maxSingleJump=6082px movedPerDragPx=380.1
| after step1: firstItem=400 line=400 heRef="בבא מציעא, דף יב:" items=3896 offset=22766 max=252244 viewport=699 thumb=L1195 T156 R1203 B191 track=L1193 T96 R1205 B795
| step2 fast down 250px: scrollUpdates=2 totalMoved=94970px maxSingleJump=85474px movedPerDragPx=379.9
| after step2: firstItem=1846 line=1846 heRef="בבא מציעא, דף נו:" items=3896 offset=117678 max=252202 viewport=699 thumb=L1195 T406 R1203 B441 track=L1193 T96 R1205 B795
| step3 slow up 30px: scrollUpdates=5 totalMoved=-11360px maxSingleJump=4522px movedPerDragPx=378.7
| after step3: firstItem=1677 line=1677 heRef="בבא מציעא, דף נא." items=3896 offset=106317 max=252252 viewport=699 thumb=L1195 T376 R1203 B411 track=L1193 T96 R1205 B795
| after step4 click: firstItem=3873 line=3873 heRef="בבא מציעא, דף קיח." items=3896 offset=251293 max=252250 viewport=699 thumb=L1195 T758 R1203 B792 track=L1193 T96 R1205 B795
finished
```
```
13:48:31.709 watching /root/shots/d_before
13:51:56.734 recording started pid=27274 area=1280x800+0+0 alive=yes
13:52:01.846 captured step1 wid=8388611 size=1280x800
13:52:09.893 recording stopped rc=255 size=955789
13:52:10.317 finished
```

## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
exact "בבא מציעא" matches: [בבא מציעא [סדר נזיקין | תלמוד בבלי, סדר נזיקין]]
open tabs: [TextBookTab:"בבא מציעא"] current=0 book="בבא מציעא" [תלמוד בבלי, סדר נזיקין] lines=3896 toc=1 continuous=false supportsContinuous=true split=true pageShape=false commentators=2
x window id=8388611 client=1280x800+0+0 windowManager=1280x800 view=1280x800 dpr=1.0
pane=L0 T96 R1205 B795 track=L1193 T96 R1205 B795 thumb=L1195 T96 R1203 B131
pre-record nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
start: firstItem=0 line=0 heRef="בבא מציעא" items=3896 offset=0 max=252476 viewport=699 thumb=L1195 T96 R1203 B131 track=L1193 T96 R1205 B795
step1 slow down 60px: xdotool drag from (1199,113) by 60 px in 30 steps, 50ms apart
step1 slow down 60px: xdotool rc=0 scrollUpdates=7 total=10485px maxSingleJump=3146px perDragPx=174.8
after step1: firstItem=183 line=183 heRef="בבא מציעא, דף ז." items=3896 offset=10503 max=252372 viewport=699 thumb=L1195 T124 R1203 B159 track=L1193 T96 R1205 B795
pre-shot step1 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
step2 fast down 250px: xdotool drag from (1199,141) by 250 px in 10 steps, 20ms apart
step2 fast down 250px: xdotool rc=0 scrollUpdates=3 total=43688px maxSingleJump=34950px perDragPx=174.8
after step2: firstItem=901 line=901 heRef="בבא מציעא, דף כז." items=3896 offset=54133 max=252256 viewport=699 thumb=L1195 T239 R1203 B273 track=L1193 T96 R1205 B795
step3 slow up 30px: xdotool drag from (1199,256) by -30 px in 15 steps, 50ms apart
step3 slow up 30px: xdotool rc=0 scrollUpdates=5 total=-5399px maxSingleJump=2137px perDragPx=179.9
after step3: firstItem=817 line=817 heRef="בבא מציעא, דף כד:" items=3896 offset=48676 max=252042 viewport=699 thumb=L1195 T224 R1203 B259 track=L1193 T96 R1205 B795
step4: xdotool click on track at (1199,775) window y=775 track=L1193 T96 R1205 B795 thumb=L1195 T224 R1203 B259
after step4 click: firstItem=3873 line=3873 heRef="בבא מציעא, דף קיח." items=3896 offset=251084 max=252040 viewport=699 thumb=L1195 T758 R1203 B792 track=L1193 T96 R1205 B795
end indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
TABLE
| start: firstItem=0 line=0 heRef="בבא מציעא" items=3896 offset=0 max=252476 viewport=699 thumb=L1195 T96 R1203 B131 track=L1193 T96 R1205 B795
| step1 slow down 60px: scrollUpdates=7 totalMoved=10485px maxSingleJump=3146px movedPerDragPx=174.8
| after step1: firstItem=183 line=183 heRef="בבא מציעא, דף ז." items=3896 offset=10503 max=252372 viewport=699 thumb=L1195 T124 R1203 B159 track=L1193 T96 R1205 B795
| step2 fast down 250px: scrollUpdates=3 totalMoved=43688px maxSingleJump=34950px movedPerDragPx=174.8
| after step2: firstItem=901 line=901 heRef="בבא מציעא, דף כז." items=3896 offset=54133 max=252256 viewport=699 thumb=L1195 T239 R1203 B273 track=L1193 T96 R1205 B795
| step3 slow up 30px: scrollUpdates=5 totalMoved=-5399px maxSingleJump=2137px movedPerDragPx=179.9
| after step3: firstItem=817 line=817 heRef="בבא מציעא, דף כד:" items=3896 offset=48676 max=252042 viewport=699 thumb=L1195 T224 R1203 B259 track=L1193 T96 R1205 B795
| after step4 click: firstItem=3873 line=3873 heRef="בבא מציעא, דף קיח." items=3896 offset=251084 max=252040 viewport=699 thumb=L1195 T758 R1203 B792 track=L1193 T96 R1205 B795
finished
```
```
13:54:38.951 watching /root/shots/d_after
13:56:42.827 recording started pid=713 area=1280x800+0+0 alive=yes
13:56:47.591 captured step1 wid=8388611 size=1280x800
13:56:55.858 recording stopped rc=255 size=1058134
13:56:56.064 finished
```

## [SHOTS] log — before_reg
```
phase=before_reg paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
exact "ברכות" matches: [ברכות [סדר זרעים | תלמוד בבלי, סדר זרעים]]
open tabs: [TextBookTab:"ברכות"] current=0 book="ברכות" [תלמוד בבלי, סדר זרעים] lines=2875 toc=1 continuous=false supportsContinuous=true split=true pageShape=false commentators=2
x window id=8388611 client=1280x800+0+0 windowManager=1280x800 view=1280x800 dpr=1.0
pane=L0 T96 R1205 B795 track=L1193 T96 R1205 B795 thumb=L1195 T96 R1203 B131
pre-record nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
start: firstItem=0 line=0 heRef="ברכות" items=2875 offset=0 max=200684 viewport=699 thumb=L1195 T96 R1203 B131 track=L1193 T96 R1205 B795
step1 slow down 60px: xdotool drag from (1199,113) by 60 px in 30 steps, 50ms apart
step1 slow down 60px: xdotool rc=0 scrollUpdates=8 total=18134px maxSingleJump=3627px perDragPx=302.2
after step1: firstItem=288 line=288 heRef="ברכות, דף ז:" items=2875 offset=18134 max=200662 viewport=699 thumb=L1195 T156 R1203 B191 track=L1193 T96 R1205 B795
pre-shot step1 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
step2 fast down 250px: xdotool drag from (1199,173) by 250 px in 10 steps, 20ms apart
step2 fast down 250px: xdotool rc=0 scrollUpdates=3 total=75545px maxSingleJump=60436px perDragPx=302.2
after step2: firstItem=1406 line=1406 heRef="ברכות, דף ל." items=2875 offset=93679 max=200546 viewport=699 thumb=L1195 T406 R1203 B441 track=L1193 T96 R1205 B795
step3 slow up 30px: xdotool drag from (1199,424) by -30 px in 15 steps, 50ms apart
step3 slow up 30px: xdotool rc=0 scrollUpdates=5 total=-9118px maxSingleJump=3663px perDragPx=303.9
after step3: firstItem=1285 line=1285 heRef="ברכות, דף כז:" items=2875 offset=84578 max=200446 viewport=699 thumb=L1195 T376 R1203 B411 track=L1193 T96 R1205 B795
step4: xdotool click on track at (1199,775) window y=775 track=L1193 T96 R1205 B795 thumb=L1195 T376 R1203 B411
after step4 click: firstItem=2854 line=2854 heRef="ברכות, דף סג:" items=2875 offset=199607 max=200349 viewport=699 thumb=L1195 T758 R1203 B793 track=L1193 T96 R1205 B795
end indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
TABLE
| start: firstItem=0 line=0 heRef="ברכות" items=2875 offset=0 max=200684 viewport=699 thumb=L1195 T96 R1203 B131 track=L1193 T96 R1205 B795
| step1 slow down 60px: scrollUpdates=8 totalMoved=18134px maxSingleJump=3627px movedPerDragPx=302.2
| after step1: firstItem=288 line=288 heRef="ברכות, דף ז:" items=2875 offset=18134 max=200662 viewport=699 thumb=L1195 T156 R1203 B191 track=L1193 T96 R1205 B795
| step2 fast down 250px: scrollUpdates=3 totalMoved=75545px maxSingleJump=60436px movedPerDragPx=302.2
| after step2: firstItem=1406 line=1406 heRef="ברכות, דף ל." items=2875 offset=93679 max=200546 viewport=699 thumb=L1195 T406 R1203 B441 track=L1193 T96 R1205 B795
| step3 slow up 30px: scrollUpdates=5 totalMoved=-9118px maxSingleJump=3663px movedPerDragPx=303.9
| after step3: firstItem=1285 line=1285 heRef="ברכות, דף כז:" items=2875 offset=84578 max=200446 viewport=699 thumb=L1195 T376 R1203 B411 track=L1193 T96 R1205 B795
| after step4 click: firstItem=2854 line=2854 heRef="ברכות, דף סג:" items=2875 offset=199607 max=200349 viewport=699 thumb=L1195 T758 R1203 B793 track=L1193 T96 R1205 B795
finished
```
```
13:52:14.711 watching /root/shots/d_before_reg
13:54:22.236 recording started pid=29070 area=1280x800+0+0 alive=yes
13:54:27.354 captured step1 wid=8388611 size=1280x800
13:54:35.888 recording stopped rc=255 size=1182117
13:54:36.094 finished
```

## [SHOTS] log — after_reg
```
phase=after_reg paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
exact "ברכות" matches: [ברכות [סדר זרעים | תלמוד בבלי, סדר זרעים]]
open tabs: [TextBookTab:"ברכות"] current=0 book="ברכות" [תלמוד בבלי, סדר זרעים] lines=2875 toc=1 continuous=false supportsContinuous=true split=true pageShape=false commentators=2
x window id=8388611 client=1280x800+0+0 windowManager=1280x800 view=1280x800 dpr=1.0
pane=L0 T96 R1205 B795 track=L1193 T96 R1205 B795 thumb=L1195 T96 R1203 B131
pre-record nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
start: firstItem=0 line=0 heRef="ברכות" items=2875 offset=0 max=200684 viewport=699 thumb=L1195 T96 R1203 B131 track=L1193 T96 R1205 B795
step1 slow down 60px: xdotool drag from (1199,113) by 60 px in 30 steps, 50ms apart
step1 slow down 60px: xdotool rc=0 scrollUpdates=7 total=10485px maxSingleJump=3146px perDragPx=174.8
after step1: firstItem=165 line=165 heRef="ברכות, דף ה:" items=2875 offset=10485 max=200754 viewport=699 thumb=L1195 T131 R1203 B166 track=L1193 T96 R1205 B795
pre-shot step1 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
step2 fast down 250px: xdotool drag from (1199,148) by 250 px in 10 steps, 20ms apart
step2 fast down 250px: xdotool rc=0 scrollUpdates=2 total=43688px maxSingleJump=26213px perDragPx=174.8
after step2: firstItem=862 line=862 heRef="ברכות, דף יז:" items=2875 offset=54153 max=200694 viewport=699 thumb=L1195 T275 R1203 B310 track=L1193 T96 R1205 B795
step3 slow up 30px: xdotool drag from (1199,293) by -30 px in 15 steps, 50ms apart
step3 slow up 30px: xdotool rc=0 scrollUpdates=6 total=-5341px maxSingleJump=1456px perDragPx=178.0
after step3: firstItem=790 line=790 heRef="ברכות, דף טו:" items=2875 offset=48774 max=200558 viewport=699 thumb=L1195 T257 R1203 B292 track=L1193 T96 R1205 B795
step4: xdotool click on track at (1199,775) window y=775 track=L1193 T96 R1205 B795 thumb=L1195 T257 R1203 B292
after step4 click: firstItem=2854 line=2854 heRef="ברכות, דף סג:" items=2875 offset=199719 max=200461 viewport=699 thumb=L1195 T758 R1203 B793 track=L1193 T96 R1205 B795
end indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
TABLE
| start: firstItem=0 line=0 heRef="ברכות" items=2875 offset=0 max=200684 viewport=699 thumb=L1195 T96 R1203 B131 track=L1193 T96 R1205 B795
| step1 slow down 60px: scrollUpdates=7 totalMoved=10485px maxSingleJump=3146px movedPerDragPx=174.8
| after step1: firstItem=165 line=165 heRef="ברכות, דף ה:" items=2875 offset=10485 max=200754 viewport=699 thumb=L1195 T131 R1203 B166 track=L1193 T96 R1205 B795
| step2 fast down 250px: scrollUpdates=2 totalMoved=43688px maxSingleJump=26213px movedPerDragPx=174.8
| after step2: firstItem=862 line=862 heRef="ברכות, דף יז:" items=2875 offset=54153 max=200694 viewport=699 thumb=L1195 T275 R1203 B310 track=L1193 T96 R1205 B795
| step3 slow up 30px: scrollUpdates=6 totalMoved=-5341px maxSingleJump=1456px movedPerDragPx=178.0
| after step3: firstItem=790 line=790 heRef="ברכות, דף טו:" items=2875 offset=48774 max=200558 viewport=699 thumb=L1195 T257 R1203 B292 track=L1193 T96 R1205 B795
| after step4 click: firstItem=2854 line=2854 heRef="ברכות, דף סג:" items=2875 offset=199719 max=200461 viewport=699 thumb=L1195 T758 R1203 B793 track=L1193 T96 R1205 B795
finished
```
```
13:56:56.563 watching /root/shots/d_after_reg
13:59:01.278 recording started pid=2769 area=1280x800+0+0 alive=yes
13:59:06.234 captured step1 wid=8388611 size=1280x800
13:59:13.814 recording stopped rc=255 size=1078623
13:59:14.019 finished
```

## Files (qa-shots/5594c-real)
```
after.gif 900x800 2630426
after.mp4 1280x800 1058134
after_reg.gif 900x800 2847481
after_reg.mp4 1280x800 1078623
after_reg_step1.png 1280x800 186105
after_step1.png 1280x800 181142
before.gif 900x800 2284095
before.mp4 1280x800 955789
before_reg.gif 900x800 2971078
before_reg.mp4 1280x800 1182117
before_reg_step1.png 1280x800 221272
before_step1.png 1280x800 171859
```
