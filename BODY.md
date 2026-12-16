## מה השתנה
הקובץ `test/text_book/view/combined_view/hidden_text_details_state_test.dart` נכתב מחדש. שתי הבדיקות שהיו בו הריצו עץ ווידג'טים שנבנה בתוך הבדיקה עצמה (`_Harness`), ולא את מסך הקריאה. כך הן לא שמרו על הקוד שבאמת מונע את הבאג. לא נגעתי בקוד ייצור.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 58f7cdb2c | `hidden_text_details_state_test.dart:91` 'toggling decoration null<->BoxDecoration closes details (regression)' | אין קוד של האפליקציה: הבדיקה מרכיבה עץ משלה (`_Harness` עם `stableDecoration: false`) | הבדיקה מוודאת שבעץ המקומי שלה `details` נסגר. זו התנהגות של Flutter על קוד שנמצא בתוך הבדיקה, ולכן שום שינוי ב-lib לא יכול להכשיל אותה. | אין | הוסרה, כי היא לא בודקת דבר. |
| 2 | e6944b5c5 | `hidden_text_details_state_test.dart:104` 'stable decoration keeps details open after selection' | `CombinedView`. ב-`combined_book_screen.dart:3216` יש `DecoratedBox` קבוע ("decoration קבוע שומר על עומק הטקסט ועל מצב <details>"). `CombinedView` הוא מסך הקריאה הרגיל של ספר טקסט | הבדיקה בדקה את העץ המקומי עם `stableDecoration: true`. היא בכלל לא הריצה את `CombinedView`, ולכן לא שמרה על השורה הזו. גם שאר בדיקות התיקייה לא שומרות עליה. בדיקות ה-details ב-`commentary_opening_state_test`, למשל, בוחרות שורה, ובחירה לא משנה את הרקע (סמן צד, #4664). | אין | חוזקה ונכתבה מחדש על `CombinedView` אמיתי. הבדיקה פותחת `details` בשורה, מדגישה את השורה (`highlightedLine`, שמוסיף רקע) ומוודאת שה-`details` נשאר פתוח. מוטציה: עטיפת ה-`DecoratedBox` ב-`KeyedSubtree(key: ValueKey(backgroundColor))`, כלומר העץ נבנה מחדש כשהרקע משתנה, וזה בדיוק הבאג המקורי. עם המוטציה הקובץ הישן עובר, וכך גם כל `test/text_book/view/combined_view` (331 בדיקות). הבדיקה החדשה נכשלת. |

## בדיקות
- תיקיית `test/text_book/view/combined_view/` כולה, Flutter 3.50.1. בבסיס (upstream/dev a25131627): 331 עברו, 0 נכשלו. בענף: 330 עברו, 0 נכשלו. ההפרש הוא הבדיקה שהוסרה.
- כיסוי (`--coverage` על הקובץ): בבסיס 718 שורות lib מכוסות, ובענף 3953. הבדיקה מריצה עכשיו את מסך הקריאה האמיתי. 12 שורות של `enhanced_gesture_detector.dart` כבר לא מכוסות מהקובץ הזה, כי הבדיקה הישנה הקישה על השורה. כל ה-12 מכוסות ב-`test/text_book/view/selection/enhanced_gesture_detector_test.dart`, שנבדק לחוד.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי רק ב-test/ (קובץ אחד).

<!-- SUITE -->
