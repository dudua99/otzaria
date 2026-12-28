READY
28.12 16:10Z (T1): מוזג upstream/dev 6e2933a3e (ספרייה כחלונית צד) — ענף test/audit-ta9 @ e4b237e3a. הקונפליקט ב-library/view/grid_items_test (ב-dev: library_items_test, נכתב מחדש) נפתר בגרסת dev: שתי ההסרות שם בטלות כי הבדיקות כבר אינן קיימות. נשארו 3 הסרות בשני קבצים (mirror, migration) שעברו QA ולא השתנו; הורצו שוב: 36/0/0. BODY.md עודכן.
ענף: test/audit-ta9 — ראש 57234e582, על upstream/dev 6aa6162c1 (מיזוג dev + 4 קומיטים חדשים על de5df7477).
כותרת הקטע: בדיקות ספרייה, עדכון מהכונן ומסד המפרשים: הסרת בדיקות כפולות
חדש 25.12 (T2): 3 קבצים שהיו חסומים מ-14.12 רק בגלל רשימת ה-PR-ים הפתוחים של 14.12 (#3442, #6147 נסגרו) נסקרו במלואם:
  library/view/grid_items_test — 2 הוסרו (כפילות) + קומיט פורמט נפרד (הקובץ לא היה מפורמט ב-dev).
  migration/commentators_for_reference_test — 2 הוסרו (כפילות), 3 מוטציות.
  data_providers/seforim_optional_tables_test — 16 נקראו, כולן נשארו.
library_update/mirror: 327/0/0 → 326/0/0. library/view+migration: 1009/3/3 → 1005/3/3 (3 הכשלים זהים בבסיס — בדיקות הרשאות שנכשלות כ-root). כיסוי 0 שורות אבדו.
analyze/format נקיים; רק test/; אף PR פתוח (48) לא נוגע בקבצים.
שים לב: ה-QA הקודם (prbody/ta9-g-qa, READY על de5df7477) מכסה רק את קומיט 1. נדרש QA חדש לשורות 2–5 (qa-ta9-g).
BODY.md הוא סעיף אחד ב-PR המאוחד.
