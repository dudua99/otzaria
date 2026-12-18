READY
QA עצמאי לענף test/audit-update-ta10-21, ראש 7539d10fe (בלי קומיטים חדשים). כותרת PR: בדיקות update: הסרת בדיקות כפולות של התיקייה הפרטית ושל שחזור ההחלפה
מוטציות (worktree נפרד, Flutter 3.50.1, כ-root):
- chmod 500 במקום 700 ב-createPrivateDirectory: הבדיקה הישנה ב-verified_artifact_test (מ-dev) עוברת, החדשה נכשלת; הבדיקה שהוסרה מ-private_directory_check_test (Actual 320) — כלומר הנוסח החדש מכיל אותה.
- הסרת תנאי ה-mode ב-isPrivateDirectory: נכשלת private_directory_check_test "a 0700 directory of ours is private; a widened mode is not" (מכסה את בדיקת 777 שהוסרה).
- הסרת בדיקת הגיבוי ב-pendingInterruptedSwapPlan: נכשלות swap_recovery_test "בלי תוכנית ובלי גיבוי…" ו-swap_recovery_guard_test "a give-up (plan without a backup)…". ויתור (tool/updater:79) קורה לפני יצירת גיבוי, ו-pendingInterruptedSwapPlan לא קורא את סימן הוויתור — הכפילות נכונה.
עמודת "מי משתמש" נבדקה ב-git grep: my_update_widget.dart:640-644, swap_recovery.dart:61, main.dart:1842, my_update_widget.dart:1198 — נכון.
test/update כולה: בסיס 555/44 דולגו/2 נכשלו, ענף 552/44/2 — זהה ל-BODY. שני הכשלונות סביבתיים וזהים בשניהם.
כיסוי: 3397 שורות בשניהם, אף שורה לא אבדה; המספרים לשלושת קבצי lib זהים ל-BODY.
analyze נקי, format נקי (0 changed), רק test/ השתנה, אין תגי issue בשורות שהוסרו.
רשימת ה-PRs הפתוחים: שלושת הקבצים רשומים שם (#6840, #6841, #6890). אומת: #6841 נסגר 14.12, #6890 נסגר 18.12 00:31Z; #6840 פתוח אבל ראשו 895392361 לא נוגע ב-test/update. נבדקו 64 ה-PRs הפתוחים: אף אחד לא משנה את הקבצים ואין התנגשות חדשה. merge-tree מול upstream/dev e6d8b90c9 נקי.
להחלטת המתאם: לעדכן את רשימת ה-PRs הפתוחים (להסיר את #6841/#6890 ואת שורות test/update של #6840).
