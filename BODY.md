## מה השתנה

שלושה קבצים בתיקייה `test/update/`. הוסרו שלוש בדיקות כפולות, ובדיקה אחת חוזקה כדי שתכיל את הבדיקה הכפולה שהוסרה מהקובץ השני. אין שינוי בקוד האפליקציה.

נבדקו במלואם שמונה קבצים, 81 בדיקות: `latest_release_test.dart`, `linux_installer_test.dart`, `private_directory_check_test.dart`, `signed_ready_to_install_reset_test.dart`, `swap_recovery_guard_test.dart`, `swap_recovery_test.dart`, `update_trust_regression_test.dart` ו-`verified_artifact_test.dart`. כל בדיקה הושוותה לבדיקות האחרות של אותו קוד, גם בקבצים האחרים בתיקייה. 78 בדיקות נשארו. אחת מהן חוזקה, ו-77 נשארו בלי שינוי.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק ומי משתמש בו היום | למה היא מיותרת או חלשה היום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 6e62c9b89 | `verified_artifact_test.dart:26` "is unpredictable, empty and owner-only" | `createPrivateDirectory` (`lib/update/verified_artifact.dart:30`). הקוראים: `my_update_widget.dart:644`, תיקיית ההורדה של העדכון, ו-`swap_recovery.dart:61`, תיקיית העבודה של עדכון עץ | בודקת רק שאין הרשאות לקבוצה ולאחרים: `expect((a.statSync().mode & 0x3f), 0)`. תיקייה שחסרה בה הרשאה של הבעלים עוברת. את המצב המדויק, 0700, בדקה רק בדיקה נפרדת בקובץ אחר (שורה 2 בטבלה) | `private_directory_check_test.dart:363` (מוסרת בשורה 2) | חוזקה: הבדיקה דורשת mode מדויק 0700 (`& 0x1ff == 448`). מוטציה: `chmod 500` במקום `chmod 700` ב-`createPrivateDirectory`. הבדיקה הישנה עוברת (כשהבדיקות רצות כ-root), והחדשה נכשלת (448 מול 320) |
| 2 | bca22ce62 | `private_directory_check_test.dart:363` "createPrivateDirectory makes a 0700 directory of ours" | `createPrivateDirectory` ו-`isPrivateDirectory` (`verified_artifact.dart:30`, `:68`). הקוראים: `my_update_widget.dart:640-644` | יוצרת תיקייה ובודקת mode 0700 ו-`isPrivateDirectory`. אחרי שורה 1, הבדיקה המקבילה בודקת את שני הדברים האלה על אותה פונקציה. בנוסף היא בודקת ששתי תיקיות שונות זו מזו ושהתיקייה ריקה | `verified_artifact_test.dart:26` "is unpredictable, empty and owner-only" | הוסרה, כי היא כפולה. מוטציה: `chmod 500` במקום `chmod 700`. הבדיקה המקבילה נכשלת |
| 3 | b72fe434b | `verified_artifact_test.dart:37` "a world-accessible directory is not private" | `isPrivateDirectory`, התנאי `(stat.mode & 0x3f) != 0` (`verified_artifact.dart:82`). הקורא: `my_update_widget.dart:640`, לפני שמורידים לתיקייה | תיקייה 777 אינה פרטית. הבדיקה המקבילה עוברת באותו תנאי עם 755. ב-755 אין הרשאת כתיבה לאחרים, ולכן היא תופסת גם תנאי שבודק רק ביטי כתיבה, ו-777 לא תופסת אותו. בנוסף היא בודקת שתיקייה 0700 כן פרטית | `private_directory_check_test.dart:315` "a 0700 directory of ours is private; a widened mode is not" | הוסרה, כי היא כפולה. מוטציה: ביטול תנאי ה-mode ב-`isPrivateDirectory`. הבדיקה המקבילה נכשלת |
| 4 | 7539d10fe | `swap_recovery_test.dart:119` "ויתור אינו נראה כהחלפה שנקטעה — אין מה לשחזר בעלייה" | `pendingInterruptedSwapPlan` (`lib/update/differential/swap_recovery.dart:72`). הקוראים: `main.dart:1842`, שחזור בעלייה, ו-`my_update_widget.dart:1198` | יוצרת תוכנית וסימן ויתור בלי תיקיית גיבוי, ומצפה ל-null. הפונקציה בכלל לא קוראת את סימן הוויתור. היא מחזירה null בכל פעם שאין גיבוי, ובאותו מצב בדיוק (תוכנית בלי גיבוי) כבר בודקות שתי בדיקות אחרות. המעדכן כותב את הסימן לפני שהוא יוצר גיבוי (`tool/updater/otzaria_updater.dart:79`), כך שהמצב הזה הוא בדיוק ויתור | `swap_recovery_test.dart:30` "בלי תוכנית ובלי גיבוי אין מה לשחזר" (החלק השני). וגם `swap_recovery_guard_test.dart:225` "a give-up (plan without a backup) does not block a new update" | הוסרה, כי היא כפולה. מוטציה: מחיקת בדיקת הגיבוי ב-`pendingInterruptedSwapPlan`. שתי הבדיקות המקבילות נכשלות |

## בדיקות
- `test/update/` (כל התיקייה, 39 קבצים, Flutter 3.50.1, עם כיסוי):
  - בבסיס (dev 5af2c4187): 555 עברו, 44 דולגו, 2 נכשלו.
  - בענף: 552 עברו, 44 דולגו, 2 נכשלו.
  - ההפרש הוא בדיוק שלוש הבדיקות שהוסרו.
  - שני הכשלונות זהים בבסיס ובענף, והם תלויי סביבה. הראשון: `verified_artifact_test` "a 0700 directory that cannot be written…" נכשלת כשרצים כ-root, כי הדילוג שלה בודק רק את משתנה `USER`. השני: `openpgp_matrix_test` "live gpg…" תלויה בגרסת ה-gpg המקומית.
- כל קומיט הושאר ירוק: הבדיקות של הקובץ שנגע בו הורצו אחרי כל קומיט.
- כיסוי (`lcov.info` של התיקייה, בסיס מול ענף): אף שורה ב-`lib/` לא איבדה כיסוי. 3397 שורות מכוסות בשניהם. `verified_artifact.dart`: 45 מתוך 53. `swap_recovery.dart`: 40 מתוך 48. `private_directory_check.dart`: 71 מתוך 96.
- `dart analyze` נקי ו-`dart format --set-exit-if-changed` נקי על שלושת הקבצים.
- השינוי נוגע רק ב-`test/`. אין תג issue בבדיקות שהוסרו. אף PR פתוח לא משנה את שלושת הקבצים.

<!-- SUITE -->
