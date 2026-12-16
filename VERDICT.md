READY
ענף: test/audit-text-book-combined-view-ta1-8, ראש e6944b5c5 (שני קומיטים על upstream/dev a25131627: הסרה, ואחריה חיזוק, באותו קובץ). merge-tree נקי מול dev.
כותרת PR: בדיקות combined_view: בדיקת שמירת טקסט מוסתר (details) על מסך הקריאה האמיתי
הממצא: hidden_text_details_state_test בדק עץ מקומי (_Harness) ולא את CombinedView. השורה שמונעת את הבאג (combined_book_screen.dart:3216, DecoratedBox קבוע) לא הייתה שמורה בשום בדיקה.
הוכחה: מוטציה KeyedSubtree(ValueKey(backgroundColor)). עם המוטציה כל test/text_book/view/combined_view (331) עובר, והבדיקה החדשה נכשלת.
הבדיקה 'regression' הוסרה, כי היא בודקת התנהגות של Flutter על קוד הבדיקה עצמה.
test/text_book/view/combined_view: בבסיס 331/0, בענף 330/0. כיסוי: 12 שורות של enhanced_gesture_detector שהקובץ כבר לא מכסה מכוסות בבדיקה הייעודית שלהן. analyze ו-format נקיים. הקובץ לא ברשימת ה-PR הפתוחים.
