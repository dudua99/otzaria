READY
ענף: test/audit-ta4e @ 0caefb689 (מ-upstream/dev e34af2750, אחרי #8213). קומיט אחד, קובץ אחד תחת test/, +3 −1.
כותרת: בדיקות installer: חיזוק בדיקת מחיקת ה-DLL של מנוע החיפוש הישן
נבדקו כל המקרים ש-#8213 הוסיף/שינה ב-test/installer, test/release, test/support. חוזקה בדיקה אחת (תנאי ssPostInstall חייב להימצא); השאר נשארו.
מוטציה בשני הסקריפטים: הבדיקה הישנה עוברת, החדשה נכשלת.
ריצות: test/installer ‏450/130/3 בבסיס = בענף (3 כישלונות zstd חסר בשניהם). כיסוי 637 = 637. analyze/format נקיים.
צריך QA (qa-ta4e-g) — לא T3.
