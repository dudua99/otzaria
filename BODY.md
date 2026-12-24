## מה המשתמש עושה

מסמן טקסט בקורא ולוחץ Ctrl+C (או "העתק את כל הפסקה"), כשבהגדרות ההעתקה מופעל "שם הספר והנתיב". ההעתקה מוסיפה לטקסט את שם הספר ואת שרשרת הכותרות שמעליו.

## מה היה איטי

`CopyUtils.extractCurrentPath` מחפש קודם את הכותרות בשורות הטעונות שמעל השורה המועתקת. כשלא נמצאה שם כותרת ברמה 2 (שורה שלפני הכותרת הראשונה, ספר שכותרותיו מרמה 3 ומטה, או ספר גדול שנפתח בתצוגה מקדימה ושורות מעליו עוד לא נטענו), הפונקציה קראה את **עץ הכותרות כולו** מהמסד מחדש (`book.tableOfContents` ← `loadBookToc`), אף שהקורא כבר מחזיק את אותו עץ ב-`TextBookLoaded.tableOfContents`.

- הזמן עד שהטקסט מגיע ללוח, מיקרופדיה תלמודית (32,857 כותרות), שורה שהכותרות שמעליה עוד לא נטענו: **212 מ"ש** (ליבה אחת: 200 מ"ש). אחרי התיקון: **52 מ"ש** (ליבה אחת: 55 מ"ש). מה שנשאר הוא סריקת העץ שבזיכרון.
- קריאת העץ לבדה, במסלול של האפליקציה (`FindRefDbIsolate.getBookTocEntries` + בניית העץ), חציון של 5: 60 כותרות 0.9 מ"ש, 700 כותרות 2.6 מ"ש, 8,748 כותרות 36 מ"ש, בית יוסף (20,133) 72 מ"ש (ליבה אחת: 100), מיקרופדיה תלמודית 136 מ"ש (ליבה אחת: 205). אצל המתאם, על Windows, מיקרופדיה תלמודית: 340 מ"ש.
- בזמן עדכון ספרייה (המסד סגור) הקריאה נכשלת או ממתינה, וההעתקה מקבלת **כותרת חסרה**: על dev הבדיקה החדשה מקבלת `ספר, הלכה א` במקום `ספר, פרק א, הלכה א`.
- כמה זה קורה: בדגימה של 240 מקומות אקראיים ב-60 ספרים, עם הספר טעון כולו, העץ נקרא ב-9 מקומות; עם חלון של 100 שורות טעונות (מיד אחרי פתיחת ספר גדול) ב-42.

## מה שונה

`extractCurrentPath` מקבלת פרמטר אופציונלי `tableOfContents`. מי שמעתיק מתוך הקורא מעביר את `TextBookLoaded.tableOfContents`:
- `buildSelectedTextCopy` (Ctrl+C, "העתק", "העתק בלי ניקוד" ועוד) — רק כשספר הכותרת הוא ספר הקורא (`identical(headerBook, textBookState.book)`), באותו תנאי שכבר קיים שם ל-`isLineLoaded`.
- `buildParagraphCopyText` / `copyParagraphToClipboard` ("העתק את כל הפסקה") — מהתצוגה הרציפה, מעמודת צורת הדף (רק כשאין `reportBook`, כמו `isLineLoaded`) ומצורת הדף התלמודית.

בלי מטמון, בלי משתנה גלובלי ובלי מצב חדש. מפרש (ספר אחר מזה שבקורא) ממשיך לקרוא את העץ שלו כמו קודם.

## למה התוצאה זהה

- `TextBookLoaded.tableOfContents` נטען ב-`TextBookBloc` מ-`repository.getTableOfContents(book)`, שקורא ל-`LibraryProviderManager.getBookToc` עם אותם פרמטרים כמו `loadBookToc` (ובכשלו ל-`loadBookTocFallback`, כמוהו). הבלוק ממתין לעץ לפני שהקורא מוצג.
- ההבדל היחיד בקוד הוא ספר Markdown (קובץ חיצוני; בספרייה הרשמית אין כאלה): שם העץ שבקורא נבנה מהשורות **המוצגות**, וגם התוכן שהנתיב נסרק ממנו הוא השורות המוצגות. עכשיו שניהם מתאימים זה לזה; קודם האינדקסים של העץ התייחסו לשורות המקור.
- השוואה על הספרייה האמיתית v44 (`seforim-schema7.db`, release v44-20261218123905, נפתח לקריאה בלבד; האינדקסים של `link` נבדקו): 480 העתקות ב-60 ספרים (5 ספרים לפי גודל ו-55 אקראיים, 4 שורות אקראיות לכל ספר, כל אחת גם עם הספר טעון כולו וגם עם חלון של 100 שורות) — **0 הבדלים** בין הנתיב הישן לחדש, ו-0 קריאות של העץ מהמסד במסלול החדש.
- שורות נטו ב-lib: ‎+15 (‎+18 / ‎−3), רובן העברת הפרמטר.

Refs #1692

## בדיקות

- חדשה: `selected_text_copy_test.dart` — "Ctrl+C: הכותרת מעץ הכותרות שבקורא, בלי לקרוא אותו שוב מהספרייה". הספר זורק בקריאת העץ (מסד סגור) וסופר ניסיונות. על dev נכשלת: `Expected: 'ספר, פרק א, הלכה א\n…'`, `Actual: 'ספר, הלכה א\n…'`. בענף עוברת, ומספר הקריאות מהמסד הוא 0.
- חדשה: `reader_paragraph_copy_test.dart` — "the path comes from the reader's table of contents" (אותו תרחיש להעתקת פסקה; על dev לא מתקמפלת, כי אין לה את הפרמטר).
- שלוש בדיקות קיימות ב-`selected_text_copy_test.dart` ושמונה ב-`section_marks_selection_test.dart` בנו קורא שעץ הכותרות שלו ריק ועץ הספר מלא — מצב שאינו קיים באפליקציה. ה-fixture שלהן מקבל עכשיו את אותו עץ בשני המקומות. הציפיות לא השתנו.
- 115 קובצי הבדיקה שמייבאים את הקבצים שנגעתי בהם: ענף — 1,392 עברו, 0 נכשלו (1,390 + 2 החדשות); בסיס (upstream/dev 4d8293300) — 1,390 עברו, 0 נכשלו.
- `flutter analyze` על כל הפרויקט: נקי. `dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי (קומיט פורמט נפרד לשורת import אחת שלא הייתה מפורמטת ב-dev). `dart tool/ui_lint_cli.dart`: exit 0.

<!-- SUITE -->

### לשחזור המדידה
```
# seforim-schema7.db.zst.part-000 + part-001 מ-release v44-20261218123905, cat | zstd -d -o seforim.db
mkdir -p /tmp/zlib && ln -sf /usr/lib/x86_64-linux-gnu/libzstd.so.1 /tmp/zlib/libzstandard_linux_plugin.so
cp btn_toc_bench_test.dart test/zz_local/   # מהענף prbody/btn-toc-fix
LD_LIBRARY_PATH=/tmp/zlib OTZARIA_BENCH_DB=/path/seforim.db flutter test test/zz_local/btn_toc_bench_test.dart
LD_LIBRARY_PATH=/tmp/zlib BENCH_LABEL=weak OTZARIA_BENCH_DB=/path/seforim.db taskset -c 0 flutter test test/zz_local/btn_toc_bench_test.dart
```
