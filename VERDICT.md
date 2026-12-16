READY
QA בלתי תלוי (סעיף 4). אין קומיטים חדשים — הענף נשאר כפי שהוא.
ענף: test/audit-widgets-navigation-ta3-3 @ b9fea3350 (קומיט אחד על upstream/dev c9c41a09b; רק test/widgets/navigation/responsive_action_bar_overflow_order_test.dart).
כותרת: בדיקות widgets/navigation: חיזוק בדיקות סדר ההסתרה וההחזרה של סרגל הכלים
4 חיזוקים, 0 הסרות (17 בדיקות בקובץ לפני ואחרי). הקלט הישן של שלוש מהן זהה לזה של :251 שנשארה כמות שהיא — לא אבד מקרה.
כל ארבע המוטציות שוחזרו מול הקובץ הישן (מ-c9c41a09b) והחדש באותה ריצה:
- החלפת plugin/search ב-toolbarOverflowOrder: "plugin hides before search" הישנה עוברת, החדשה נכשלת.
- search אחרי zoomIn: "search hides before zoom group" הישנה עוברת, החדשה נכשלת.
- לולאת ה-restore FIFO (שורה 337): "zoomOut+zoomIn restore together..." הישנה עוברת, החדשה נכשלת.
- `.take(1)` על stillHidden (שורה 347): כל הקובץ הישן עובר; בחדש נכשלות "atomic group returns together..." ו-"zoomOut+zoomIn restore together...".
"מי משתמש" אומת: partitionToolbarActionsForWidth נקראת רק מ-ResponsiveActionBar (responsive_action_bar.dart:453).
בדיקות (Flutter 3.50.1, 5 הקבצים ב-test/widgets/navigation/ בלי תת-תיקיות, --coverage): בסיס 30/0 נכשלו; ענף 30/0. כיסוי: 0 שורות lib אבדו.
dart analyze + dart format נקיים; הקובץ לא ברשימת ה-PRs הפתוחים; אין תגי issue שהוסרו.
merge-tree מול upstream/dev הנוכחי נקי; 97 PRs פתוחים — אף אחד לא נוגע בקובץ.
