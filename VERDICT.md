READY
QA בלתי תלוי ל-#6739 (feature-default): הצמדה/ביטול הצמדה ו"סגור את האחרים" בתפריט ההקשר חלים על כל הכרטיסיות שבבחירה המרובה.
ענף: feat/tab-menu-multi-selection-6739, ראש 95558f151119b9dc15f4214e7064b5c0a59f30f9 (ללא שינוי. לא נדחפו קומיטים ב-QA).
כותרת PR: תיקון issue #6739 — הצמדה ו"סגור את האחרים" חלים על כל הכרטיסיות שנבחרו. Closes #6739.
בדיקה מחדש: ה-issue פתוח, 0 תגובות, ואין PR פתוח שמכסה אותו (חיפוש). אין הגדרה חדשה.
כישלון על dev: tab_context_menu_selection_test על lib של upstream/dev (fe27a1750): 2 עברו / 8 נכשלו. בענף: 10/10. בדיקת ה-bloc החדשה לא מתקמפלת על dev (אין פרמטר group), ובענף עוברת.
קוד: נקרא שורה-שורה. TogglePinTab בלי group מתנהג בדיוק כמו קודם (כפתורי הנעץ ברצועות לא שונו). CloseOtherTabs משאיר את הבחירה רק כש-keepTab בתוכה, ו-_normalizedSelection מפרק קבוצה של 1. אין קורא אחר ל-closeOtherTabsConfirmed או ל-CloseOtherTabs ב-lib. אין שינוי סדר בהצמדה (כמו בכרטיסיה בודדת). לא מצאתי דרך קצרה יותר.
סוויטה (test/tabs test/navigation test/shortcuts test/workspaces test/core/windowing, -j 1): בענף 2394 עברו / 2 דולגו / 1 נכשלה, ועל dev נקי 2383 / 2 / 1. הכישלון זהה בשניהם: navigation_repository_test checkLibraryIsEmpty (#1483), סביבתי (הרצה כ-root).
dart analyze: אין בעיות. dart format: 0 שינויים. ui_lint --check: תקין (0 חדשות).
קונפליקטים: merge-tree מול upstream/dev נקי. 74 PR פתוחים: אין קונפליקט חדש מול אף אחד מהם.
החלטה פתוחה: ההתנהגות (כלל Chrome לקבוצה מעורבת, הבחירה נשארת אחרי "סגור את האחרים") היא ברירת מחדל שהמתחזקים לא קבעו. זה כתוב ב-BODY.
צילום: אין שינוי חזותי. בדיקה ידנית מקומית רשות: Ctrl+לחיצה על 2-3 כרטיסיות, לחיצה ימנית → "הצמד כרטיסייה", ואחר כך "סגור את האחרים".
