NOT READY
MAINTAINER DECISION: ב-#7146 (הצעה, 11.12) אין שום תגובה של מתחזק — לא palmoni5, לא Y-PLONI ולא Nathaniel-260. לפי SWEEP 13.12, הצעה בלי החלטה היא NOT READY; המפיק מימש בלי אישור.
בנוסף, המדווח ב-Windows, ושם התיקון לא משנה דבר: lib/widgets/misc/app_cursors.dart:29-34 — ב-Windows גם _grab וגם _grabbing מחזירים את אותו _WindowsHandCursor (flutter#99323: אין grab/grabbing במנוע), כך שהיד לא נסגרת. המפיק כתב זאת בעצמו ובחר Refs. כדי שהבקשה תתקיים במחשב של המדווח צריך גליף "יד סגורה" חדש ל-Windows (עיצוב/נכס) — החלטה של Nathaniel-260.
הקוד עצמו תקין: ענף fix/pdf-hand-grabbing-cursor-7146 @ 109d277821404b73f9b3f683dfbc31c1dde796fe (2 קומיטים על upstream/dev 6f0668b34c). ValueNotifier ללחצן הראשי ב-Listener שעוטף את הצפיין, איפוס ב-up/cancel, dispose. הבדיקה החדשה (pdf_hand_mode_grabbing_cursor_test.dart) נכשלת על dev ועוברת בענף (אומת). ב-Linux/macOS יוצג אגרוף בזמן גרירה.
הערה קטנה אם ימשיכו: עם שתי אצבעות (מגע), שחרור של אחת מאפס את המצב גם כשהשנייה עדיין לחוצה — זניח בעכבר.
המלצה לרכז: לשאול את Nathaniel-260 אם רוצים יד סגורה (ואז לצייר גליף ל-Windows ב-AppCursors._grabbing, וכל משתמשי grabbingOf — כולל הענף הזה — יקבלו אותו); בלי זה אין טעם ב-PR עבור המדווח.
לא דחפתי קומיטים. לא הרצתי את סוויטת 136 הקבצים מחדש, כי ה-verdict נקבע על בסיס ההחלטה ולא על הקוד (המפיק דיווח 1374/0 מול 1373/1).
