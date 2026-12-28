READY
שוחזר באמת: בבדיקה על החלון הראשי האמיתי ובאפליקציה האמיתית (Linux, 432×800, צפיפות "רגיל", 5 כלים מוצמדים): התווית הנבחרת ב־2-3 שורות, נשברת באמצע מילה, והאייקון שלה בגובה אחר (738/730 במקום אותו גובה).
סיבה: NavigationBar מצייר את התווית ב־Text בלי maxLines; מאז 5e73c1b15 (onlyShowSelected כשלא נכנס) התווית הנבחרת עדיין לא נכנסת ברוחב של יעד.
תיקון: BottomNavLabels.oneLine, DefaultTextStyle של שורה אחת עם שלוש נקודות סביב כל יעד (ה־Material של הסרגל מאפס DefaultTextStyle שמעליו). ‎+13 ב־bottom_nav_labels.dart, ‎+3 -1 ב־main_window_screen.dart.
ענף: fix/bottom-nav-labels-8387 @ 2438a0820 (2 קומיטים על upstream/dev 68c5cad04: בדיקה, תיקון).
כותרת PR: תיקון issue #8387 — תוויות הסרגל התחתון בשורה אחת בחלון צר
בדיקות: test/navigation -j1 בענף +791 -1, ב־dev +789 -1 (אותו כישלון לא קשור, navigation_repository_test #1483, root). small_screens + bottom_nav_labels: ענף 50, dev 48. analyze/format נקיים, ui_lint בלי חדשות.
התנגשויות: מול כל 74 ה־PR הפתוחים רק #8156 (mmichaelush, צפיפות מצומצמת וחלון צר, פתוח ופעיל) מקבל התנגשות חדשה, ב־main_window_screen.dart בלבד: #8156 כותב מחדש את בניית NavigationBar (BottomNavLabels.destination). את ההתנגשות ב־bottom_nav_labels.dart מנעתי (oneLine בסוף המחלקה).
  גרסה מוכנה על #8156: wip/fix-8387-on8156 @ 26c4ceb1b (הבדיקה + oneLine פרטי בתוך BottomNavLabels.destination, בלי שינוי ב־main_window). על הענף הזה small_screens + bottom_nav_labels: ‎+102, הכל עבר.
  המלצה: אם #8156 ימוזג קודם — לפתוח את ה־PR מגרסת on8156 (rebase על dev); אחרת לפתוח מהענף הזה, ומי שממזג שני יפתור שורה אחת.
צילומים: אמיתיים ב־qa-shots/8387-real (לפני/אחרי, ספרייה ומילון נבחרים, וחיתוכים של הסרגל), מקושרים ב־BODY. Harness ולוגים: wip/fix-8387 @ 0071e47b5 (tool_local/).
להחלטת המתחזקים (לא חוסם): תווית נבחרת ארוכה נקטעת עכשיו בשלוש נקודות ("ספר…"). חלופה: לתת לתווית הנבחרת לחרוג מעל התוויות המוסתרות של השכנים, וזה דורש יעד מותאם במקום NavigationDestination.
