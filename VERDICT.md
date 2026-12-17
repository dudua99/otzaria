READY
QA בלתי תלוי ל-7057a (אפשרות א ל-#7057). ענף האפליקציה fix/library-update-fat32-delta-limit-7057 @ cddc4ab0416e9848e6f8e90a90887e5420c4e150 — ללא שינוי, לא נדחפו קומיטים.
כותרת ה-PR: תיקון issue #7057 — דלתא בכונן FAT32 נעצרת לפני שהמסד עובר 4GiB-1. Refs #7057 (נשאר: התאוששות מעדכון שנקטע, 7057d).
נכשל על dev: lib של upstream/dev + ה-updater המתוקן, עם קובץ הבדיקה של הענף — מקרה FAT32 נכשל (ההחלה מסתיימת בלי חריגה), מקרה NTFS עובר. בענף שניהם עוברים.
updater: הפאץ' חל על main 94e1bf1 ועל הפין 1ad7567a3. dart test לכל החבילה: 1071/10/2 מול main 1068/10/2 (אותן 2 נכשלות בגלל root). dart analyze נקי. מוטציה: בלי שורת ה-PRAGMA max_page_count שתי בדיקות WAL/DELETE נכשלות. בדיקה זמנית עם Isolate.run ו-applier אמיתי: החריגה עוברת את גבול ה-isolate כ-PatchApplyDatabaseSizeLimitException עם cause SqliteException rc=13.
תיקון QA בפאץ' (updater.patch בענף הזה מחליף את הקודם): שורה ריקה כפולה לפני verifyTableHashes הוסרה ושורה של 84 תווים נשברה. שינוי רווחים בלבד; analyze ובדיקות maxDatabaseBytes עוברים שוב. UPDATER_PR_BODY.md ללא שינוי.
BODY.md: תוקנה טענה שגויה ("החריגה אינה PatchApplyException" — היא כן יורשת ממנה; המיפוי בריפוזיטורי הוא שמונע הצעת הורדה מלאה ואת הודעת חוסר המקום). נוספה הערה שעדכון הפין וה-PR חייבים להיכנס יחד, כי עם הפין החדש בדיקות dev בלי ה-PR לא מתקמפלות (override בלי maxDatabaseBytes) — נבדק בפועל.
בדיקות אפליקציה flutter test -j 1 test/library_update test/empty_library: ענף (עם updater מתוקן) 971 עברו / 4 דולגו / 5 נכשלו; בסיס upstream/dev e0293da15 (פין מקורי; אין שינוי בנתיבים האלה מאז 389c137e4) 969/4/5. אותן 5 נכשלות בשניהם (root: 2×SQLITE_READONLY #2346, 2×תיקייה חסומה, ניקוי גיבוי ב-package_import).
dart format על שני הקבצים: 0 שינויים. dart analyze lib/library_update test/library_update: נקי. ui_lint --check: תקין (0 חדשות).
merge-tree: נקי מול upstream/dev e0293da15. מול 49 PR פתוחים אין התנגשות חדשה (6890 מתנגש גם ב-dev, לא בענף). #7375 מתמזג טקסטואלית נקי, אבל אז maxDatabaseBytes מועבר ל-applyChain — שגיאת קומפילציה עד שה-API של השרשרת ב-updater יקבל את הפרמטר (כבר כתוב ב-BODY).
אין הגדרה חדשה. אין שינוי UI (ההודעה זהה ל-#7549) — בדיקה ויזואלית לא נדרשת. לא נבדק על FAT32 אמיתי/Windows.
להחלטת המתחזקים: תלות ב-PR ל-otzaria_library_updater ובעדכון הפין (pubspec.yaml + pubspec.lock); הפין הנוכחי אינו על main של ה-updater.
