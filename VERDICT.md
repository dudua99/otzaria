READY
REAL SHOTS NEEDED: עדיין לא צולם באפליקציה האמיתית (המצבים בהערה שב-BODY.md) — מומלצת יחידת shots לפני PR.
QA עצמאי ל-8192. ענף fix/personal-notes-in-panels-8192 @ 0c9fa5da3 (6 קומיטים על upstream/dev 5d1510840; 2 קומיטים חדשים מה-QA).
כותרת PR: תיקון issue #8192 — הערה אישית מסומנת גם ברשימת הקישורים. Fixes #8192 (שני חלקי ה-issue מטופלים). issue פתוח, 0 תגובות, אין PR פתוח עליו.
באג שנמצא ותוקן ב-QA: ב-links_list_view המאזין ל-PersonalNotesChanges קרא setState(() => _personalNotesByBook.remove(bookId)) — הקולבק מחזיר את ה-Future שהוסר, ו-setState נכשל בטענה ("setState() callback argument returned a Future"). במצב debug הסימון לא התעדכן אחרי הוספה/מחיקה של הערה כשהרשימה פתוחה וחריגה נזרקה; ב-release הטענה מוסרת. 95fa881b2 = בדיקה שנכשלת (מחיקת ההערה כשהרשימה פתוחה מסירה את הסימון), 0c9fa5da3 = גוף בלוק, כמו ב-commentary_list_base.
נבדק: מפתח ההערות (personalNotesBookKeyFor לפי כותרת היעד ומקורו) ואינדוקס לפי שורה 1-based זהים לחלונית המפרשים; שלושת המקומות שיוצרים LinksListView מעבירים loader; PanelAnchoredText משמש רק ב-LinksListView. מיקום ההערה לפי טקסט (locateAnchor), כך שנרמול &nbsp; לא מזיז את הסימון.
עלות: loadStoredPersonalNotes (שאילתה אחת למסד ההערות) לכל ספר יעד של פריט פתוח, פעם אחת; רענון רק לספר שהשתנה (נבדק: שינוי בספר אחר לא טוען מחדש).
סעיף 8: רצף מהיר — מחיקה/הוספה כשהרשימה פתוחה נבדקה (זה הבאג); Future ישן שחוזר אחרי הסרה לא נכנס, כי FutureBuilder עובר ל-Future החדש. החלטה מתוך snapshot / חלון שני / אזהרה=פעולה — לא רלוונטי.
בדיקות (59 קבצים): ענף 964 עוברות, 0 נכשלות; dev 8e3de824c עם קבצי הבדיקה של הענף: 960 עוברות, 2 נכשלות (החדשות).
analyze, format ו-ui_lint נקיים, baseline לא השתנה. merge-tree מול dev 8e3de824c נקי; מול 31 ה-PR הפתוחים אין התנגשות חדשה.
פתוח (לא בתחום, קיים על dev): לפי המחבר, אחרי הקשה על קישור פנימי בקטע ההקשה הבאה על הפריט עלולה להיבלע (_anchorHandledTap). לא נבדק כאן.
