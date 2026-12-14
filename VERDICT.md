READY
QA בלתי תלוי לענף test/audit-data-data-providers-ta9-9, ראש 907023a97 (ללא קומיטים חדשים מה-QA).
כותרת PR: בדיקות data/data_providers/tantivy_data_provider_test.dart: איחוד בדיקות חוזרות (5)
- איחוד בלבד: 5 בדיקות → טבלה של 6 שורות; כל זוגות הקלט/פלט נשמרו (rebuild_required, engine_too_old → true; compatible, legacy_compatible, missing_index, null → false). אין תגיות issue.
- מוטציות: הסרת engine_too_old מהקבוצה — ישנה וחדשה נכשלות; הוספת legacy_compatible — ישנה וחדשה נכשלות. שווה-חוזק. נוסף ל-BODY.
- "מי משתמש": isRebuildRequiredStatus נקראת ב-tantivy_data_provider.dart:339 ו-:656 — נכון.
- test/data/data_providers: בסיס (upstream/dev 46dd7454f) 102 עברו/0 נכשלו/1 דולגה; ענף 103/0/1. כיסוי tantivy_data_provider.dart זהה (342 שורות); שאר ההפרשים ב-lcov הם הזזות שורה בקבצים שהשתנו ב-dev מאז נקודת הפיצול.
- analyze/format נקיים; test/ בלבד; הקובץ לא ברשימת PR פתוחים; merge-tree נקי.
- כמו שכתב היצרן: refactor קטן (ערך נמוך) — האם להגיש כ-PR נפרד או לצרף לאחר, נתון לרכז.
