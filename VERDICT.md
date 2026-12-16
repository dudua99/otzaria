READY
ענף: test/audit-text-book-widgets-ta1-6, ראש 1faf4e416 (קומיט אחד על upstream/dev a25131627). merge-tree נקי מול dev.
כותרת PR: בדיקות text_book/view/widgets: הסרת בדיקה כפולה של שמירת מצב החלונית
רקע: שלושת הקבצים בתיקייה היו רשומים רק כ-kept(scan). עכשיו נקראו במלואם, 33 הגדרות בדיקה.
הסרה אחת: nav_panel_tour_target:100, שכלולה ב-:81. בבדיקה :81, אם initState רץ רק פעם אחת ו-dispose לא רץ, זה אותו State, ולכן מונה הלחיצות שבו נשמר ממילא.
מוטציה: KeyedSubtree רק בטאב פעיל. הבדיקה :81 נכשלת.
test/text_book/view/widgets: בבסיס 121/0, בענף 120/0. הכיסוי זהה (634 שורות). analyze ו-format נקיים. הקובץ לא ברשימת ה-PR הפתוחים.
