NOT READY
NEEDS REPORT: בדוח 1bbfd3e9 לבדוק (1) כמה שורות ב-external_link יש במסד המצורף, ואם נעשתה בנייה מלאה של האינדקס בהפעלה הזו (fingerprint חדש); (2) מה עשו שאר ה-threads של ה-isolate group בשתי הדגימות. ייתכן ש-thread אחר מחזיק את ה-safepoint, למשל עוד isolate או GC של ה-old space; (3) אם יש רשומת Process stall או page faults גבוהים בזמן התקיעה.
מה נבדק (upstream/dev 26b643ca2; הקבצים לא השתנו מאז גרסת המדווח, רק 65dbe8f8c שנוגע בהסתרה):
- שחזור עם הקוד האמיתי: readResolvedExternalLinks רץ ב-Isolate.run (heap משותף, כמו _syncInIsolate) על מסד מצורף סינתטי עם 40,000 קישורים, כולל הפניות דף "ב." ו-"ג:" שעוברות ב-_expandDafMarks. במקביל ה-isolate הראשי מקצה רשימות ומודד את הפער הארוך ביותר.
- על ליבה אחת (taskset -c 0): בלי סנכרון 1.8ms, עם סנכרון 4.2–8.3ms. כש-isolate ראשי מחזיק 3 מיליון אובייקטים חיים: בלי סנכרון 1.6–8.4ms, עם סנכרון 4.9–7.7ms. על 2 ו-4 ליבות התוצאות דומות. אין שום עצירה של שניות. עלות הסנכרון כ-160µs לשורה, ב-isolate העובד בלבד.
- נשלל: sqlite3_step אינו isLeaf ב-sqlite3 3.9.3 (רק פונקציות getter טריוויאליות הן leaf), ולכן step ארוך (מיון ORDER BY על כל הטבלה) לא חוסם safepoint.
- הקצאות: ספירת bytes דרך vm_service (flutter test --enable-vmservice) נתנה הפרשים לא עקביים. לכן לא נמדדו bytes לשורה, ולפי כלל 3 לא נעשה שיפור ניחוש ב-refKeyTokens.
- שורה זולה בדוח שתזהה את המקרה: busy=externalLinkSync בשורת Context. אבל כל 32 הביטים של NativeIncidentContext כבר תפוסים (activities בביטים 29–31), ולכן זה שינוי קידוד ולא שורה אחת. ההחלטה בידי המתחזקים.
מה הלאה: אם הדוח מראה בנייה של מאות אלפי שורות, אפשר להריץ את הבדיקה (wip/fix-hang-ext 7b03eff, ext_alloc_test.dart) עם אותו מספר שורות ב-AOT/profile על Windows.
טבלה:
| issue | סיבה מוכחת | תוקן ב-dev? | תיקון | פתוח |
| #8280 | לא. הסנכרון לבדו לא משחזר עצירה ארוכה מ-8ms | לא (הקבצים לא השתנו) | אין | נתוני הדוח (סעיף NEEDS REPORT) |
אין ענף תיקון ואין PR.
