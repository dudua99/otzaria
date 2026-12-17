DONE

# 7665 — real-app shots for feat/reader-forward-next-to-back-7665

- Ubuntu 24.04 native (cloud), 4 CPU, Flutter 3.50.1, rustc 1.97.0 (2d8144b78 2026-07-07), WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (SHOTS.md recipe; nothing new).
- Xvfb :99 1920x1080 + openbox, LANG=he_IL.UTF-8, Noto Sans Hebrew; window 1280x800 and 640x800 at (0,0), DPR 1.
- BEFORE upstream/dev e0293da15e5f3a0bcbe2fe9e67a5b9ab687bc2cf; AFTER local shots-after-7665 c734f506a0a001ed7dbfafa11beb48dd23ddf363 = fix commit da6dd9be4 cherry-picked cleanly on the same dev.
- Library v41-20261126162443 (sha256 of parts and archive verified). No search index; auto index off.
- PDF: 40 pages generated with package:pdf, opened at page 12 with a forward entry to page 20 (navigationHistory.remember + takePrevious). Text: בראשית, jumpToLine(60) then goBack().
- Shots: qa-shots/7665-real @ 535699eb09d5ee8f757cc752e166827ee3bd9648.

## Not as planned
- 1st BEFORE run: auto-index was set off only after start, so the app started indexing (toast visible). Removed index/ and index.in_flight.json and reran BEFORE; no indexing in the final BEFORE/AFTER runs (logged). The 1st-run log is below for reference; its PNGs were discarded.

