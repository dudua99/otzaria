READY
QA בלתי תלוי של perf/tikkun-export-teardown-p24-leaks @ 3f70d015e (מעל upstream/dev 4d8293300). לא נדחפו קומיטים: לא מצאתי מה לתקן.
כותרת ה-PR: ביצועים: ייצוא תיקון קוראים מפרק את עץ העמוד ומשחרר את ה-FocusManager שלו
Refs #1692
איכות קודם (btn.md סעיף 0): חיפשתי מקרה אחד שבו התוצאה נעשית גרועה יותר ולא מצאתי:
- פלט זהה: dump של כל TikkunTextOp/TikkunRectOp מ-layoutPages (טקסט, fontFamily, fontSize, צבע, left, width, baseline, rtl, mirrorCenter, horizontalScale, clip, artifact, מלבנים) לאסתר כולה + בראשית 300 שורות, originalPages/flow × both/stamOnly/nikudOnly. ‏12 ה-sha256 זהים בין dev לענף (אסתר both: 12 עמודים, 6289 פעולות טקסט).
- זמן: layoutPages, חציון 5 ריצות חמות, פעמיים לכל צד. הענף לא איטי יותר (למשל אסתר originalPages: dev ‏1276/1458 ms, ענף 824/1337 ms; הרעש גדול מההפרש).
- TikkunVectorPage מחזיק רק ערכים (String, TextStyle, double, Rect, Color), בלי הפניה לעץ שמתפרק. הפירוק רץ אחרי action, גם כשהוא זורק (ביטול).
- סיבת השורש אומתה: 08a8aefd3 (18.9) הוסיף attachToRenderTree(owner, element) + finalizeTree בלי buildScope, ולכן העץ אף פעם לא פורק.
- QA.md סעיף 8: אין כאן הסקה מרשימה, אין חלון שני ואין מאזינים אחרים. הנתיב רץ רק בייצוא PDF של תיקון קוראים.
בדיקות (-j 1, test/tools/tikkun_korim): ענף 589 עברו, 1 דולגה. dev ‏588 עברו, 1 דולגה, 1 נכשלה (הבדיקה החדשה, אומת שהיא נכשלת על dev).
analyze ו-format נקיים על שני הקבצים. merge-tree מול dev ‏4d8293300 נקי. אף אחד מ-49 ה-PR הפתוחים לא נוגע בקבצי tikkun_korim. אין שינוי ב-pubspec, אין הגדרה חדשה, אין שינוי UI.
אין צורך בבדיקה חזותית מקומית.
לפי QUEUE: ה-PR יוצא יחד עם btn-tools2.
