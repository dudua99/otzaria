READY
QA בלתי תלוי של feat/top-heading-shortcuts-5990 @ c69ac71998fc726dd333fa80e998ef7cdf13c0c4 — לא נדחפו קומיטים (לא נמצא מה לתקן).
כותרת PR: תיקון issue #5990 — Alt+1 / Alt+Shift+1 לכותרת הבאה/הקודמת ברמה העליונה ; Closes #5990
כשל על dev: קבצי הבדיקה של הענף על upstream/dev 24756171f — 69 עברו / 5 נכשלו (3 בדיקות Alt+1/Alt+Shift+1 במסך הספר + 2 בדיקות כרטיס "קיצורים קבועים"); בענף 74/74 עוברות.
סוויטה (flutter 3.50.1, -j 1, test/shortcuts test/settings test/tabs test/text_book/view): ענף 5234 עברו / 2 דולגו / 2 נכשלו; upstream/dev העדכני (24756171f, כולל בדיקות חדשות מאז aa2dcb38d) 5250/2/2. אותן 2 כשלונות בשניהם (הרשאות root: personal_books_import_service_test, orphan_library_service_test) — לא קשור.
dart analyze על 7 הקבצים: נקי. dart format --set-exit-if-changed: נקי. ui_lint: הדוח זהה לבסיס (אין הפרות חדשות).
סקירת קוד: שורש — _getSortedTocIndices משטח את העץ ומאבד את הרמה; התיקון מסנן לפי רמה לפני מיון בלי מטמון, ומשתמש מחדש בחיפוש הבינארי הקיים. Alt+Shift+1: matchesShortcut דורש shift מדויק, ו-_matchesMainKey מזהה ספרה גם בפריסה עברית (מיקום פיזי). שומר isEditingText מפורש (נחוץ — קיצורי Alt עוברים את _shouldIgnoreWhileEditing). קיצור מוגדר של המשתמש ל-Alt+1 גובר (הבלוק הקבוע רץ אחרי). PDF — אין פעולת כותרת שם, כנכתב.
אין הגדרה חדשה: רק שתי שורות תצוגה בכרטיס הקבוע + תרגום; אין מפתח Settings.
התנגשויות: merge-tree מול upstream/dev העדכני — נקי (אין צורך במיזוג). מול 58 PR פתוחים (רשימת 14.12): התנגשות חדשה רק עם #7197 בקובץ המחולל settings_catalogs.g.dart — נפתר בהרצת המחולל.
החלטות פתוחות: Alt+2… לרמות עמוקות — לא מומש (לפי ההנחיה). הערה: ב-Windows Alt+Shift הוא קיצור החלפת שפה ברירת מחדל; לחיצה על 1 באמצע מבטלת את ההחלפה, אך כדאי בדיקה מקומית קצרה ב-Windows.
צילומים אמיתיים כבר קיימים: qa-shots/5990-real @ 96c824831.
