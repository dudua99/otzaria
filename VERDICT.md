READY
QA קבוצה עצמאית (T2, 25.12) של prbody/ta4b-g-fix — ענף test/audit-ta4b, ראש f215808dc (שני קומיטים על upstream/dev 8e3de824c). לא נוספו קומיטים.
כותרת מוצעת לקטע: בדיקות הדפסת לוח השנה: חיזוק שלוש בדיקות חלשות
שלוש המוטציות מהגוף שוחזרו בעותק נפרד של הקוד — בכל אחת הבדיקה הישנה (מ-upstream/dev) עוברת והחדשה (מהענף) נכשלת:
1. ‏_addWeekPages במקום _addDayPages בהדפסת יום (calendar_print_layouts_test «הדפסת יום מתוך לוח שבועי») — ישנה +1, חדשה ‎-1.
2. ‏view ?? CalendarPrintView.month (‏«בלי תצוגה מפורשת מודפסת התצוגה של הלוח») — ישנה +1, חדשה ‎-1.
3. ברירת המחדל של שבוע {'sunrise'} (calendar_print_dialog_options_test «מתג זמני היום כבוי כברירת מחדל…») — ישנה +1, חדשה ‎-1.
אין הסרות בקבוצה (אין מה לבדוק בסעיף ההסרות).
ספירות: test/tools/calendar/helpers + dialogs (17 קובצי בדיקה) — בסיס 300/0/0, ענף 300/0/0 (שוחזר). כיסוי בסיס מול ענף: 0 אבדו, 0 נוספו (שוחזר).
בדיקה מדגמית של העמודות: createCalendarPdf נקרא מ-calendar_screen.dart:865; ברירת המחדל של הזמנים מגיעה לדיאלוג דרך _defaultZmanim (calendar_print_dialog.dart:59) — נכון.
analyze/format נקיים על שני הקבצים; רק test/ (2 קבצים); אף PR פתוח (39 ב-25.12) לא נוגע בהם; לא הוסר שום תג issue.
