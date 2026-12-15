READY
QA בלתי תלוי ל-ta13-1 (לפי notes/testaudit.md סעיף 4). אין קומיטים חדשים, הענף לא השתנה.
ענף: test/audit-find-ref-ta13-1 @ 40687c54b (על 85421b55e; merge-tree מול upstream/dev 8e7cad385 נקי).
כותרת PR: בדיקות find_ref: הסרת כפילות וחיזוק בדיקות שעוברות בחינם
REMOVE (1): הבדיקה שהוסרה (אבג→אבגד בתוך ה-debounce, calls==['אבגד']) מכוסה במלואה ב-'כל הקלדה מבטלת עבודה קיימת לפני 250ms' (אותו רצף בדיוק, ועם יותר קביעות) וב-'הקלדה מהירה'. מוטציה restartable()→sequential() ב-find_ref_bloc.dart:76: 3 בדיקות שנשארו נכשלות (+5 -3), וגם הבדיקה שהוסרה. תיקון ב-BODY: בגוף נכתב "ארבע" ונכשלות שלוש.
FIX-WEAK (3): כל המוטציות שוחזרו. tocLevel 2→1 (:2503), bookId→0 (:2029), id>0→id>-2 (:3661+:3690): בכל אחת הבדיקה הישנה +1 והחדשה -1.
עמודת "מי משתמש היום": FindRefBloc נוצר ב-lib/app_scope/window_scope_providers.dart — נכון.
רק test/ השתנה; שני הקבצים אינם ב-testaudit-openprs.txt; אין תגיות issue שנמחקו; dart analyze test/find_ref נקי; dart format נקי.
בדיקות test/find_ref (flutter 3.50.1, -j 1): ענף +1241 ~6 -0, בסיס +1242 ~6 -0 (ההפרש = הבדיקה שהוסרה).
נשאר פתוח (מהמתקן, לא בהיקף): 'AltToc מדורג: TOC L2 < AltToc < TOC L3+' (find_ref_repository_test.dart:2198) — החצי של L3 אינו נבדק בפועל.
אין צורך בבדיקה ויזואלית.
