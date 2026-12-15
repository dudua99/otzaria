READY
QA בלתי תלוי ל-ta13-3, לפי סעיף 4 ב-notes/testaudit.md. ענף test/audit-semantic-search-ta13-3, ראש 52c79356a (קומיט אחד על 85421b55e). אין צורך בקומיטים נוספים.
כותרת PR: בדיקות semantic_search: ניתוק בדיקות הדיאלוג מדליפת מצב סשן
- רק test/ השתנה: קובץ אחד, semantic_search_dialog_test.dart (‏+4/−1). הקובץ לא מופיע ב-notes/testaudit-openprs.txt. שמות הבדיקות נשמרו. מחבר dudua99, בלי ייחוס AI.
- שורה 1 (FIX-WEAK, "מצב מבוקש במפורש גובר על זיכרון הסשן"): הרצתי את המוטציה search_dialog.dart:396 (widget.initialSearchMode == null → true). הבדיקה הישנה, לבדה, עוברת. הבדיקה החדשה נכשלת (Expected: no matching candidates; Found 1 widget semantic-query-field), לבדה וגם בהרצת כל הקובץ. בלי המוטציה היא עוברת.
- שורה 2 ("בלי מצב מבוקש — נפתח במצב הסמנטי שנזכר"): הבדיקה הישנה, לבדה, נכשלת (Found 0 widgets semantic-query-field). זה מאשר שהיא תלויה בסדר ההרצה. הבדיקה החדשה עוברת לבדה.
- "מי משתמש בזה היום": SearchDialog קורא ל-SearchDefaults.rememberSessionSemantic (search_dialog.dart:1542, 1583, 1859) ול-initialSemanticForNewSearch (שורה 393). העמודה נכונה.
- כל הקובץ עובר בענף: 89/89. הניקוי ב-addTearDown מחזיר את הסשן ל-false. אותו דפוס כבר קיים בקובץ (שורה 1809).
- סוויטה test/semantic_search: ענף 688/0/1, בסיס 688/0/1. הכישלון (semantic_models_test, הרצה כ-root) קיים גם בבסיס.
- analyze ו-format נקיים. המיזוג עם upstream/dev ‏8e7cad385 נקי (merge-tree). אין שינוי ויזואלי, ולכן אין צורך בבדיקה מקומית.
