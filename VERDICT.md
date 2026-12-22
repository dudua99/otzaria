NOT READY
NEEDS REPORT: בדוח e19e2a60-ba72-43d3-bef2-ef9ddc972461 צריך לחפש: (1) דגם לוח המגע ומנהל ההתקן (Precision / Synaptics / ELAN) ותאריך עדכון Windows האחרון. (2) ב-errors.txt / last_context: האם יש בכלל אירועי PointerPanZoom או PointerScroll מסוג trackpad, ושגיאות של DirectManipulation או WebView2. (3) מתי עודכנה התוכנה אצל המדווח: התקנה או עדכון אוטומטי בימים שלפני 21.12.
מה נבדק:
- הגרסה של המדווח, 0.9.98+99803, היא תג 0.9.98.3+809 (f6921637a, מ-2.11.2026), שנבנה ב-Flutter 3.47.7. התוכנה לא השתנתה "בימים האחרונים", אלא אם המדווח עדכן ממש עכשיו מגרסה ישנה. ספריית v44 (18.12) היא נתונים בלבד.
- Windows 11 Pro Build 26300 היא בניית Insider. הכשל הוא גורף: גם בספרים וגם בתוספים. גם WebView2 של התוספים (flutter_inappwebview_windows, מבוסס texture) מקבל קלט דרך המנוע של Flutter. לכן הכשל מצביע על שכבת הקלט של המנוע או של מערכת ההפעלה (DirectManipulation של לוח המגע), ולא על מזהה מחוות מסוים באפליקציה. כל מזהה כזה תלוי במסך שבו הוא נמצא, ולא היה פוגע גם בספרים וגם בתוספים.
- בקוד dev (f25feaa3b), המבחנים של גלילה בשתי אצבעות דרך הנתיבים האמיתיים עוברים: 34/34 ב-tab_swipe_detector_test, ‏tab_content_vertical_drag_recognizer_test, ‏commentary_card_nested_scroll_test ו-settings_tab_scroll_view_test. ביניהם 'גלילה אנכית בלוח מגע זזה מתחילת המחווה (#3975)'.
- בגרסת המדווח אין עדיין את tab_swipe_detector ו-trackpad_tab_swipe_recognizer: מבין קבצי המחוות יש בה רק trackpad_pan_recognizer (PDF), ‏touch_tab_swipe_recognizer ו-smooth_wheel_scroll.
- לא הרצתי את קוד 0.9.98.3 עצמו, כי הוא דורש Flutter 3.47.7.
- אין PR פתוח על הנושא. ל-issue אין תגובות (בדיקה מ-22.12).
אין קוד ואין ענף. REPLY.md הוא טיוטת תגובה בעברית למדווח, ששואלת את מה שחסר.
קשורים, לא לערבב: #6272 (6272s), ‏#7630, ‏#7385, ‏#7560.
