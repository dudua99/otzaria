NOT READY
כבר תוקן ב-upstream/dev — אין מה לתקן.
הדיווח (23.11, גרסה 0.9.98): בחיפוש חכם לא ניתן לסנן לספר אישי/ממאגר מצורף (יביע אומר מהמאגר הלא רשמי).
סיבה: SearchScopeMenu סינן במצב סמנטי לפי tree.officialOnly() — ספרים אישיים ומצורפים נעלמו מהבורר.
התיקון: PR #5249 (76c753d9f, מוזג 25.11.2026, אחרי הדיווח) — הבורר משתמש ב-tree.coveredOnly(covered) לפי BookIdentity.indexedFilePath מול כיסוי הווקטורים
(lib/search/view/search_scope_menu.dart:93, lib/search/utils/scope_tree.dart coveredOnly); officialOnly נשאר רק כגיבוי כשהכיסוי לא ידוע (null).
upstream/dev נבדק ב-9f63ecafc (1.12.2026) — כולל את 48c441b ואת המיזוג.
גם yom-chadash (28.11) אימת בתגובה ב-issue שההגבלה תוקנה בקוד, עם בדיקות ל-uid:3 ול-db:test-library:3.
palmoni5 (23.11): "כמדומה שסודר לגרסה הבאה".
המלצה: לסגור את ה-issue כמתוקן ב-#5249 / לבקש מהמדווח לאמת בגרסה הבאה. אם עדיין חסר — הנקודה לבדיקה היא loadCoveredBookFilePaths (מחזיר null בכשל → חזרה ל-officialOnly), ונדרש הדוח/לוג מהמחשב שלו.
לא נוצר ענף תיקון; לא בוצעו שינויים.
