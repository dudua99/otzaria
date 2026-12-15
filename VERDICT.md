READY
QA בלתי תלוי לענף test/audit-uci-ta10-12 — ראש be7c83f2b (ללא קומיטים חדשים מה-QA).
כותרת PR: בדיקות user_content_import: הסרת כפילות בקריאת גרסאות
הבדיקה שהוסרה (user_headings_import_test «קורא ראשי, גרסה ושם») כלולה בבדיקה user_import_parser_test:640 «קובץ ישן בלי עמודות מקור — ראשי אישי»: אותם 4 שדות + מקור וקטגוריה. המפענח ממפה לפי שם כותרת (_indexHeader), כך שהיעדר עמודת "הערות" ו-pdf מול txt אינם נתיב נפרד.
מוטציות (בתיקייה כולה, עם קובץ הענף): priority: null (שורה 238) → נכשלת הבדיקה המקבילה; label: null → 5 בדיקות נכשלות; שינוי כינוי הכותרת "עדיפות" → נכשלת הבדיקה המקבילה. אומת.
"מי משתמש היום": parseVersions נקרא מ-user_content_importer.dart:465 ומ-user_sidecar_sync.dart:143 — נכון.
בדיקות test/user_content_import/ (-j 1): base (1b20b6096) 271/0/0, ענף 270/0/0 — ההפרש = הבדיקה שהוסרה.
כיסוי: 6,410 שורות בשני הצדדים, 0 אבדו.
רק קובץ test/ אחד; לא ברשימת ה-PRים הפתוחים; אין תגיות issue בשורות שהוסרו; ה-imports עדיין בשימוש (analyze נקי).
dart analyze נקי; dart format --set-exit-if-changed נקי; ui_lint זהה ל-base.
התנגשויות: merge-tree נקי מול upstream/dev 1b20b6096; אף PR פתוח (106) לא נוגע בקובץ.
אין החלטה פתוחה. אין שינוי ויזואלי.
