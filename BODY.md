## מה המשתמש עושה
מדפיס ספר ארוך או שומר אותו כ-PDF. לפני שהתצוגה המקדימה מופיעה, וגם בכל שינוי של גופן, גודל, שוליים או כיוון, הספר כולו נפרס מחדש ב-isolate. זה השלב הארוך בפעולה: בספר של 5,000 שורות בניית הבלוקים לוקחת 4% מהזמן, והפריסה 95%.

## מה היה איטי
פרופיל מעבד של הפריסה (MultiPage + ShapedText, כמו ב-`_renderBlocksToPdf`) הראה ש-31% מהזמן הולכים לביטוי אחד: `ShapedTextLayout._ltrPart`. ‏`_shapeParts` מריץ אותו על כל מילה שיש בה אות עברית, כדי למצוא בתוכה מספר או מילה לועזית (`ב-10:30`, `ה-PDF`). זה ביטוי unicode עם lookahead לכל תו, ורוב המילים בספר הן עברית בלבד, שבהן הוא לא מוצא כלום.

## מה שונה
לפני הביטוי בודקים אם יש במילה ספרה או אות לטינית (אותה קבוצת תווים שהביטוי בנוי עליה). בלי תו כזה הביטוי לא יכול להתאים, והמילה חוזרת שלמה, כמו קודם. התוצאה זהה לכל מילה: הבדיקה היא תנאי הכרחי להתאמה, ולא משנה את הביטוי.

## מספרים
| מה נמדד | לפני | אחרי |
|---|---|---|
| ספירה: סריקות `_ltrPart` בפסקה של 40 מילים עבריות | 40 | 0 |
| AOT (כמו גרסה מותקנת), פריסה + כתיבה של 3,000 פסקאות (488 עמודים), חציון 10 הרצות | 995 ms | 704 ms (‏-29%) |
| אותו דבר, שלב הפריסה בלבד | 557 ms | 261 ms (‏-53%) |
| מסך ההדפסה (בדיקת ווידג'ט, debug), ספר של 5,000 שורות, שלב הפריסה, חציון 5 | 4,640 ms | 3,705 ms (‏-20%) |

איך נמדד: `bench/print_layout_bench.dart` ב-prbody (מריצים מתיקיית הפרויקט: `dart build cli -t <file> -o out && N=3000 out/bundle/bin/print_layout_bench`; לפני = הקובץ מ-92d1f480a). הפרופיל: `bench/print_layout_profile.dart` עם `dart run --enable-vm-service=0 --disable-service-auth-codes`. המסך: `bench/print_open_bench_test.dart` עם Stopwatch זמני סביב `_renderBlocksToPdf` (לא בענף).

שורות ב-lib: ‏+13 (מתוכן 4 מונה `@visibleForTesting` לבדיקה, כמו `CopyUtils.debugHtmlParseCount`).

## למה שום דבר אחר לא משתנה
הביטוי עצמו לא השתנה, והוא עדיין רץ על כל מילה שיש בה ספרה או אות לטינית. מילה בלי תו כזה הייתה חוזרת שלמה גם קודם (אין התאמה, והשארית היא המילה כולה). הבדיקות הקיימות של מספרים בתוך מילה עברית (`ב-10:30`, `מ-16.1°`, `PDF-ים`, `(ב-7)`) עוברות בלי שינוי.

Refs #1692

## בדיקות
- בדיקה חדשה: `test/printing/shaped_text/shaped_text_layout_test.dart` — "Hebrew words alone are not scanned for a number or a Latin word" (נכשלת על הבסיס: ‏Expected 0, Actual 40).
- `flutter test -j 1` על test/printing, ‏test/divine_names/divine_name_line_break_test.dart, ‏test/tools/calendar/helpers, ‏test/tools/calendar/widgets/calendar_meal_times_panel_test.dart, ‏test/tools/tikkun_korim/export, ‏test/tzurat_hadaf/daf_print_{pdf,vector_fidelity,checked,range}_test.dart, ‏test/theme/app_tokens_border_widths_test.dart (כל מה שמייבא את קבצי shaped_text או את המדפיסים שמשתמשים בהם):
  - ענף: 862 עברו, 0 נכשלו.
  - בסיס (0b92e019e): ‏861 עברו, 0 נכשלו.
- `dart analyze` ו-`dart format` נקיים בקבצים שנגעו; `dart tool/ui_lint_cli.dart` בלי הפרה חדשה.
- שוויון פלט (בדיקת QA זמנית, לא בענף): 406 פסקאות (6 קבועות עם ספרות ערביות-הודיות, ספרות ברוחב מלא, ², ḥ, קירילית, יוונית, ארמנית, סימנים מצרפים, ₪/$/°/%, אותיות מצגת עבריות וערביות, ו-400 אקראיות מאלפבית מעורב), בשני כיווני פסקה ובכל ארבעת היישורים, עם גופן גיבוי: 3,248 פריסות, הפלט (טקסט, גליפים, מיקומים, רוחב שורות) זהה בית בבית בין הבסיס לענף.
- מדידה נוספת של QA (JIT, בדיקה זמנית): 1,500 פסקאות של 30 מילים מנוקדות עם מעט ספרות, יישור לשני הצדדים, חציון 7 הרצות: 113 ms לפני, 55 ms אחרי.

<!-- SUITE -->
