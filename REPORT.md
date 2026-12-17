# 7663 real shots — logs

Ubuntu 24.04 native (cloud), Flutter 3.50.1, WPE 2.48.7 SDK + lunar libs + libjpeg.so.62, Xvfb :99 1920x1080 + openbox, LANG=he_IL.UTF-8, window 1500x900 DPR 1, library v41-20261126162443 (DB+index sha256 verified).
BEFORE = upstream/dev e9d50c3de. AFTER = ae26f139b+5d7898571 cherry-picked on it. AFTER2 = + c44385898 (final head): after2 PNGs are pixel-identical to after (compare -metric AE = 0 for all 3).

## [SHOTS] before
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
perBookSettings=null
per_book_settings files before: 0
opened משנה ברכות showAnchorMarkers=true overrides={} bookLayer={} active=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות]
pre-shot 1_opened navRail he={ספרייה: 1, חיפוש: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0
ready 1_opened window=1500x900
panel arrow found=1
after toggle showAnchorMarkers=false footer=[השינויים חלים על כרטיסייה זו בלבד]
pre-shot 2_panel_markers_off navRail he={ספרייה: 1, חיפוש: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0
ready 2_panel_markers_off window=1500x900
tab closed; reopening
opened משנה ברכות showAnchorMarkers=true overrides={} bookLayer={} active=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות]
pre-shot 3_reopened navRail he={ספרייה: 1, חיפוש: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0
ready 3_reopened window=1500x900
finished
```
```
20:14:00 watching /tmp/shots_before
20:17:15 captured 1_opened wid=8388611 size=1500x900
20:17:24 captured 2_panel_markers_off wid=8388611 size=1500x900
20:17:41 captured 3_reopened wid=8388611 size=1500x900
20:17:43 finished
```

## [SHOTS] after
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
perBookSettings=false
per_book_settings files before: 0
opened משנה ברכות showAnchorMarkers=true overrides={} bookLayer={} active=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות]
pre-shot 1_opened navRail he={ספרייה: 1, חיפוש: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0
ready 1_opened window=1500x900
panel arrow found=1
after toggle showAnchorMarkers=false footer=[השינויים חלים על כרטיסייה זו בלבד; ציוני המפרשים נשמרים לספר]
pre-shot 2_panel_markers_off navRail he={ספרייה: 1, חיפוש: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0
ready 2_panel_markers_off window=1500x900
tab closed; reopening
opened משנה ברכות showAnchorMarkers=false overrides={} bookLayer={TextDisplaySlot(body.regular.display): TextDisplayPatch({anchorMarkers: hide})} active=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות]
pre-shot 3_reopened navRail he={ספרייה: 1, חיפוש: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0
ready 3_reopened window=1500x900
finished
```
```
20:18:04 watching /tmp/shots_after
20:19:58 captured 1_opened wid=8388611 size=1500x900
20:20:06 captured 2_panel_markers_off wid=8388611 size=1500x900
20:20:23 captured 3_reopened wid=8388611 size=1500x900
20:20:25 finished
```

## [SHOTS] after2
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
perBookSettings=false
per_book_settings files before: 0
opened משנה ברכות showAnchorMarkers=true overrides={} bookLayer={} active=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות]
pre-shot 1_opened navRail he={ספרייה: 1, חיפוש: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0
ready 1_opened window=1500x900
panel arrow found=1
after toggle showAnchorMarkers=false footer=[השינויים חלים על כרטיסייה זו בלבד; ציוני המפרשים נשמרים לספר]
pre-shot 2_panel_markers_off navRail he={ספרייה: 1, חיפוש: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0
ready 2_panel_markers_off window=1500x900
tab closed; reopening
opened משנה ברכות showAnchorMarkers=false overrides={} bookLayer={TextDisplaySlot(body.regular.display): TextDisplayPatch({anchorMarkers: hide})} active=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות]
pre-shot 3_reopened navRail he={ספרייה: 1, חיפוש: 1, הגדרות: 1} indexingTexts=[] progress=0 snackbars=0
ready 3_reopened window=1500x900
finished
```
```
20:38:54 watching /tmp/shots_after2
20:40:50 captured 1_opened wid=8388611 size=1500x900
20:40:58 captured 2_panel_markers_off wid=8388611 size=1500x900
20:41:15 captured 3_reopened wid=8388611 size=1500x900
20:41:17 finished
```
