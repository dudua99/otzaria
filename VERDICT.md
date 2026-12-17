READY
7630d: באבחון, partiallyLoaded היה true תמיד אחרי טעינה חלקית, גם כשהספר כבר נטען כולו. עכשיו הוא true רק אם יש שורה שלא נטענה.
ענף: fix/partially-loaded-diagnostics-7630, ראש 9c14c9b9e365e6bfad52c5a7cbb59bd760174c3e. 2 קומיטים מעל upstream/dev 48208cfd8: הבדיקה 7766108fb, התיקון 9c14c9b9e.
כותרת PR: תיקון issue #7630 — partiallyLoaded באבחון רק כשיש שורה שלא נטענה
שורש הבעיה: f4937f61b (#3574) חישב את השדה כ-loadedLineFlags != null. אחרי ApplyFullBookContent הרשימה נשארת, וכל ערכיה true.
תיקון של שורה אחת: loadedLineFlags?.contains(false) ?? false. Refs #7630, לא Closes, כי בעיית הגלילה עצמה פתוחה.
בדיקות test/app_report ו-page_shape_sync_diagnostics: בענף 510 עברו, 0 נכשלו. בבסיס 509 עברו, 0 נכשלו. הבדיקה החדשה נכשלת על הבסיס.
analyze, format ו-ui_lint נקיים. אין סמלים שהוסרו. אין הגדרה חדשה.
התנגשויות: בדקתי 69 PRs פתוחים. רק #7682 נוגע ב-app_report_collector_test.dart, ו-merge-tree נקי מולו.
אין שינוי ויזואלי, ולכן אין צילומים.
