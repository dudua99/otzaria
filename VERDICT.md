READY
QA בלתי תלוי ל-fix/keep-attached-download-on-lock-6740. ראש סופי: 78dcf9b9cfb2266481bc0e1015aa923ae244ac08 (4 קומיטים מעל upstream/dev fe27a1750, שלא זז).
כותרת PR: תיקון issue #6740 — עדכון מסד חיצוני שננעל ממשיך מההורדה שכבר הושלמה. Closes #6740 (ה-issue פתוח, אין PR פתוח עליו).
קומיט QA שנדחף: 78dcf9b9c — רק פיצול שורת תיעוד ארוכה במוריד (השורה הריקה אחרי ה-import הראשון נדרשת על ידי dart format ונשארה).
הוכחת כישלון על הבסיס: 4 בדיקות #6740 הועתקו ל-worktree של upstream/dev — כולן נכשלות (2 בקשות במקום 1 בשני מסלולי הנעילה; קבצים שמורים לא נמחקים בשתי בדיקות הניקוי). בענף כולן עוברות.
שורש אומת ב-git log -S: מחיקת קובץ ההורדה במוריד מ-497652304; keepPartial רק לרשת מ-4c0050c1a ו-482bffa33.
סקירת הקוד: השירות הוא הקורא היחיד של AttachedUpdateDownloader.download, וה-finally שלו מוחק את combined בהצלחה ובכל שגיאה חוץ מ-network/fileLocked — אין דליפה. ביטול, פגום, חתימה, אימות — עדיין נמחק. נתיב fallback מדלתא למלא מוחק כמו קודם.
ניקוי: _pruneKeptDownloads לפי slug (ייחודי בין מסדים תקינים — _slugTaken) והגרסה; הסרה מוחקת גם את .update-download שליד המסד. מקרה קצה תיאורטי בלבד: הסרת מסד שבור בעל slug זהה למסד אחר שבאמצע הורדה — לא חוסם.
בדיקות (test/attached_libraries + download_assistant_selection + plugin_attached_databases_api + library_setup_responsive, -j 1, Flutter 3.50.1 לפי CI): ענף 1068 עברו/0 נכשלו/13 דולגו; בסיס 1064/0/13.
analyze נקי; format נקי על השורות החדשות (official_attached_library_test.dart לא מפורמט כבר על dev — קיים מראש, לא נגענו). ui_lint: 83 מול 83, אותן הפרות.
קונפליקטים: merge-tree מול dev נקי; 74 PRs פתוחים — אין קונפליקט חדש, אף אחד לא נוגע בקבצים ששונו.
אין הגדרה חדשה. אין שינוי חזותי. בדיקה ידנית ב-Windows אופציונלית: לנעול את המסד בתוכנה אחרת, לעדכן (נכשל "נעול"), לשחרר וללחוץ שוב — ההתקנה מתחילה בלי הורדה.
