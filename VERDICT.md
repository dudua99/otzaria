READY
תיקון רגרסיה של #8239: במצב לא מקוון, סט keyed מוכן לספרייה חדשה לא הציג כפתור התקנה בשלב ready.
ענף: fix/semantic-offline-prepared-keyed @ f03b17d2b (על dev ‏1c6c0fe91), שני קומיטים:
1. 40d1bcd9c בדיקת אימות (מ-wip/freshd-1, ללא שינוי) — נכשלת על dev: ‏Expected true, Actual false.
2. f03b17d2b תיקון — ‎+5 שורות ב-_hasStagedUpdate() בלבד.
כותרת PR: תיקון PR #8239 — כפתור ההתקנה לנתונים מוכנים בפורמט keyed במצב לא מקוון
הסיבה: fbd06500e; ‏_hasStagedUpdate בודק רק את _staged (OXV). התיקון לפי ניסיון התיקון של prbody/fresh0101d-qa, כולל התנאי על גרסת הספרייה (סט מוכן לגרסה המותקנת נמחק ב-_performKeyedJob ולא מותקן).
מיקום: הניסיון הראשון היה בתוך _compute, אבל #8510 שלנו מעביר את _compute לקובץ חדש (semantic_availability_compute.dart) ושם היה קונפליקט. לכן הבדיקה בתוך _hasStagedUpdate, שנשארת במקומה ב-#8510. ל-_hasStagedUpdate יש קורא אחד בלבד (_compute, בשלב ready).
בדיקות: 155 קובצי בדיקה של semantic: בענף ‎+3838 ~79 -5, ב-dev ‏‎+3837 ~79 -5. אותם 5 כישלונות (app_paths, library_index_life, semantic_models: תיקייה מוגנת מכתיבה כ-root). הבדיקות הממוקדות ‎+102.
קונפליקטים: מתוך 72 PR פתוחים רק #8510 נוגע בקבצים; merge-tree נקי (גם מול dev).
analyze/format נקיים, ui_lint exit 0. אין שינוי חזותי (כפתור קיים שמופיע שוב), אין הגדרה חדשה, pubspec.lock ללא שינוי.
BODY אומר "Refs #8239" (PR שמוזג, אין issue פתוח נפרד); אם יש issue לתקלה — להחליף ל-Fixes.
