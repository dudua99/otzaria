READY
QA בלתי תלוי ל-7051 (‏PR #7070 פתוח, הנושא פתוח). ענף fix/typo-report-shortcut-active-tab-7051 @ 64d2f99844ba28bc312a49f19080b30a4ea3a176. לא נדחפו קומיטים חדשים.
כותרת PR: תיקון issue #7051 — קיצורי מפרש בצורת הדף רק בטאב הפעיל. ‏Closes #7051.
אימות: בדיקת #7051 נכשלת עם ה-lib של dev ‏(Expected: false, Actual: true) ועוברת בענף.
שורש: המאזין הגלובלי (HardwareKeyboard) של מפרש צורת הדף רץ גם בטאב רקע. התיקון (שורה אחת, TickerMode) תואם את הדפוס הקיים ב-text_book_screen.dart:593, ב-commentators_tab_screen וב-text_book_search_screen. ‏reading_screen.dart:620 אכן עוטף טאב רקע ב-TickerMode(enabled: false).
מסלולים אחרים: בתצוגה המפוצלת, קיצור הדיווח של המפרשים (commentary_list_items.dart:631) ושל הטקסט הראשי תלויים בפוקוס, ולכן אינם חוצים טאבים. זה מאשר את ההנחה שבגוף ה-PR.
בדיקות (85 קבצים, Linux, Flutter 3.50.1): ענף 1230 עברו / 0 נכשלו / 1 דולגה; בסיס 1229 עברו / 1 נכשלה (האימות) / 1 דולגה.
dart analyze ו-format נקיים; ui_lint יצא עם rc=0 (בלי הפרות חדשות).
merge-tree נקי מול upstream/dev 2e78cbd90; אין קונפליקט חדש מול 43 ה-PR הפתוחים האחרים.
מגבלה ידועה (כבר כתובה בגוף ה-PR): בפיצול של שתי חלוניות זו לצד זו שתיהן עם TickerMode דולק. אפשר לטפל בזה בהמשך דרך activePane.
אין שינוי חזותי, ולכן לא צריך צילומים. גוף ה-PR עודכן במספרים מהריצה הזו.
