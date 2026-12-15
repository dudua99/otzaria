READY
QA בלתי תלוי ל-ta13-7 לפי notes/testaudit.md סעיף 4. ענף test/audit-find-ref-ta13-7 @ 86367eb1a (3 קומיטים מעל 04dd3bb51). לא דחפתי קומיטים לענף.
כותרת PR: בדיקות find_ref: חיזוק 3 בדיקות חלשות
אין שורות REMOVE. שלוש שורות FIX-WEAK — כל מוטציה חזרה, לפי שם הבדיקה (בעותק נפרד):
- 4c0d49fa8: getCategoryPathForBookSync מחזיר תמיד null — הישנה עוברת, החדשה נכשלת. הספר הזרוע (id 1, קטגוריה 2) מגיע מה-setUp של הקובץ.
- 197abb36c: ברירת המחדל של isEnabled ל-false — הישנה עוברת (ה-setUp עושה setEnabled(true)), החדשה נכשלת. Settings.init בתוך הבדיקה לא דולף: ה-setUp של כל בדיקה מדליק שוב ומנקה; הקובץ כולו עובר.
- 86367eb1a: containsBookIds: const [] — הישנה עוברת, החדשה נכשלת. השוויון נכון כי containsBookIds = searched.take(10) ו-bookIds = searched (פחות מ-10 מועמדים בבדיקה).
עמודת "מי משתמש היום" נבדקה ב-git grep ונכונה (getCategoryPathForBookSync: 3 ב-find_ref_repository + indexing_repository; isEnabled: find_ref_bloc, find_ref_repository).
סוויטה test/find_ref (-j 1): ענף 1244/6/0, בסיס 04dd3bb51 1244/6/0 — זהה לטענה.
רק 3 קבצי test/ השתנו; אף אחד מהם אינו ב-notes/testaudit-openprs.txt; אין תג issue שהוסר; analyze + format נקיים.
קונפליקטים: merge-tree מול upstream/dev נקי; מול 62 ה-PR הפתוחים — אין קונפליקט חדש.
החלטות פתוחות: אין. בדיקה חזותית: לא רלוונטי.
