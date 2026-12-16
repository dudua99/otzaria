READY
ענף: test/audit-printing-shaped-text-ta7-19, ראש 9deaaeaaa (קומיט אחד על upstream/dev a25131627). merge-tree נקי מול dev.
כותרת PR: בדיקות printing/shaped_text: חיזוק בדיקה חלשה של פריסת טקסט מעוצב על כמה עמודים
חיזוק אחד: shaped_text_layout_test:178. הבדיקה בדקה רק pages>1 ו-bytes>1000. עכשיו היא בודקת שכל השורות צוירו בדיוק פעם אחת.
מוטציה: restoreContext startLine = endLine + (endLine>0 ? 1 : 0). עם המוטציה, הקובץ הישן (12/12) וכל test/printing (450) עוברים, והבדיקה החדשה נכשלת.
הערה: מוטציה גורפת של endLine+1 נתפסת גם בבדיקה הקיימת 'moves a line...'. לכן נבחרה המוטציה שפוגעת רק במעבר באמצע פסקה.
test/printing/shaped_text: בבסיס 45/0, בענף 45/0. הכיסוי זהה (1006 שורות). analyze ו-format נקיים. הקובץ לא ברשימת ה-PR הפתוחים.
