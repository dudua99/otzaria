READY
בדיקה בלתי תלויה של speed96. הענף perf/saveinactive-0102 @ 07602d6d9c07de22757f731b47ddbb4cd6ffd7cc יושב על dev ‏d568bacbf. לא הוספתי commits.
כותרת PR: ביצועים: מסך הקריאה אינו שומר שוב בחזרה מהרקע. אין issue, ולכן אין Fixes/Refs.
הוכחה: reading_screen_lifecycle_save_test נכשלת על dev (ציפייה ל-3, בפועל 5) ועוברת בענף.
בדיקות קשורות (test/tabs, ‏test/history, ‏main_window_selection_keep, ‏find_ref_selection_keep, עם -j 2): בענף עברו 1,247 ונכשלו 0. על dev עברו 1,246, ונכשלה 1 (הבדיקה החדשה).
חיפשתי מקרה שבו נתונים הולכים לאיבוד. לא מצאתי:
- קראתי את AppLifecycleListener ב-Flutter 3.50.4. ‏onInactive נקרא רק במעבר resumed→inactive. ‏onHide רק ב-inactive→hidden. ‏onPause רק ב-hidden→paused. ‏ServicesBinding._generateStateTransitions מייצר תמיד את כל המצבים שבדרך, גם לסגירה (resumed→detached עובר דרך inactive, hidden ו-paused). לכן כל ירידה עדיין שומרת, כמו קודם.
- דילוג קורה רק בעלייה (paused→hidden, ‏hidden→inactive). אז החלון מוסתר, והמשתמש לא יכול לשנות בו דבר. שינויים בכרטיסיות מקוד נשמרים ממילא ב-_emitAndSaveTabs.
- בדיקה משלי, 15 מעברים כולל detached→resumed: כל אחת מ-8 הירידות שמרה, ואף עלייה לא שמרה. היא לא נדחפה לענף.
- אין בקוד האפליקציה קריאה ל-handleAppLifecycleStateChanged, ולכן אין מעברים מדולגים שיכשילו את ה-assert של ה-listener. יש 4 בדיקות שמזיזות את מחזור החיים עם ReadingScreen, וכולן עוברות.
- ה-observer עדיין נחוץ (didChangeViewFocus). ה-listener נוצר ב-initState ונסגר ב-dispose.
- רצף מהיר (inactive→resumed→inactive): כל ירידה שומרת, כמו ב-dev. חלון שני: מחזור החיים משותף לכל האפליקציה, כמו קודם.
analyze ו-format נקיים. ui_lint --check: 0 חדשות.
merge-tree מול dev נקי. מול 71 ה-PRs הפתוחים אין התנגשות חדשה.
pubspec.lock לא נכלל. אין הגדרה חדשה. אין שינוי ויזואלי.
לא נבדק: Windows אמיתי (מזעור ושחזור). הלוגיקה נשענת על סדר המעברים של המנוע, וכך גם קודם.
