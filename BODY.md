# hist0101: תיוג שולחן שגוי בהיסטוריה אחרי מעבר שולחן (בדיקה, בלי קוד)
כן, זה באג אמיתי. הוכח בבדיקה עם ה-blocs האמיתיים: TabsBloc, ‏WorkspaceBloc, ו-HistoryBloc מול SQLite אמיתי. שני המאזינים הועתקו כמו שהם מ-reading_screen.dart ומ-main_window_screen.dart, ו-onWorkspaceTabsChanged הוא הגוף של _replaceWindowTabs.
תוצאה על dev ‏b06af8482 (שלוש בדיקות, ‏1 עברה ו-2 נכשלו כמצופה מבאג):
- כרטיסיית חיפוש פעילה בשולחן היעד נרשמה בהיסטוריה עם "שולחן א", השולחן הקודם.
- בטאב מפוצל של PDF + מפרשי PDF בשולחן היעד, הרשומה "מפרשים | משנה ברכות עמוד 4" נרשמה עם "שולחן א".
- טאב PDF או טקסט רגיל: שום דבר לא נרשם, כי לטאב משוכפל עוד אין controller מוכן או bloc טעון. זה המקרה הנפוץ, ולכן רוב המשתמשים לא נתקלים בזה.
הסיבה: במעבר שולחן, WorkspaceBloc מחכה להחלפת הכרטיסיות (await onWorkspaceTabsChanged) ורק אחר כך פולט את activeWorkspaceId החדש. המאזין של TabsBloc שולח CaptureStateForHistory ראשון, ו-HistoryBloc קורא את _currentWorkspaceName באותו רגע, כשהוא עדיין של השולחן הקודם. SetCurrentWorkspaceName מגיע רק אחרי זה.
התנאי לבאג: בשולחן החדש מספר הכרטיסיות או האינדקס הפעיל שונים (listenWhen). הטאב הפעיל צריך להיות חיפוש, חיפוש סמנטי, או מפרשי PDF.
מה המשתמש רואה:
- מפרשי PDF: הרשומה מופיעה בהיסטוריה של השולחן הקודם, שבו המקום הזה לא נקרא. בשולחן החדש היא מוסתרת (WorkspaceScope.isVisible). "נקה היסטוריה" בשולחן הקודם מוחק אותה. היא גם נספרת במכסה של השולחן הקודם (capPerGroup).
- חיפוש: רשומות חיפוש מוצגות בכל השולחנות, והמכסה והניקוי מתעלמים מהשולחן שלהן. ההשפעה היחידה: חיפוש טקסט ברשימת ההיסטוריה לפי שם השולחן מוצא את הרשומה תחת השם הלא נכון.
מתי התחיל: 5e0296256 ‏(ypl, ‏1.9.2026, ‏"fix(plugins): serialize workspace API operations", גרסת פיתוח 0.9.96). ה-commit הזה העביר את ה-emit של השולחן החדש אל אחרי await onWorkspaceTabsChanged. לפניו, מאז f1819c6b1 ‏(9.2.2026), השולחן נפלט לפני החלפת הכרטיסיות, והתיוג היה נכון.
שחזור: wip/fix-hist0101 @ 92e537e22, הפקודה flutter test -j 1 test/zz_hist0101/. הלוג נמצא ב-test/zz_hist0101/run-dev-b06af8482.log. צריך libgtk-3-dev בשביל super_native_extensions.
הצעה לשורת באג, בלי מצב חדש: במאזין של reading_screen, לא ללכוד כש-WorkspaceBloc.state.isChangingTabs. הדגל הזה כבר נפלט ב-add של SwitchToWorkspace/MoveTabsToWorkspace. בשולחן החדש שום דבר לא נרשם בזמן המעבר, כמו שקורה היום בטקסט וב-PDF, והטאב נרשם בפעם הבאה שעוברים טאב או סוגרים. אפשרות אחרת: לשלוח SetCurrentWorkspaceName של היעד לפני ReplaceAllTabs. היא נוגעת בסדר שנקבע בשביל התוספים ב-5e0296256, ולכן מסוכנת יותר.
אין ענף תיקון, אין PR ואין תגובות.
