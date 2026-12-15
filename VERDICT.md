READY
QA בלתי תלוי ל-ta2-13 לפי notes/testaudit.md סעיף 4. ענף test/audit-plugins-models-utils-ta2-13 @ 7f1d88ce3. לא שיניתי בו כלום.
כותרת PR: בדיקות plugins: חיזוק בדיקה חלשה והסרת כפילות
REMOVE (reader_location_resolver_test:258): הבדיקה בשורה 114 בודקת את אותו מסלול, וגם יותר שדות (id 7 לא משפיע על currentRef). אימתתי במוטציה: currentTitle.isNotEmpty→false, והבדיקה בשורה 114 נכשלת. יש רק הסרה אחת, ולכן היא כל ההסרות.
FIX-WEAK (installed_plugin_offline_mode_test:58): המוטציה חזרה כמו שתוארה. בלי "if (!isOfflineMode) return this;" הבדיקה הישנה עוברת והחדשה נכשלת.
בדיקה מדגמית של העמודות: filterForOfflineMode משמש רק ב-main_window_screen.dart:577, לתוספים שמוצמדים לסרגל הניווט. בטבלה כתוב "רשימת התוספים בממשק", וזה קצת כללי מדי אבל לא שגוי. resolveReaderLocation נכון.
ספירות: ענף 409/0/0, בסיס 8e7cad385 ‏410/0/0. analyze ו-format נקיים. השינוי רק ב-test/. הקבצים לא ב-testaudit-openprs. merge-tree מול dev 1b20b6096 נקי, ואף PR פתוח לא נוגע בקבצים.
החלטה פתוחה: הענף מכסה שתי תיקיות (models, utils). המתאם יחליט אם לפצל אותו.
אין צורך בבדיקה ויזואלית.
