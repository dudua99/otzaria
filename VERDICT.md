READY
QA בלתי תלוי ל-ta2-6 (סעיף 4 ב-testaudit). לא נדרשו קומיטים.
ענף: test/audit-plugins-storage-ta2-6, ראש 0ef7d5016 (ללא שינוי).
כותרת PR: בדיקות plugins/storage: חיזוק בדיקות חלשות
שתי השורות (חיזוק בדיקה חלשה) אומתו במוטציה ב-worktree של dev:
 1. install: throw StateError לגרסה 2.0.0 — הבדיקה הישנה עוברת (+1), החדשה נכשלת (-1).
 2. reorder: StateError לפני העדכון של b — ישנה עוברת, חדשה נכשלת; וגם מוטציה נוספת שלי: rethrow → throw StateError — ישנה עוברת, חדשה נכשלת.
עמודת "מי משתמש היום" נבדקה ב-git grep: ‏lib/plugins/storage/plugin_system_database.dart:885 ו-:701 — נכון.
בדיקות test/plugins/storage/: ענף 130/0/0, בסיס dev 1b20b6096 ‏130/0/0.
analyze/format נקיים; רק test/ השתנה; שני הקבצים לא ברשימת הקבצים של PRs פתוחים; merge-tree מול dev נקי.
לא נותר throwsA(anything) בתיקייה.
BODY.md עודכן: מספרים מדויקים (130/0/0 בשני הצדדים), משפט כיסוי, ומוטציה שנייה בשורה 2.
אין החלטות פתוחות; אין צורך בבדיקה חזותית.
