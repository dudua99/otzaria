DONE

# 7665r3 — צילומים מהאפליקציה האמיתית

- Ubuntu 24.04 native (cloud), Flutter 3.50.1, WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (SHOTS.md recipe), clang-14, JDK 17.
- Xvfb :99 1920x1080 + openbox, LANG=he_IL.UTF-8, DPR 1. Text scale via platformDispatcher.textScaleFactorTestValue (1.3 and 1.0), logged from MediaQuery (textScale=1.3).
- BEFORE = PR head d03495da60 (feat/reader-forward-next-to-back-7665-r2); AFTER = e1a298944 (+ test cbe7da681 + fix e1a298944).
- Library v41-20261126162443 (sha256 verified: parts 9ab3a8f4…, ae0cd413…, whole f768b8f8…). No search index.
- Shots: qa-shots/7665r3 @ 6d1fd6846b8a3055cc143934068a6f973b5fcd1e
- States: (1) PDF in a split tab, PDF pane AppTopBar width measured 256 (ratio 0.2848 of split width 925-12), forward history active, x1.3 and x1.0; (2) PDF in a single tab at the minimum window 420x800, forward active, x1.3 and x1.0.
- Result: before vs after pixel-identical, AE=0 for all 4 full windows and the top-bar crops; [SHOTS] logs identical (diff empty apart from ready/finished lines).

## Finding (important for the review)
In the real app a split pane is always built with isInCombinedView: isSplit (lib/tabs/reading_screen.dart, _buildPaneContent), and PdfBookScreen._buildPdfCenter returns the title alone when isInCombinedView. So in a real split pane there is NO page-number field and no ReaderNavCenter — logged: pageNumberDisplay=null navCenter=null at 256 before AND after. The drag handle (PaneDragHandleScope enabled: isSplit) and the page field never appear together; the maintainer's scenario (drag handle + page field at 248–264) exists only in the widget-test fixture (pdf_page_keys_test pumpBook(paneWidth:) builds PdfBookScreen with isInCombinedView=false inside PaneDragHandleScope).
Single tab: the minimum window is 420 (WindowPersistence.minSize); there the bar is 420 wide and the field keeps 71 px with "קדימה" inline (174–245 at x1.3), before and after.
- The 256 split shots show the "אינדוקס ספרים" corner toast (auto-index setting applied after start; accepted by the owner per SHOTS.md); it is identical before/after and away from the top bar.

## PNGs
- after_pdf_256_x1.0.png 1000x800
- after_pdf_256_x1.3.png 1000x800
- after_pdf_single_x1.0.png 420x800
- after_pdf_single_x1.3.png 420x800
- before_pdf_256_x1.0.png 1000x800
- before_pdf_256_x1.3.png 1000x800
- before_pdf_single_x1.0.png 420x800
- before_pdf_single_x1.3.png 420x800
- crop_topbar_pdf_256_x1.0.png 256x112
- crop_topbar_pdf_256_x1.3.png 256x112
- crop_topbar_pdf_single_x1.0.png 420x88
- crop_topbar_pdf_single_x1.3.png 420x88

