READY
QA בלתי תלוי ל-prbody/7669r-fix. אין קומיטים חדשים מה-QA.
ענף: feat/commentary-marker-spacing-4394f-r23 @ 255319471, מעל dev 5d9aabf7e. מחליף את ראש PR #7669 (adf7ca7b0). המתאם מעדכן את ה-PR, כי rebase מחייב force push לענף ה-PR.
כותרת: תיקון issue #4394 — בטור רווחי תג הסעיף חוזרים לרווח רגיל רק אחרי שחזור הבחירה מהמקור. השורה היא Refs #4394, כמו ב-PR.
מה נבדק:
- rebase: לפי range-diff של adf7ca7b0 מול r23~2 כל 26 הקומיטים נשמרו. 25 זהים, ובאחד (5a571e2b9) השתנו רק שורות ההקשר של ה-import. שום קומיט לא אבד או השתנה.
- הבדיקה החדשה bb068517d: על r23~2 (הראש הקודם אחרי rebase) הקובץ selected_text_copy_test.dart נותן ‎+71 ‎-1, והכשל הוא בדיוק "ערוץ ההעתקה מסתיר ציונים". עם התיקון היא עוברת.
- התיקון 255319471: withTurSeifSpaces רץ עכשיו על תוצאת SourceSelection.forCopy / forCopyKeepingMarkers / withNotesForCopy, ולא לפניהן. כך הבדיקה shownText == _shown משווה U+00A0 ל-U+00A0. בלי source (null) התוצאה זהה לקודם. גם withoutHeadings ו-resolveHtmlTextForSelection מקבלים טקסט מנורמל כמו קודם. אין שינוי בתצוגה, ולכן אין צורך בצילומים.
- בדיקות (-j 1): 89 קבצים, כלומר בדיקות ה-PR וכל קובץ שמייבא selected_text_copy / selected_text_restore / inline_section_markers / text_renderer_service. בענף 1770/0/0. ב-dev, ב-78 הקבצים שקיימים שם, 1657/0/0. זה תואם בדיוק את דוח היוצר.
- analyze ו-format על 33 הקבצים ששונו נקיים. ui_lint יצא בקוד 0, ו-baseline.json לא השתנה.
- קונפליקטים: המיזוג עם dev נקי, ואין קונפליקט חדש מול 25 ה-PR-ים הפתוחים.
- 4394p-r23 @ 3a941b924 ו-4394q-r23 @ 233e7bc38 יושבים על ראש r23. לפי range-diff מול 3a88bc6c6 ו-6a8586ec8 כל הקומיטים זהים (=).
חסר אצל היוצר: REPLY.md, שנדרש ב-notes/pr23.md. הוספתי אותו כאן (תשובה קצרה ל-Y-PLONI).
BODY.md: אותו קטע עדכון של היוצר, ונוספה שורת הוכחת ה-rebase ושורת "נכשלת לפני". זה קטע שמתווסף לגוף PR #7669 הקיים, ולא גוף מלא, כי ה-API של Otzaria חסום כאן.
