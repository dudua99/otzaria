## מה המשתמש עושה

מייצא "תיקון קוראים" ל-PDF. לכל עמוד בייצוא, `TikkunPdfExporter._layoutOffscreen` בונה עץ ווידג'טים מחוץ למסך, מפרסס אותו ואוסף ממנו את הטקסט.

## הבעיה

בסוף כל עמוד הקוד אמור לפרק את העץ (ההערה בקוד: "פירוק העץ"), אבל הפירוק לא קורה. `RenderObjectToWidgetAdapter.attachToRenderTree(owner, element)` עם element קיים רק מסמן `markNeedsBuild`, ו-`finalizeTree` לא בונה. לכן העץ של כל עמוד נשאר מחובר: אף State, ‏Ticker או TextPainter שבו לא עובר dispose. בנוסף, ה-`FocusManager` שנוצר לכל עמוד נשאר בדסקטופ רשום כ-observer של `WidgetsBinding` לתמיד. כל עמוד שיוצא מוסיף עוד אחד, וכל שינוי lifecycle של החלון קורא לכולם. המצב הזה קיים מאז 08a8aefd3.

## מספרים (ספירה מדויקת, אותה בדיקה ב-dev ובענף)

ייצוא של 3 עמודים, בפלטפורמת Windows:

| | dev | ענף |
|---|---|---|
| אובייקטים שנשארו בלי dispose | 1425 | 3 (שורש העץ בלבד) |
| מתוכם TextPainter | 317 | 0 |
| מתוכם elements / render objects | 673 / 381 | 3 / 0 |
| FocusManager שנשארו רשומים ב-WidgetsBinding (חיים גם אחרי GC מלא) | 3 | 0 |

שחזור: `flutter test test/tools/tikkun_korim/export/tikkun_export_offscreen_dispose_test.dart`. על dev הבדיקה נכשלת ומדפיסה את הספירה לפי סוג.

## מה שונה

ב-`finally` של `_layoutOffscreen`:
- `buildScope(element)` לפני `finalizeTree()`, כך שהעץ אכן מתפרק ו-dispose רץ.
- dispose ל-`FocusManager`, ל-`RenderView`, ל-`PipelineOwner` ול-boundary של העמוד.

## למה שום דבר אחר לא משתנה

הפירוק קורה אחרי `action(boundary)`, כלומר אחרי שכל הטקסט והגבולות כבר נאספו. ה-PDF זהה. כל בדיקות הייצוא הקיימות (תוכן, גבולות שורות, וו קטיעה, כותרות) עוברות כמו קודם.

שורות נטו ב-lib: ‎+7.

Refs #1692

## בדיקות

`flutter test -j 1 test/tools/tikkun_korim`:
- ענף: 589 עברו, 1 דולגה, 0 נכשלו
- dev: ‏588 עברו, 1 דולגה, 1 נכשלה (הבדיקה החדשה: על dev נשארים יותר מ-1,400 אובייקטים בלי dispose)

הפלט זהה: בדקתי את כל הפעולות שהייצוא אוסף (טקסט, גופן, מיקום, קו בסיס, חיתוך ומלבנים) לאסתר כולה ולבראשית (300 שורות), בשני מצבי הייצוא ובשלוש בחירות הטורים. ה-sha256 של 12 התוצאות זהה בין dev לענף. זמן הייצוא לא גדל (חציון של 5 ריצות, בתוך הרעש).

`dart analyze` ו-`dart format` על הקבצים שנגעתי בהם: נקי.

<!-- SUITE -->
