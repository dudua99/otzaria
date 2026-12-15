NOT READY
NEEDS REPORT: דוח תקיעה חדש מאותה משפחה (ChangeNotifier.removeListener ← SingleTickerProviderStateMixin.dispose ← ImplicitlyAnimatedWidgetState.dispose מתחת ל-_OverlayPortalElement, בתוך _InactiveElements._unmount) מבנייה 0.9.98.3+14 ומעלה, שכוללת את שלושת כלי האבחון שכבר מוזגו: a0eb54c3e (#5997, 96 פריימי ה-Dart החיצוניים ברשומת התקיעה), 85ff35c17 (#6731, הכלי הפתוח בשורת Context), 130682913 (#7164, ticker_census ב-developer_diagnostics.jsonl). לחפש בו: (1) בפריימים החיצוניים — איזה build/dispose של מסך התחיל את הפירוק (בעל העץ); (2) ב-Context — screen/tab/tool ברגע התקיעה; (3) ב-ticker_census האחרון לפני התקיעה — maxProviderStates ו-top (סוג ילד ה-TickerMode ו-topStates): האם יש קבוצה עם עשרות אלפי TickerProvider (עץ ענק) או מספר קטן (=> רשימת מאזינים שמצטברת, השערת palmoni5 מ-5.12).
issue #5994 (SWEEP 14.12 B, [תקיעה]). פתוח, אין PR פתוח שמכסה.
Coordinator note: שלושת ה-PRs הממוזגים (#5997, #6731, #7164) הם אבחון בלבד, כולם "Refs #5994" ואומרים במפורש שאינם מתקנים. לכן לא ALREADY FIXED.
החלטת מתחזק: palmoni5 (28.11) "בלי זה כל תיקון יהיה ניחוש... ה-issue נשאר פתוח לדוח כזה"; 13.12: המקרים עם removeListener "עדיין מחכים לדוח מבנייה שבה אוסף הדגימות שומר את הפריימים החיצוניים". palmoni5 (9.12) לשאלת Y-PLONI אם לסגור: "צריך לבדוק, כנראה שלא".
כל הדוחות שבשרשור (24.11–13.12) הם מ-0.9.98+99802/99803, לפני הכלים האלה, ולכן אין בהם את בעל העץ. לפי כלל NO GUESSING לא נבחר רכיב לתיקון.
המקרה של 13.12 (RenderParagraph.dispose, working set 90MB מול private 444MB) — palmoni5 מייחס אותו להחלפה לדיסק; לא משנה את המסקנה.
אין ענף, אין קומיטים, אין push לקוד. אין הגדרה חדשה.
