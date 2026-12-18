DONE

# 7665r2 — real-app shots (feat/reader-forward-next-to-back-7665-r2)

- Ubuntu 24.04 native (cloud), Flutter 3.50.1, WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (SHOTS.md recipe).
- Xvfb :99 1920x1080 + openbox, LANG=he_IL.UTF-8; window 1000x800 (split panes) and 1280x800, DPR 1, system text scale 1.0.
- BEFORE upstream/dev 1ac6201a72814dddf3e185c1d57625a6595b57ff; AFTER branch head a3cc6fe4d9154f859be377fa13b7c60ffc51ea76 (= old #7710 head + merge of that same dev + round-2 commits).
- Library v41-20261126162443 (sha256 verified). No search index; auto index off; no indexing/progress/snackbar in any shot (logged).
- Split pane: OpenTabInSidePane(splitRatio = target / (SplitPaneView width 925 - divider 12)); pane AppTopBar width measured 207 (210 target) and 356 (360).
- Shots: qa-shots/7665-real2 @ aebdecec01fc2e8836bb9913e96d2caba877f786
- 210: before vs after AE=0 for text, PDF, and both 'עוד' menus (pixel-identical).
- Both phases log one pre-existing overflow at 210 in PDF: pdf_zoom_bar.dart:38 Row overflowed by 27 px — identical on dev, unrelated to the top bar.
- First BEFORE runs: indexing started (auto-index set only after start) and UpdateSplitRatio did not resize panes; both fixed, final runs below.

## before log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
pdf=/root/shots/pdf7665/מסמך לדוגמה.pdf pages=40; text book=בראשית
split width=925.0
210 ratio=0.23001095290251916
text_210 history back=null forward=60
text_210 back=Rect.fromLTRB(545.0, 52.0, 612.0, 92.0) forward=null forwardInTrailingActions=0
text_210 tooltip "חזרה למיקום הקודם"
text_210 tooltip "חזרה למיקום הקודם"
text_210 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_210 window=1000x800
bar by title "בראשית"
text_210 bar=Rect.fromLTRB(714.0, 44.0, 921.0, 100.0) back=null forward=null
text_210 moreButtons=1
text_210_menu rows with "קדימה": [מעבר קדימה אל פרק ג]
text_210_menu indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_210_menu window=1000x800
pdf_210 page=11 next=20 last=null
pdf_210 back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=null forwardInTrailingActions=0
pdf_210 tooltip "חזרה למיקום הקודם"
pdf_210 tooltip "חזרה למיקום הקודם"
pdf_210 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_210 window=1000x800
bar by title "מסמך לדוגמה"
pdf_210 bar=Rect.fromLTRB(714.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=null
pdf_210 moreButtons=1
pdf_210_menu rows with "קדימה": [מעבר קדימה אל עמוד 20]
pdf_210_menu indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_210_menu window=1000x800
split width=925.0
360 ratio=0.39430449069003287
text_360 history back=null forward=60
text_360 back=Rect.fromLTRB(766.0, 52.0, 833.0, 92.0) forward=null forwardInTrailingActions=0
text_360 tooltip "חזרה למיקום הקודם"
text_360 tooltip "חזרה למיקום הקודם"
text_360 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_360 window=1000x800
bar by title "בראשית"
text_360 bar=Rect.fromLTRB(565.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(766.0, 52.0, 833.0, 92.0) forward=null
text_360 moreButtons=1
text_360_menu rows with "קדימה": [מעבר קדימה אל פרק ג]
text_360_menu indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_360_menu window=1000x800
pdf_360 page=11 next=20 last=null
pdf_360 back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=null forwardInTrailingActions=0
pdf_360 tooltip "חזרה למיקום הקודם"
pdf_360 tooltip "חזרה למיקום הקודם"
pdf_360 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_360 window=1000x800
bar by title "מסמך לדוגמה"
pdf_360 bar=Rect.fromLTRB(565.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=null
pdf_360 moreButtons=1
pdf_360_menu rows with "קדימה": [מעבר קדימה אל עמוד 20]
pdf_360_menu indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_360_menu window=1000x800
1200 ratio=null
text_1200 history back=null forward=60
text_1200 back=Rect.fromLTRB(1082.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(339.0, 48.0, 383.0, 88.0) forwardInTrailingActions=1
text_1200 tooltip "חזרה למיקום הקודם"
text_1200 tooltip "מעבר קדימה אל פרק ג"
text_1200 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_1200 window=1280x800
bar by title "בראשית"
text_1200 bar=Rect.fromLTRB(0.0, 40.0, 1205.0, 96.0) back=Rect.fromLTRB(1082.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(339.0, 48.0, 383.0, 88.0)
text_1200 moreButtons=1
pdf_1200 page=12 next=20 last=null
pdf_1200 back=Rect.fromLTRB(1105.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(360.0, 48.0, 404.0, 88.0) forwardInTrailingActions=1
pdf_1200 tooltip "חזרה למיקום הקודם"
pdf_1200 tooltip "מעבר קדימה אל עמוד 20"
pdf_1200 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_1200 window=1280x800
bar by title "מסמך לדוגמה"
pdf_1200 bar=Rect.fromLTRB(0.0, 40.0, 1205.0, 96.0) back=Rect.fromLTRB(1105.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(360.0, 48.0, 404.0, 88.0)
pdf_1200 moreButtons=1
finished
09:14:48 watching /tmp/shots_before
09:16:07 captured text_210 wid=8388611 size=1000x800
09:16:14 captured text_210_menu wid=8388611 size=1000x800
09:16:35 captured pdf_210 wid=8388611 size=1000x800
09:16:41 captured pdf_210_menu wid=8388611 size=1000x800
09:17:19 captured text_360 wid=8388611 size=1000x800
09:17:25 captured text_360_menu wid=8388611 size=1000x800
09:17:47 captured pdf_360 wid=8388611 size=1000x800
09:17:53 captured pdf_360_menu wid=8388611 size=1000x800
09:18:14 captured text_1200 wid=8388611 size=1280x800
09:18:29 captured pdf_1200 wid=8388611 size=1280x800
09:18:30 finished
```
## after log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
pdf=/root/shots/pdf7665/מסמך לדוגמה.pdf pages=40; text book=בראשית
split width=925.0
210 ratio=0.23001095290251916
text_210 history back=null forward=60
text_210 back=Rect.fromLTRB(545.0, 52.0, 612.0, 92.0) forward=null forwardInTrailingActions=0
text_210 tooltip "חזרה למיקום הקודם"
text_210 tooltip "מעבר קדימה אל פרק ג"
text_210 tooltip "חזרה למיקום הקודם"
text_210 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_210 window=1000x800
bar by title "בראשית"
text_210 bar=Rect.fromLTRB(714.0, 44.0, 921.0, 100.0) back=null forward=null
text_210 moreButtons=1
text_210_menu rows with "קדימה": [מעבר קדימה אל פרק ג]
text_210_menu indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_210_menu window=1000x800
pdf_210 page=11 next=20 last=null
pdf_210 back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=null forwardInTrailingActions=0
pdf_210 tooltip "חזרה למיקום הקודם"
pdf_210 tooltip "מעבר קדימה אל עמוד 20"
pdf_210 tooltip "חזרה למיקום הקודם"
pdf_210 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_210 window=1000x800
bar by title "מסמך לדוגמה"
pdf_210 bar=Rect.fromLTRB(714.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=null
pdf_210 moreButtons=1
pdf_210_menu rows with "קדימה": [מעבר קדימה אל עמוד 20]
pdf_210_menu indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_210_menu window=1000x800
split width=925.0
360 ratio=0.39430449069003287
text_360 history back=null forward=60
text_360 back=Rect.fromLTRB(766.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(714.0, 52.0, 758.0, 92.0) forwardInTrailingActions=0
text_360 tooltip "חזרה למיקום הקודם"
text_360 tooltip "מעבר קדימה אל פרק ג"
text_360 tooltip "חזרה למיקום הקודם"
text_360 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_360 window=1000x800
bar by title "בראשית"
text_360 bar=Rect.fromLTRB(565.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(766.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(714.0, 52.0, 758.0, 92.0)
text_360 moreButtons=1
pdf_360 page=11 next=20 last=null
pdf_360 back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0) forwardInTrailingActions=0
pdf_360 tooltip "חזרה למיקום הקודם"
pdf_360 tooltip "מעבר קדימה אל עמוד 20"
pdf_360 tooltip "חזרה למיקום הקודם"
pdf_360 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_360 window=1000x800
bar by title "מסמך לדוגמה"
pdf_360 bar=Rect.fromLTRB(565.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0)
pdf_360 moreButtons=1
1200 ratio=null
text_1200 history back=null forward=60
text_1200 back=Rect.fromLTRB(1082.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(1030.0, 48.0, 1074.0, 88.0) forwardInTrailingActions=0
text_1200 tooltip "חזרה למיקום הקודם"
text_1200 tooltip "מעבר קדימה אל פרק ג"
text_1200 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready text_1200 window=1280x800
bar by title "בראשית"
text_1200 bar=Rect.fromLTRB(0.0, 40.0, 1205.0, 96.0) back=Rect.fromLTRB(1082.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(1030.0, 48.0, 1074.0, 88.0)
text_1200 moreButtons=1
pdf_1200 page=12 next=20 last=null
pdf_1200 back=Rect.fromLTRB(1105.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(1053.0, 48.0, 1097.0, 88.0) forwardInTrailingActions=0
pdf_1200 tooltip "חזרה למיקום הקודם"
pdf_1200 tooltip "מעבר קדימה אל עמוד 20"
pdf_1200 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_1200 window=1280x800
bar by title "מסמך לדוגמה"
pdf_1200 bar=Rect.fromLTRB(0.0, 40.0, 1205.0, 96.0) back=Rect.fromLTRB(1105.0, 48.0, 1149.0, 88.0) forward=Rect.fromLTRB(1053.0, 48.0, 1097.0, 88.0)
pdf_1200 moreButtons=1
finished
09:29:14 watching /tmp/shots_after
09:30:45 captured text_210 wid=8388611 size=1000x800
09:30:51 captured text_210_menu wid=8388611 size=1000x800
09:31:13 captured pdf_210 wid=8388611 size=1000x800
09:31:18 captured pdf_210_menu wid=8388611 size=1000x800
09:31:56 captured text_360 wid=8388611 size=1000x800
09:32:17 captured pdf_360 wid=8388611 size=1000x800
09:32:38 captured text_1200 wid=8388611 size=1280x800
09:32:53 captured pdf_1200 wid=8388611 size=1280x800
09:32:53 finished
```
