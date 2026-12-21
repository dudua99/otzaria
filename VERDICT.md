READY
QA עצמאי ל-7923. לא נוספו קומיטים: הענף fix/group-import-errors-7923 @ f8e49134cd4d3c2d6a82c57e352df8d294e60824 (5 קומיטים מעל upstream/dev a1ec75174).
כותרת PR: תיקון issue #7923 — שגיאת ספר חסר בקובץ כותרות: שורה אחת לכל ספר עם מספר הכותרות. Fixes #7923 (שני חלקי הדיווח מטופלים; #7924 נפרד).
fail-on-base: 4 בדיקות נכשלות על dev (3 sidecar + רשימת השגיאות, שהורצה שם עם הטקסט כמחרוזת כי headingsBookNotFound לא קיים ב-dev). בענף: 36/36 בשני הקבצים.
סוויטה רחבה -j 1 (test/core, test/settings, test/user_content_import, library_reload_loading_test): ענף 3198 עברו/12 דולגו/4 נכשלו; dev 3194/12/8. 4 הכשלונות המשותפים = בדיקות הרשאת כתיבה שנכשלות כ-root (app_paths ×2, personal_books_import_service, orphan_library_service). library_reload_loading_test עובר אחרי תיקון הטיימר.
flutter analyze על כל הפרויקט נקי; dart format נקי; ui_lint אין חדשות, baseline לא השתנה. pubspec.lock לא שונה.
merge-tree: נקי מול dev; אין התנגשות חדשה מול 41 ה-PR הפתוחים (כולל #7917) ומול ענף 7924.
השינוי הרוחבי: בדקתי את קריאות showError. הודעות של כמה שורות מגיעות רק מהרשימות (customFolderScanErrors/errorLines). לא מצאתי חריגה גולמית מרובת שורות שמגיעה ישר ל-showError, כך שאין הודעה שתהפוך לטורדנית. השפעה נוספת: showError של ממשק התוספים עם ירידת שורה יישאר עד סגירה. כתבתי את זה ב-BODY תחת "לתשומת לב המתחזקים".
ההודעה הנשארת מוחלפת בכל הודעה חדשה (אותו slot), ויש לה כפתור "סגור". קריאה עם duration מפורש לא השתנתה.
נתיב התפריט (_ingestHeadings) כבר קיבץ לפי (ספר, קטגוריה), ועכשיו משתמש באותו נוסח. סריקת התיקייה מקבצת לפי שם הספר.
צילומים אמיתיים: qa-shots/7923-real @ 06558d64f צולמו על f8e49134c, שהוא הראש הנוכחי, ותואמים אותו (טקסט אומת בדוח prbody/7923-shots). אין צורך בבדיקה ויזואלית מקומית.
