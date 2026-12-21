READY
QA בלתי תלוי של 7878. אין קומיטים חדשים, הענף כמו שהוא.
ענף: fix/readonly-dialog-arrow-scroll-7878 @ 597ee4b100, מעל upstream/dev a1ec75174. ‏2 קומיטים: בדיקה, ואחריה התיקון.
כותרת PR: תיקון issue #7878 — חיצים, PageUp/PageDown ו-Home/End גוללים דיאלוג לקריאה בלבד. ‏Refs #7878: רק דיאלוגים לקריאה בלבד. הכלל הכללי נשאר להחלטת המתחזקים, וזה כתוב ב-BODY.
fail-on-base: 2 הבדיקות החדשות נכשלות על dev, עם Actual: <0.0> (אין גלילה). בענף 4/4 עוברות.
Enter ביומן השינויים (AppDialog.singleAction עם customContent, בלי autofocus): העוטף מקבל מיקוד, ו-Enter סוגר את היומן. זה תואם במדויק את החוזה של DialogKeyboardNavigator ("Enter כשאין רכיב ממוקד שמגיב לו מפעיל את onConfirm"), וה-confirm כאן הוא "סגור". לדעתי מקובל.
חלון העדכון (twoActions): ל"עדכן כעת" כבר יש autofocus, ולכן העוטף לא לוקח מיקוד, ו-Enter לא משתנה. אין סיכון של התחלת עדכון בטעות.
Tab: לעוטף יש skipTraversal, ו-Tab עובר בין הכפתורים כמו קודם (יש לזה בדיקה). חיצים לצדדים ומקשים עם Ctrl/Alt/Shift לא נתפסים.
דיאלוגים אחרים: ההתנהגות מופעלת רק במי שמבקש אותה (scrollBodyWithKeys), ורק שני הדיאלוגים האלה מבקשים. ברירת המחדל false בכל הבנאים, וגם ב-AppDialog שבלי פעולות.
סוויטות -j 1 על 202 קבצים: ענף 3435 עברו / 16 דולגו / 4 נכשלו. בסיס 3433 / 16 / 6.
4 הכשלים המשותפים קשורים לסביבה ונכשלים גם בבסיס: personal_books_import copyFiles, ‏orphan_library delete, ‏verified_artifact 0700 (הרשאות, בגלל ריצה כ-root), ו-openpgp live gpg.
analyze ו-format נקיים על 7 הקבצים. ‏ui_lint: אין הפרות חדשות, ה-baseline לא השתנה. ‏pubspec.lock לא נכלל.
merge-tree: נקי מול dev. מול 33 PR פתוחים, כולל #3036 ו-#7623, אין קונפליקט חדש.
אין שינוי חזותי. בדיקה ידנית מומלצת ב-Windows: הגדרות ← מערכת ← "יומן שינויים", ואז חץ למטה, PageDown ו-End.
