## test/personal_notes, test/app_report

### מה השתנה
קובץ אחד: `test/personal_notes/widgets/personal_notes_export_dialog_test.dart` — בדיקה אחת חוזקה (נוספו לה שתי טענות על מה ששמה מבטיח). לא הוסרה אף בדיקה.

נקראו כל הבדיקות שנוספו ל-dev אחרי הסקירה הקודמת בקבצים שכבר נסקרו: `personal_notes_export_dialog_test.dart` (‏14 חדשות, רובן בקבוצת #8158; 16 בסך הכול), ו-`app_report/view/app_report_send_operation_test.dart` (‏2) ו-`app_report/view/app_report_image_viewer_test.dart` (‏1). כל השאר נשארו כמו שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | ea4c7fb6e | `personal_notes_export_dialog_test.dart:360` «בחירה ידנית: "בחר את המוצגים" ו"נקה הכל"» | הכפתור "בחר את המוצגים"/"בחר הכל" ב-`_buildCheckList` של `PersonalNotesExportDialog` (‏`lib/personal_notes/widgets/personal_notes_export_dialog.dart:297`), הדיאלוג נפתח מ-`personal_notes_screen.dart:770` (ייצוא הערות) | הבדיקה לוחצת "בחר את המוצגים" אחרי חיפוש "ברכות" ולא בודקת מה נבחר; מיד אחר כך "בחר הכל" ו"נקה הכל" מוחקים כל עקבה, כך שגם אם הכפתור בוחר את כל ההערות (גם את המוסתרות) הבדיקה עוברת. | «"בחר את המוצגים" בוחר רק את התוצאות המסוננות» (:195) בודקת את אותו קוד משותף במצב "לפי ספר" | נוספו אחרי הלחיצה: `'2 נבחרו'`, ואחרי ניקוי החיפוש — השורה "שבת" (שהחיפוש הסתיר) לא מסומנת. מוטציה: `personal_notes_export_dialog.dart:297` ‏`selected.addAll(shown…)` → `selected.addAll(_rows…)` — הבדיקה הישנה עוברת, החדשה נכשלת (`"2 נבחרו"` לא נמצא). |

### בדיקות
- `test/personal_notes/widgets`: בסיס (upstream/dev 52cd389b0) ‏219 עברו / 0 נכשלו / 2 דולגו = ענף 219 / 0 / 2 (חיזוק בלבד, אין שינוי במספר הבדיקות).
- כיסוי (`--coverage test/personal_notes/widgets`): 11560 שורות מכוסות בבסיס ו-11560 בענף; 0 שורות אבדו.
- המוטציה הורצה ב-worktree נפרד של upstream/dev והקוד שוחזר.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים. רק קבצים תחת `test/` השתנו; אף PR פתוח לא נוגע בקובץ.

<!-- SUITE -->
