DONE

# 7665r4 — צילומים מהאפליקציה האמיתית

- Ubuntu 24.04 native (cloud), Flutter 3.50.1, WPE 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (SHOTS.md recipe), clang-14, JDK 17.
- Xvfb :99 1920x1080 + openbox, LANG=he_IL.UTF-8, DPR 1, text scale 1.3 (platformDispatcher.textScaleFactorTestValue).
- BEFORE = e1a298944 (round 3 head), AFTER = c8ca56a08 (bcb38f05c test + c8ca56a08 fix).
- Library v41-20261126162443 (sha256 verified: parts 9ab3a8f4…, ae0cd413…, whole f768b8f8…). No search index.
- States: (1) PDF in a split tab, PDF pane bar width 256, forward history active; (2) PDF in a single tab, window 448x800 (bar 448), forward active.
- Result: top-bar crops pixel-identical (AE=0) before/after in both states. Full windows differ only by the "אינדוקס ספרים" corner toast that was on screen in BEFORE (owner accepted per SHOTS.md). [SHOTS] logs identical apart from the indexing line.
- Real app at 448: "קדימה" is inline (314–354) next to "חזרה" (358–398) BEFORE and AFTER; field 214–285. The 424–472 regression of round 3 shows only in the widget-test fixture (drag handle + page field together), which the real app never builds (split pane → isInCombinedView, no field).

## PNGs
- after_pdf_256_x1.3.png 1000x800
- after_pdf_448_x1.3.png 448x800
- before_pdf_256_x1.3.png 1000x800
- before_pdf_448_x1.3.png 448x800
- crop_topbar_pdf_256_x1.3.png 256x224
- crop_topbar_pdf_448_x1.3.png 448x176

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
pdf_256_x1.3 indexing=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=1 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_256_x1.3 window=1000x800
bar by title "מסמך לדוגמה"
pdf_256_x1.3 bar=Rect.fromLTRB(665.0, 44.0, 921.0, 100.0) back=Rect.fromLTRB(789.0, 52.0, 833.0, 92.0) forward=Rect.fromLTRB(737.0, 52.0, 781.0, 92.0)
pdf_256_x1.3 moreButtons=1
pdf_448_x1.3 window=448.0x800.0 bar=Rect.fromLTRB(0.0, 64.0, 448.0, 108.0) no-history field=Rect.fromLTRB(254.0, 70.0, 325.3, 102.0)
pdf_448_x1.3 with-forward field=Rect.fromLTRB(214.0, 70.0, 285.3, 102.0)
pdf_448_x1.3 back=Rect.fromLTRB(358.0, 68.0, 398.0, 104.0) forward=Rect.fromLTRB(314.0, 68.0, 354.0, 104.0) forwardInTrailingActions=0
pdf_448_x1.3 tooltip "חזרה למיקום הקודם"
pdf_448_x1.3 tooltip "מעבר קדימה אל עמוד 20"
pdf_448_x1.3 indexing=[אינדוקס ספרים, התוכנה בתהליך אינדוקס] progress=1 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_448_x1.3 window=448x800
bar by title "מסמך לדוגמה"
pdf_448_x1.3 bar=Rect.fromLTRB(0.0, 64.0, 448.0, 108.0) back=Rect.fromLTRB(358.0, 68.0, 398.0, 104.0) forward=Rect.fromLTRB(314.0, 68.0, 354.0, 104.0)
pdf_448_x1.3 moreButtons=1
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
pdf_448_x1.3 window=448.0x800.0 bar=Rect.fromLTRB(0.0, 64.0, 448.0, 108.0) no-history field=Rect.fromLTRB(254.0, 70.0, 325.3, 102.0)
pdf_448_x1.3 with-forward field=Rect.fromLTRB(214.0, 70.0, 285.3, 102.0)
pdf_448_x1.3 back=Rect.fromLTRB(358.0, 68.0, 398.0, 104.0) forward=Rect.fromLTRB(314.0, 68.0, 354.0, 104.0) forwardInTrailingActions=0
pdf_448_x1.3 tooltip "חזרה למיקום הקודם"
pdf_448_x1.3 tooltip "מעבר קדימה אל עמוד 20"
pdf_448_x1.3 indexing=[] progress=0 snackbars=0 rail=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready pdf_448_x1.3 window=448x800
bar by title "מסמך לדוגמה"
pdf_448_x1.3 bar=Rect.fromLTRB(0.0, 64.0, 448.0, 108.0) back=Rect.fromLTRB(358.0, 68.0, 398.0, 104.0) forward=Rect.fromLTRB(314.0, 68.0, 354.0, 104.0)
pdf_448_x1.3 moreButtons=1
finished
```
