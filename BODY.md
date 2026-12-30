# perf30-shape: תצוגת טורים ("צורת הדף") במחשב חלש

**תוצאה: אין שינוי קוד.** הפריים הארוך עובר 150ms בשתי פעולות, אבל רובו פריסת טקסט של השורות, שהמשימה מוציאה מהכלל. כל עבודה אחרת של האפליקציה בפריימים האלה היא 5% לכל היותר. אין מועמד שיכול לתת 20%.

## מה תוקן בתרחיש
התרחיש של perf30-weak לחץ על "צורת הדף". זה מצב הדף התלמודי (TalmudDafView), שהנתונים שלו לא נמצאים בספרייה v44 (כמו שכתוב ב-btn-comm2), ולכן השורה לא נמצאה. "צורת הדף" של המשימה היא PageShapeScreen ‏(page_shape_screen.dart), שבתפריט "בחר תצוגה" נקראת **"תצוגת טורים"**. כתבתי תרחיש חדש, `shape_test.dart` (ב-wip/fix-perf30-shape, לא ל-PR):
- **open page shape**: ברכות, התפריט "בחר תצוגה" נפתח ב-setup, והלחיצה על "תצוגת טורים" נמדדת.
- **page shape scroll columns**: ‏40 צעדי גלגלת של 300px מעל הטור הראשי (הטורים זזים יחד).
- "מעבר עמוד" ב-PageDown נכשל בכלי ("Null check" בשליחת המקש מתוך integration_test), ולכן לא נמדד. במקומו נוסף **switch to page shape tab** (חזרה ללשונית בתצוגת טורים מלשונית אחרת). הוא נמדד רק ב-normal: פריים ארוך 19 עד 25ms, עצירת UI 37 עד 52ms.

## שיטה
- upstream/dev ‏bcaafd11b, בניית profile ללינוקס, Xvfb בגודל 1280x800, ממשק בעברית, ספרייה v44-20261218123905 (מסד + lexical, בלי אינדקס, והאינדוקס האוטומטי כבוי בכלי).
- הכלי: action probe של perf/action-probe-btn @ f1509e686, עם `--cpu weak`: ‏cgroup v1, ‏40% מליבה אחת, 4G, וה-raster וה-llvmpipe מחוץ למכסה (כמו perf30-weak ויחידות ה-btn).
- 3 הפעלות, ובכל אחת פעם קרה ועוד שתי חמות. כלומר 9 דגימות לכל פעולה (3 קרות + 6 חמות).
- פרופיל CPU: מתוך האפליקציה, דרך ה-VM service ‏(setFlag profiler + getCpuSamples לחלון של הפעולה), ב-normal, ‏3 חזרות לכל פעולה. סיננתי את הדגימות של ה-sampler של הכלי (קריאות /proc), כי הן כ-70% מהחלון.
- הערה: בכלי ה-semantics דלוק (ברירת המחדל של testWidgets), והוא כ-18% מעבודת הפריים בגלילה. משתמש בלי קורא מסך לא משלם את זה.

## תוצאות (חלש), TABLE.tsv
| פעולה | שלב | פריים ארוך, חציון / מקסימום (ms) | עצירת UI (ms) | תוכן (ms) |
|---|---|---|---|---|
| פתיחת תצוגת טורים | קרה (3) | 130 / 197 | 293 | 169 |
| פתיחת תצוגת טורים | חמה (6) | 10 / 69 | 53 | 130 |
| גלילת הטורים | קרה (3) | 149 / 168 | 226 | 387 |
| גלילת הטורים | חמה (6) | 143 / 196 | 253 | 374 |

## מה יש בפריימים הארוכים (פרופיל, normal)
- **גלילה:** פריסה כ-33%, ובתוכה `_RenderSelectionFillParagraph.performLayout` ‏12.5 עד 14.7%, ו-`_NativeParagraph._layout` ‏10% self. זו פריסת הטקסט של השורות שנכנסות למסך. בנייה מחדש כ-27% (SmartTextWidget / buildReaderLineSpec / ‏_lineHtml, ‏2 עד 4% כל אחד), ו-semantics כ-18% (רק בכלי). פריטים של האפליקציה שאינם טקסט:
  - `_AdaptiveTopBarLayout.performLayout`: ‏3.1 עד 3.7%. הסרגל העליון נפרס שוב בזמן הגלילה.
  - `isTextInputFocusNode` / `_hasQuillEditorAncestor` / `_isTextInputWidget` ‏(simple_text_viewer.dart): ‏1 עד 1.8%.
  - `SessionContextSnapshot.record`: ‏1.2 עד 1.5%.
  - `_RenderWheelSignalInterceptor.hitTest`: ‏1 עד 1.6%.
- **פתיחה (קרה):** ‏`_RenderSelectionFillParagraph.performLayout` ‏12.6%. ‏`ReadingExtentEstimates._refresh` (‏`_countChunks` / ‏`visibleReadingCharCount`) ‏5.1%. ‏`_linkFromRow` (טעינת קישורים) 5.5%. ‏`DictionaryLookupRepository._loadLaazLinksInternal` ‏2.6%.

## למה אין commit
כלל round29 דורש 20% לפחות מפריים ארוך, בלי לגעת בפריסת הטקסט. הפריט הגדול ביותר שאינו טקסט הוא 5.5% (טעינת הקישורים בפתיחה קרה, וזה בקבצים של PR #7939 שלנו), ואחריו ReadingExtentEstimates עם 5.1%. בגלילה הסרגל העליון הוא 3.7%. גם אם מסירים כל אחד מהם לגמרי, החיסכון רחוק מ-20%. page_shape_screen.dart ו-simple_text_viewer.dart נמצאים ב-PRs פתוחים של אחרים, ולא נגעתי בהם.

## לסקירה בהמשך (לא נמדד A/B)
- למה הסרגל העליון (`_AdaptiveTopBarLayout`) נפרס שוב בכל פריים של גלילה בתצוגת טורים: אם שום דבר בו לא משתנה, זה כ-3.5% מהגלילה.
- `ReadingExtentEstimates._refresh` רץ סינכרונית על חוט ה-UI בפתיחת התצוגה (5%). כבר נמדד כ-1.2% בפתיחת ספר רגילה (perf30-weak).

## שחזור
wip/fix-perf30-shape @ 06d457885: ‏shape_test.dart (מעתיקים ל-integration_test/action_probe/; בבנייה עם `--dart-define=SHAPE_PROFILE=true` הוא מדפיס `[PROF]` עם INCL/SELF/APP), ‏shape-dev.tsv, ‏weak-run{1,2,3}-app.log, ‏prof/ (שתי ריצות פרופיל), ‏TABLE.tsv.
```
git checkout origin/perf/action-probe-btn -- tool/perf_probe integration_test
cp shape_test.dart integration_test/action_probe/
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/shape_test.dart --cpu weak --runs 3 --warm 2 --out shape.tsv
```