## before log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
pdf=/root/shots/pdf7665/מסמך לדוגמה.pdf pages=40; text book=בראשית
text_wide history back=null forward=60
text_wide back=Rect.fromLTRB(1082.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(339.0, 48.0, 383.0, 88.0) forwardInTrailingActions=1
text_wide tooltip "חזרה למיקום הקודם"
text_wide tooltip "מעבר קדימה אל פרק ג"
text_wide indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_wide window=1280x800
pdf_wide page=12 next=20 last=null
pdf_wide back=Rect.fromLTRB(1105.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(360.0, 48.0, 404.0, 88.0) forwardInTrailingActions=1
pdf_wide tooltip "חזרה למיקום הקודם"
pdf_wide tooltip "מעבר קדימה אל עמוד 20"
pdf_wide indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_wide window=1280x800
text_narrow history back=null forward=60
text_narrow back=Rect.fromLTRB(442.0, 48.0, 509.0, 88.0) forward=Rect.fromLTRB(295.0, 48.0, 339.0, 88.0) forwardInTrailingActions=1
text_narrow tooltip "חזרה למיקום הקודם"
text_narrow tooltip "מעבר קדימה אל פרק ג"
text_narrow indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_narrow window=640x800
pdf_narrow page=12 next=20 last=null
pdf_narrow back=Rect.fromLTRB(465.0, 48.0, 509.0, 88.0) forward=Rect.fromLTRB(316.0, 48.0, 360.0, 88.0) forwardInTrailingActions=1
pdf_narrow tooltip "חזרה למיקום הקודם"
pdf_narrow tooltip "מעבר קדימה אל עמוד 20"
pdf_narrow indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_narrow window=640x800
finished
13:25:12 watching /tmp/shots_before
13:26:05 captured text_wide wid=8388611 size=1280x800
13:26:22 captured pdf_wide wid=8388611 size=1280x800
13:26:45 captured text_narrow wid=8388611 size=640x800
13:27:02 captured pdf_narrow wid=8388611 size=640x800
13:27:02 finished
```
## after log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
pdf=/root/shots/pdf7665/מסמך לדוגמה.pdf pages=40; text book=בראשית
text_wide history back=null forward=60
text_wide back=Rect.fromLTRB(1082.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(1030.0, 48.0, 1074.0, 88.0) forwardInTrailingActions=0
text_wide tooltip "חזרה למיקום הקודם"
text_wide tooltip "מעבר קדימה אל פרק ג"
text_wide indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_wide window=1280x800
pdf_wide page=12 next=20 last=null
pdf_wide back=Rect.fromLTRB(1105.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(1053.0, 48.0, 1097.0, 88.0) forwardInTrailingActions=0
pdf_wide tooltip "חזרה למיקום הקודם"
pdf_wide tooltip "מעבר קדימה אל עמוד 20"
pdf_wide indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_wide window=1280x800
text_narrow history back=null forward=60
text_narrow back=Rect.fromLTRB(442.0, 48.0, 509.0, 88.0) forward=Rect.fromLTRB(390.0, 48.0, 434.0, 88.0) forwardInTrailingActions=0
text_narrow tooltip "חזרה למיקום הקודם"
text_narrow tooltip "מעבר קדימה אל פרק ג"
text_narrow indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_narrow window=640x800
pdf_narrow page=12 next=20 last=null
pdf_narrow back=Rect.fromLTRB(465.0, 48.0, 509.0, 88.0) forward=Rect.fromLTRB(413.0, 48.0, 457.0, 88.0) forwardInTrailingActions=0
pdf_narrow tooltip "חזרה למיקום הקודם"
pdf_narrow tooltip "מעבר קדימה אל עמוד 20"
pdf_narrow indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_narrow window=640x800
finished
13:28:36 watching /tmp/shots_after
13:30:53 captured text_wide wid=8388611 size=1280x800
13:31:10 captured pdf_wide wid=8388611 size=1280x800
13:31:32 captured text_narrow wid=8388611 size=640x800
13:31:48 captured pdf_narrow wid=8388611 size=640x800
13:31:49 finished
```
## 1st before run (indexing, discarded)
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
pdf=/root/shots/pdf7665/מסמך לדוגמה.pdf pages=40; text book=בראשית
text_wide history back=null forward=60
text_wide back=Rect.fromLTRB(1082.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(339.0, 48.0, 383.0, 88.0) forwardInTrailingActions=1
text_wide tooltip "חזרה למיקום הקודם"
text_wide tooltip "מעבר קדימה אל פרק ג"
text_wide indexing=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=1 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_wide window=1280x800
pdf_wide page=12 next=20 last=null
pdf_wide back=Rect.fromLTRB(1105.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(360.0, 48.0, 404.0, 88.0) forwardInTrailingActions=1
pdf_wide tooltip "חזרה למיקום הקודם"
pdf_wide tooltip "מעבר קדימה אל עמוד 20"
pdf_wide indexing=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=1 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_wide window=1280x800
text_narrow history back=null forward=60
text_narrow back=Rect.fromLTRB(442.0, 48.0, 509.0, 88.0) forward=Rect.fromLTRB(295.0, 48.0, 339.0, 88.0) forwardInTrailingActions=1
text_narrow tooltip "חזרה למיקום הקודם"
text_narrow tooltip "מעבר קדימה אל פרק ג"
text_narrow indexing=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=1 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_narrow window=640x800
pdf_narrow page=12 next=20 last=null
pdf_narrow back=Rect.fromLTRB(465.0, 48.0, 509.0, 88.0) forward=Rect.fromLTRB(316.0, 48.0, 360.0, 88.0) forwardInTrailingActions=1
pdf_narrow tooltip "חזרה למיקום הקודם"
pdf_narrow tooltip "מעבר קדימה אל עמוד 20"
pdf_narrow indexing=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=1 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_narrow window=640x800
finished
```
## PNGs
- after_pdf_narrow.png 640x800
- after_pdf_wide.png 1280x800
- after_text_narrow.png 640x800
- after_text_wide.png 1280x800
- before_pdf_narrow.png 640x800
- before_pdf_wide.png 1280x800
- before_text_narrow.png 640x800
- before_text_wide.png 1280x800
- crop_topbar_pdf_narrow.png 640x192
- crop_topbar_pdf_wide.png 1280x192
- crop_topbar_text_narrow.png 640x192
- crop_topbar_text_wide.png 1280x192

Test file: shots_7665_test.dart next to this report (local only).
