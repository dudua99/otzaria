READY
QA של ta1-8 (T3). ענף test/audit-text-book-combined-view-ta1-8 @ e6944b5c5, בלי שינוי, לא נוספו קומיטים.
כותרת PR: בדיקות combined_view: בדיקת שמירת טקסט מוסתר (details) על מסך הקריאה האמיתי
1. הבדיקה החדשה, שמחליפה את :95, נבדקה עם מוטציה. ב-combined_book_screen.dart:3216 ה-DecoratedBox קיבל key: ValueKey(backgroundColor), כך שהוא נבנה מחדש כשהרקע משתנה.
   - הקובץ הישן (2 בדיקות) עובר.
   - הבדיקה החדשה נכשלת.
   - בלי מוטציה, הבדיקה החדשה עוברת.
2. ההסרה של :81 כ"לא בודקת דבר" נבדקה. היא מאמתת התנהגות של Flutter על עץ שנבנה בתוך הבדיקה. מקוד האפליקציה היא נוגעת רק ב-EnhancedGestureDetector.onSingleTap.
   - מוטציה ש-onSingleTap לעולם לא נקרא: 13 בדיקות ב-enhanced_gesture_detector_test נכשלות. כלומר, מה שהבדיקה שהוסרה נגעה בו עדיין שמור.
test/text_book/view/combined_view/: בבסיס 331/0, בענף 330/0. ההפרש הוא הבדיקה שהוסרה.
analyze ו-format נקיים. רק test/ השתנה (קובץ אחד). הקובץ אינו ברשימת ה-PR-ים הפתוחים. merge-tree מול dev נקי.
BODY.md: גוף ה-PR של המתקן, בלי שינוי.
