READY
ענף: perf/search-lexicons-on-demand-load-engine @ 144763258. שני קומיטים על upstream/dev e34af2750: בדיקת ספירה ואחריה התיקון.
כותרת PR: ביצועים: מילון ראשי התיבות ומילון התרגום הארמי נטענים רק לחיפוש שמבקש אותם

load-engine: המנוע החדש (#8213) בהפעלה, במנוחה ובפתיחת האינדקס כשעוד לא אונדקס דבר. הספר המלא נמצא ב-LOADS.tsv (14 שורות).

השיפור: בכל הפעלה, פתיחת האינדקס פענחה 1.6 MB של JSON (ראשי תיבות ותרגום ארמי). רק שתי אפשרויות מילה בחיפוש המתקדם משתמשות בזה. עכשיו הבקשה הראשונה שמבקשת אחת מהן טוענת את המילון שלה.

מספרים:
- AOT: ‏390 ms CPU בליבה רגילה, כ-1.2 s בליבה איטית, ‏‎+65 MB זיכרון בשיא. כל אלה יורדים מכל הפעלה.
- שלב lexicons בפתיחה הקרה: ‏755-771 ms ב-dev, ‏5 ms בענף.
- כל הפתיחה הקרה (JIT, v44, אינדקס ריק, 6 ריצות לסירוגין): חציון 1,134 ms ב-dev, ‏966 ms בענף (‎-15%).
- בדיקת הספירה: ב-dev ‎+0 ‏-2 (המילון נטען בפתיחה), בענף ‎+2.
- המחיר: החיפוש המתקדם הראשון בסשן עם "ראשי תיבות" או "תרגום ארמי" ממתין פעם אחת, כ-0.4 s. התוצאות זהות. הבדיקה מוכיחה שהחיפוש הראשון כבר מרחיב את המילה.

שורות נטו ב-lib: ‎+20.
חבילת הבדיקות הקשורה (159 קבצים): בענף ‎+3,682 ‏-5, בבסיס ‎+3,680 ‏-7. 5 הכשלים זהים בשני הצדדים וקיימים מראש בהרצה כ-root.
analyze, format ו-ui_lint נקיים. אין שינוי ב-pubspec.
merge-tree מול 57 ה-PR הפתוחים: אף PR לא נוגע בקבצים, ואין התנגשות חדשה.

לא נמדד:
- פתיחת לשונית החיפוש באפליקציה האמיתית (לא הרצתי GUI ביחידה הזו).
- הזיכרון שנשאר תפוס אחרי הפענוח (מדדתי רק את השיא).

שורות "next" עם מספרים ב-LOADS.tsv:
- bookOrder בפתיחה הקרה: ‏759-894 ms ב-JIT, ‏10-22 ms חם. רובו חימום GenerationCache ו-ReferenceBooksCache. צריך לבדוק ב-profile אם מסך הספרייה כבר חימם אותם.
- catalogue: ‏79-231 ms קר.
- _indexedOfBackend קורא ל-_current פעמיים. מתחת ל-1 ms, ולכן נשאר.

לשחזור:
- wip/fix-load-engine:probe/:
  - load_engine_probe_test.dart: לשים ב-test/perf ולהריץ `OTZARIA_REAL_DB=<seforim.db v44> PROBE_RUNS=2 flutter test test/perf/load_engine_probe_test.dart`.
  - lex_bench.dart: `dart compile exe`, ואז להריץ עם LD_LIBRARY_PATH לתיקייה של libseforim_search_native.so.
- הספרייה: tool/perf_probe/fetch_real_library.sh מ-perf/action-probe-btn.
- סביבה: flutter test צריך libgtk-3-dev ו-rustup 1.99.0 (super_native_extensions).
