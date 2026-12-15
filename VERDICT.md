NOT READY
FILE TOUCHED BY OPEN PR: test/indexing/repository/indexing_repository_test.dart מופיע ב-notes/testaudit-openprs.txt (PR #6283 פתוח, משנה את הקובץ: 116+/6-). סעיף 4.4 של testaudit.md: אסור לגעת בקובץ כזה.
עובדות לבדיקה העצמאית:
ענף test/audit-indexing-ta13-2 @ 3783cca10. השינוי רק ב-test/, בשורה אחת: greaterThan(0) הפך ל-== 1.
המוטציה שבטבלה שוחזרה ב-indexing_repository.dart:1694, שבו increment(documents, added) הפך ל-added + 1:
- הבדיקה הישנה (מ-dev) עוברת.
- הבדיקה החדשה נכשלת.
- בלי מוטציה, הבדיקה החדשה עוברת.
הטענה בטבלה נכונה.
flutter test -j 1 test/indexing בענף: 540 עברו, 0 נכשלו. dart analyze נקי, dart format נקי.
מבחינת git, אין התנגשות בפועל:
- הענף מתמזג נקי ב-upstream/dev.
- PR #6283 כבר מתנגש ב-dev, ורשימת הקבצים המתנגשים זהה מול dev ומול הענף. אין התנגשות חדשה.
לכן, אם המתאם מחליט לוותר על כלל הרשימה במקרה הזה (שינוי של שורה אחת, ואין התנגשות חדשה), אפשר להעביר ל-READY בלי שינוי בקוד. אחרת, לדחות עד ש-#6283 ייסגר או ימוזג.
BODY.md: גוף ה-PR של המתקן, בלי שינוי. הוא תקין ואין בו מונחים פנימיים.
לא נוספו קומיטים.
