READY
QA בלתי תלוי לענף test/audit-core-multiview-ta11-10 — ראש 516a1e291 (ללא קומיטים חדשים מה-QA).
כותרת PR: בדיקות core/windowing/multiview: חיזוק בדיקה חלשה, הסרת כפילות ואיחוד בדיקות חוזרות
שורה 1 (חיזוק): מוטציה ב-ToolTab.fromJson (seed '{}') — הבדיקה הישנה עוברת, החדשה נכשלת. אומת.
שורה 2 (הסרת כפילות): מוטציה — מחיקת הסשן בענף הכשל של _recordClose — הבדיקה המקבילה closed_windows_restart_test "נשמר סשן לאחר כשל כתיבה ופתיחת חלון חדש" נכשלת (וגם בדיקה נוספת). ההבדל היחיד בהכנה (restoreMainWindow) לא משפיע על נתיב closeView. אומת.
שורה 3 (איחוד): כל ההצהרות של שתי הבדיקות נשמרו; מוטציה (ביטול רישום openFailed) מכשילה את הבדיקה המאוחדת.
הערה (קיים כבר ב-dev, לא נגרם ע"י ה-PR): ההצהרה sessions.rows[2] isNull לא תופסת ביטול של `_store.delete` בטיימאאוט (deleteRowOnTimeout) — עוברת גם על הבדיקה המקורית ב-base. אפשר לחזק בסבב נפרד.
עמודת "מי משתמש היום": נבדקו 6 ההפניות — נכונות (נתיבים מקוצרים: cross_window_tab_drag.dart נמצא ב-lib/core/windowing/, toc_open_menu.dart ב-lib/book_common/utils/, app_report_collector.dart ב-lib/app_report/repository/).
בדיקות test/core/windowing/multiview/ (16 קבצים, -j 1): base 189 עברו/0/0, ענף 187/0/0 — ההפרש = בדיקה שהוסרה + בדיקה שאוחדה.
כיסוי: 5,776 שורות בשני הצדדים, 0 אבדו.
רק 3 קבצי test/; אף קובץ מרשימת ה-PRים הפתוחים; תגית issue #5495 בשם הקבוצה נשמרה; אין תגיות issue בשורות שהוסרו.
dart analyze נקי; dart format --set-exit-if-changed נקי (3 קבצים); ui_lint — זהה ל-base.
התנגשויות: merge-tree נקי מול upstream/dev 1b20b6096; אף אחד מ-106 ה-PRים הפתוחים לא נוגע בקבצים האלה.
אין החלטה פתוחה. אין שינוי ויזואלי.
