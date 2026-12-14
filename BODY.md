## מה השתנה
שלושה קבצים ב-`test/migration/`: הוסרו 3 בדיקות — אחת כפולה מילה במילה של בדיקה אחרת באותו קובץ, ושתיים שאין בהן אף הצהרה (`expect`) ושאותה קריאה על אותו קלט כבר נבדקת עם הצהרות בבדיקה סמוכה. אין שינוי בקוד האפליקציה.

נבדקו 19 קבצים ברמה העליונה של `test/migration/` (הקובץ `commentators_for_reference_test.dart` לא נגעו בו — PR פתוח עורך אותו). כל שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 909b01090 | `seforim_repository_toc_cache_test.dart:439` — 'טוקן יחיד מחזיר entry ברמה 1 בלבד' | `SeforimRepository.getTocEntriesForReference` — איתור (find_ref: `find_ref_repository.dart`, `find_ref_db_isolate.dart`) וקישורי משתמש (`user_link_ref_resolver.dart`) | אותו ספר, אותו `queryTokens: ['א']` ואותן שלוש הצהרות בדיוק (אורך 1, `level` 1, `reference`) — רק השם שונה | `seforim_repository_toc_cache_test.dart:162` 'סינון רמה רדודה — level 1 ניצח את level 2 כשגם הוא תואם' | הוסרה — כפילות |
| 2 | 981feb356 | `generator_create_and_process_book_test.dart:73` — '1. הכנסה ראשונה של ספר עם שורה לפני h1 לא קורסת' | `DatabaseGenerator.createAndProcessBook` — `generator.dart:77` (סריקת תיקייה) ו-`file_sync_service.dart:603` | אין בה אף `expect`, רק `await`; אותה קריאה על אותו קובץ (`writeTxtWithPrefix`) היא הצעד הראשון של הבדיקה המקבילה, שקריסה הייתה מפילה גם אותה | `generator_create_and_process_book_test.dart` '2. קריאה שנייה מפיקה רק "עודכן ספר"…' | הוסרה — לא בודקת דבר |
| 3 | 4827d7cc9 | `rebuild_line_toc_test.dart:100` — '1. ספר עם שורה ריקה לפני h1 — rebuildLineTocForBook לא קורס' | `SeforimRepository.rebuildLineTocForBook` — `generator.dart:563` | אין `expect`; הקוד ממפה לפי `lineIndex` בלבד ואין בו טיפול מיוחד בשורה ריקה, כך שהקלט `''` אינו מפעיל נתיב שהבדיקה המקבילה (שורה לא-ריקה לפני הכותרת) לא מפעילה — והיא גם בודקת את התוצאה | `rebuild_line_toc_test.dart` '2. שורות לפני heading ראשון לא נמצאות ב-line_toc' | הוסרה — לא בודקת דבר |

הוכחה שהבדיקות שנשארו תופסות שבירה של מה שהבדיקות שהוסרו כיסו (מוטציה זמנית ב-lib, לא נכללה):
- `getTocEntriesForReference` מחזיר כל התאמה פעמיים — נכשלת 'סינון רמה רדודה — level 1 ניצח…'.
- `createAndProcessBook` זורק בנתיב של ספר חדש — נכשלת '2. קריאה שנייה מפיקה רק "עודכן ספר"…'.
- `rebuildLineTocForBook` זורק על שורה שלפני הכותרת הראשונה — נכשלות '2. שורות לפני heading ראשון…' ו-'3. שורות מאחרי heading…' (ועוד בדיקות סנכרון).

## בדיקות
- כל `test/migration/`: בסיס (dev) 355 עברו, 2 דולגו, 2 נכשלו; ענף 352 עברו, 2 דולגו, 2 נכשלו — ההפרש 3 = הבדיקות שהוסרו. שתי הנפילות זהות בשני הצדדים ונובעות מהרצה כ-root בסביבת הבדיקה (בדיקות הרשאות כתיבה: `wal_fallback_connection_test.dart` 'מסד מצב משתמש קיים ומוגן כתיבה עדיין נקרא', `file_sync_document_formats_test.dart` 'כשל קריאה זמני…'), לא מה-PR.
- שלושת הקבצים: 93 עברו בענף, 0 נכשלו.
- כיסוי (lcov, הגרסה הישנה מול החדשה של שלושת הקבצים על אותו lib): 2502 שורות מכוסות בשניהם, אף שורה לא אבדה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים: נקיים. השינוי ב-`test/` בלבד; מיזוג מול dev נקי.

<!-- SUITE -->