## before log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
pdf=/root/shots/pdf7665/מסמך לדוגמה.pdf pages=40; text book=בראשית
split width=925.0
scale=1.3 attempt=0 ratio=0.2836801752464403 pdf bar width=255.0
scale=1.3 attempt=1 ratio=0.28479264652191655 pdf bar width=256.0
pdf_256_x1.3 no-history field=null hittable=0
pdf_256_x1.3 no-history textScale=1.3 pageNumberDisplay=null navCenter=null tips=[גרור אל שורת הכרטיסיות כדי להחזיר לכרטיסייה נפרדת, חזרה למיקום הקודם, עוד פעולות]
pdf_256_x1.3 page=11 next=20
pdf_256_x1.3 with-forward field=null hittable=0
pdf_256_x1.3 with-forward textScale=1.3 pageNumberDisplay=null navCenter=null tips=[גרור אל שורת הכרטיסיות כדי להחזיר לכרטיסייה נפרדת, חזרה למיקום הקודם, מעבר קדימה אל עמוד 20, עוד פעולות]
pdf_256_x1.3 back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0) forwardInTrailingActions=0
pdf_256_x1.3 tooltip "חזרה למיקום הקודם"
pdf_256_x1.3 tooltip "מעבר קדימה אל עמוד 20"
pdf_256_x1.3 tooltip "חזרה למיקום הקודם"
pdf_256_x1.3 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_256_x1.3 window=1000x800
bar by title "מסמך לדוגמה"
pdf_256_x1.3 bar=Rect.fromLTRB(665.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0)
pdf_256_x1.3 moreButtons=1
scale=1.0 attempt=0 ratio=0.2836801752464403 pdf bar width=255.0
scale=1.0 attempt=1 ratio=0.28479264652191655 pdf bar width=256.0
pdf_256_x1.0 no-history field=null hittable=0
pdf_256_x1.0 no-history textScale=1.0 pageNumberDisplay=null navCenter=null tips=[גרור אל שורת הכרטיסיות כדי להחזיר לכרטיסייה נפרדת, חזרה למיקום הקודם, עוד פעולות]
pdf_256_x1.0 page=11 next=20
pdf_256_x1.0 with-forward field=null hittable=0
pdf_256_x1.0 with-forward textScale=1.0 pageNumberDisplay=null navCenter=null tips=[גרור אל שורת הכרטיסיות כדי להחזיר לכרטיסייה נפרדת, חזרה למיקום הקודם, מעבר קדימה אל עמוד 20, עוד פעולות]
pdf_256_x1.0 back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0) forwardInTrailingActions=0
pdf_256_x1.0 tooltip "חזרה למיקום הקודם"
pdf_256_x1.0 tooltip "מעבר קדימה אל עמוד 20"
pdf_256_x1.0 tooltip "חזרה למיקום הקודם"
pdf_256_x1.0 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_256_x1.0 window=1000x800
bar by title "מסמך לדוגמה"
pdf_256_x1.0 bar=Rect.fromLTRB(665.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0)
pdf_256_x1.0 moreButtons=1
pdf_single_x1.3 window=420.0x800.0 bar=Rect.fromLTRB(0.0, 64.0, 420.0, 108.0) no-history field=Rect.fromLTRB(214.0, 70.0, 285.3, 102.0)
pdf_single_x1.3 with-forward field=Rect.fromLTRB(174.0, 70.0, 245.3, 102.0)
pdf_single_x1.3 back=Rect.fromLTRB(330.0, 68.0, 370.0, 104.0) forward=Rect.fromLTRB(286.0, 68.0, 326.0, 104.0) forwardInTrailingActions=0
pdf_single_x1.3 tooltip "חזרה למיקום הקודם"
pdf_single_x1.3 tooltip "מעבר קדימה אל עמוד 20"
pdf_single_x1.3 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_single_x1.3 window=420x800
bar by title "מסמך לדוגמה"
pdf_single_x1.3 bar=Rect.fromLTRB(0.0, 64.0, 420.0, 108.0) back=Rect.fromLTRB(330.0, 68.0, 370.0, 104.0) forward=Rect.fromLTRB(286.0, 68.0, 326.0, 104.0)
pdf_single_x1.3 moreButtons=1
pdf_single_x1.0 window=420.0x800.0 bar=Rect.fromLTRB(0.0, 64.0, 420.0, 108.0) no-history field=Rect.fromLTRB(214.0, 70.0, 276.3, 102.0)
pdf_single_x1.0 with-forward field=Rect.fromLTRB(174.0, 70.0, 236.3, 102.0)
pdf_single_x1.0 back=Rect.fromLTRB(330.0, 68.0, 370.0, 104.0) forward=Rect.fromLTRB(286.0, 68.0, 326.0, 104.0) forwardInTrailingActions=0
pdf_single_x1.0 tooltip "חזרה למיקום הקודם"
pdf_single_x1.0 tooltip "מעבר קדימה אל עמוד 20"
pdf_single_x1.0 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_single_x1.0 window=420x800
bar by title "מסמך לדוגמה"
pdf_single_x1.0 bar=Rect.fromLTRB(0.0, 64.0, 420.0, 108.0) back=Rect.fromLTRB(330.0, 68.0, 370.0, 104.0) forward=Rect.fromLTRB(286.0, 68.0, 326.0, 104.0)
pdf_single_x1.0 moreButtons=1
finished
```
## after log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
pdf=/root/shots/pdf7665/מסמך לדוגמה.pdf pages=40; text book=בראשית
split width=925.0
scale=1.3 attempt=0 ratio=0.2836801752464403 pdf bar width=255.0
scale=1.3 attempt=1 ratio=0.28479264652191655 pdf bar width=256.0
pdf_256_x1.3 no-history field=null hittable=0
pdf_256_x1.3 no-history textScale=1.3 pageNumberDisplay=null navCenter=null tips=[גרור אל שורת הכרטיסיות כדי להחזיר לכרטיסייה נפרדת, חזרה למיקום הקודם, עוד פעולות]
pdf_256_x1.3 page=11 next=20
pdf_256_x1.3 with-forward field=null hittable=0
pdf_256_x1.3 with-forward textScale=1.3 pageNumberDisplay=null navCenter=null tips=[גרור אל שורת הכרטיסיות כדי להחזיר לכרטיסייה נפרדת, חזרה למיקום הקודם, מעבר קדימה אל עמוד 20, עוד פעולות]
pdf_256_x1.3 back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0) forwardInTrailingActions=0
pdf_256_x1.3 tooltip "חזרה למיקום הקודם"
pdf_256_x1.3 tooltip "מעבר קדימה אל עמוד 20"
pdf_256_x1.3 tooltip "חזרה למיקום הקודם"
pdf_256_x1.3 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_256_x1.3 window=1000x800
bar by title "מסמך לדוגמה"
pdf_256_x1.3 bar=Rect.fromLTRB(665.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0)
pdf_256_x1.3 moreButtons=1
scale=1.0 attempt=0 ratio=0.2836801752464403 pdf bar width=255.0
scale=1.0 attempt=1 ratio=0.28479264652191655 pdf bar width=256.0
pdf_256_x1.0 no-history field=null hittable=0
pdf_256_x1.0 no-history textScale=1.0 pageNumberDisplay=null navCenter=null tips=[גרור אל שורת הכרטיסיות כדי להחזיר לכרטיסייה נפרדת, חזרה למיקום הקודם, עוד פעולות]
pdf_256_x1.0 page=11 next=20
pdf_256_x1.0 with-forward field=null hittable=0
pdf_256_x1.0 with-forward textScale=1.0 pageNumberDisplay=null navCenter=null tips=[גרור אל שורת הכרטיסיות כדי להחזיר לכרטיסייה נפרדת, חזרה למיקום הקודם, מעבר קדימה אל עמוד 20, עוד פעולות]
pdf_256_x1.0 back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0) forwardInTrailingActions=0
pdf_256_x1.0 tooltip "חזרה למיקום הקודם"
pdf_256_x1.0 tooltip "מעבר קדימה אל עמוד 20"
pdf_256_x1.0 tooltip "חזרה למיקום הקודם"
pdf_256_x1.0 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_256_x1.0 window=1000x800
bar by title "מסמך לדוגמה"
pdf_256_x1.0 bar=Rect.fromLTRB(665.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0)
pdf_256_x1.0 moreButtons=1
pdf_single_x1.3 window=420.0x800.0 bar=Rect.fromLTRB(0.0, 64.0, 420.0, 108.0) no-history field=Rect.fromLTRB(214.0, 70.0, 285.3, 102.0)
pdf_single_x1.3 with-forward field=Rect.fromLTRB(174.0, 70.0, 245.3, 102.0)
pdf_single_x1.3 back=Rect.fromLTRB(330.0, 68.0, 370.0, 104.0) forward=Rect.fromLTRB(286.0, 68.0, 326.0, 104.0) forwardInTrailingActions=0
pdf_single_x1.3 tooltip "חזרה למיקום הקודם"
pdf_single_x1.3 tooltip "מעבר קדימה אל עמוד 20"
pdf_single_x1.3 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_single_x1.3 window=420x800
bar by title "מסמך לדוגמה"
pdf_single_x1.3 bar=Rect.fromLTRB(0.0, 64.0, 420.0, 108.0) back=Rect.fromLTRB(330.0, 68.0, 370.0, 104.0) forward=Rect.fromLTRB(286.0, 68.0, 326.0, 104.0)
pdf_single_x1.3 moreButtons=1
pdf_single_x1.0 window=420.0x800.0 bar=Rect.fromLTRB(0.0, 64.0, 420.0, 108.0) no-history field=Rect.fromLTRB(214.0, 70.0, 276.3, 102.0)
pdf_single_x1.0 with-forward field=Rect.fromLTRB(174.0, 70.0, 236.3, 102.0)
pdf_single_x1.0 back=Rect.fromLTRB(330.0, 68.0, 370.0, 104.0) forward=Rect.fromLTRB(286.0, 68.0, 326.0, 104.0) forwardInTrailingActions=0
pdf_single_x1.0 tooltip "חזרה למיקום הקודם"
pdf_single_x1.0 tooltip "מעבר קדימה אל עמוד 20"
pdf_single_x1.0 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_single_x1.0 window=420x800
bar by title "מסמך לדוגמה"
pdf_single_x1.0 bar=Rect.fromLTRB(0.0, 64.0, 420.0, 108.0) back=Rect.fromLTRB(330.0, 68.0, 370.0, 104.0) forward=Rect.fromLTRB(286.0, 68.0, 326.0, 104.0)
pdf_single_x1.0 moreButtons=1
finished
14:04:54 watching /tmp/shots_after
14:08:26 captured pdf_256_x1.3 wid=8388611 size=1000x800
14:09:03 captured pdf_256_x1.0 wid=8388611 size=1000x800
14:09:19 captured pdf_single_x1.3 wid=8388611 size=420x800
14:09:34 captured pdf_single_x1.0 wid=8388611 size=420x800
14:09:35 finished
```
