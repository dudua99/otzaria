READY
QA בלתי תלוי ל-fix/remove-orphan-calendar-keys-3512. ראש הענף: 7edf6a269. לא נדחפו קומיטים חדשים, כי לא היה מה לתקן.
כותרת PR: תיקון issue #3512 — הסרת מפתחות מזהה הלקוח והסוד היתומים של יומן Google. ב-PR כתוב Refs #3512, כי enableHtmlLinks עדיין ממתין להחלטה של המתחזקים.
הוכחה שהבדיקה נכשלת בבסיס: orphan_google_calendar_keys_test נכשל על upstream/dev a61eb1476 (מפתח נכתב לאחסון) ועובר בענף (2/2).
שורש הבעיה אומת: f3b20619a הוסיף את המפתחות, ו-1791edb17 הסיר את ה-getters וה-setters אבל השאיר את הקבועים. ב-lib של dev אין אף צרכן ל-googleCalendarClientId/Secret.
התיקון מינימלי: 16 שורות נמחקו ולא נוספה אף שורה ב-lib.
- ערך ישן באחסון נשאר חסום מתוספים, דרך התחילית key-google-calendar.
- הגיבוי נאסף מה-Hive box.
- השחזור לא מושפע.
בדיקות (test/settings, test/plugins/services ו-test/tools/calendar) ב-Flutter 3.50.1, הגרסה של CI:
- ענף: 4145 עברו, 26 דולגו, 2 נכשלו.
- בסיס: 4144 עברו, 26 דולגו, 3 נכשלו. בהרצה עצמה נמדד 4143/26/4, אבל הכישלון הנוסף, library_release_network_message_test desktop-light, הוא flake בעומס: הוא עבר כשהורץ לבד.
- שני הכשלונות המשותפים (personal_books_import ו-orphan_library_service) קשורים להרשאות root וקיימים גם בבסיס.
analyze ו-format נקיים. ui_lint: 0 הפרות חדשות, והסך זהה לבסיס (571).
קונפליקטים: merge-tree מול dev נקי. אין קונפליקט חדש מול 71 ה-PRs הפתוחים, ואף PR לא נוגע במפתחות.
לא נוספה הגדרה. אין שינוי ויזואלי, ולכן לא נדרשת בדיקה ויזואלית.
