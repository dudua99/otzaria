READY
סקירה עצמאית (rv24b) של שלושת ה-PR שלנו: #8114, #8027, #7801. נעשה שינוי אחד: פישוט ב-#7801. ב-#8114 וב-#8027 לא נדחף דבר.

## #8114 (issue #8054, כותרת ההצצה של מפרש פותחת את ספר המפרש) — READY, no change
ראש: 2b93dba76 (ללא שינוי). merge-tree מול dev ‏ce68e5272 נקי. מול #8144, #8120, #7939 נקי. #3036 ו-#6319 מתנגשים עם dev כבר עכשיו, ולכן אין כאן התנגשות חדשה.
- העיצוב לא נבדק (ממתין לדעות UX). נבדקו רק נכונות ופשטות:
  - שלושת הקוראים של buildCommentatorsContextMenuChildren: הקורא של PDF לא מעביר previewLinksByCommentator, ולכן אין בו הצצה, ו-onOpenLink לא נדרש שם.
  - הספר נפתח דרך openLinkTarget. זה אותו נתיב של תפריט הקישורים באותו מסך (combined_book_screen:1850, simple_text_viewer:2413).
  - כותרת שחוזרת על הקודמת מוסתרת (SizedBox.shrink), ולכן אין לחיצה כפולה.
  - keepOpen של פריט המפרש לא משאיר תפריט פתוח מעל הכרטיסייה החדשה: כדי ללחוץ על הכותרת צריך להיכנס להצצה. ההצצה מתקבעת, ו-onPinned סוגר את התפריט (_closeContextMenu).
- בדיקות: 4 קבצי הבדיקה של ה-PR, `flutter test -j 1`: בענף 75 עברו, 0 נכשלו. על dev הם לא מתקמפלים: הטיפוס של onOpen השתנה ל-ValueChanged<Link>. analyze ו-format נקיים על 8 הקבצים.

## #8027 (issue #7982, מסך ההערות לכל הרוחב + "פתח") — READY, no change
ראש: f854917a4 (ללא שינוי). merge-tree מול dev נקי. אף PR פתוח אחר לא נוגע ב-personal_notes_screen.dart (notes/perf-avoid-files.md).
- גובה השורה מחושב פעם אחת לשורה, ולא בכל כרטיס. הכרטיס הפתוח גדל, ושאר הכרטיסים נשארים בגובה השורה. אין שאילתה חדשה ואין FutureBuilder חדש.
- הערה לא חוסמת: לחיצה על "פתח" עושה setState לכל המסך. ה-FutureBuilder של כל שורה ממופתח, ו-_tocFor נשמר במטמון, ולכן העלות היא בנייה בלבד, בלי קריאות.
- בדיקות: test/personal_notes/personal_notes_screen_test.dart בענף: 33 עברו, 0 נכשלו. ה-QA הקודם (prbody/7982-qa) הריץ 1258/2/0 בענף ו-1256/2/2 בבסיס. analyze ו-format נקיים.

## #7801 (issue #7781, מפרשי ברירת המחדל לפי סדר הדורות) — READY, new head 8eeb203626b3b23c97e1e0a8ed02421268dc8080
ממצא: orderDefaultCommentatorsForReading ב-commentator_group_builder.dart שכפלה את רשימת הדורות (_eraOrder = _eraCategories של text_manipulation.dart). בנוסף היא חיפשה לכל מפרש את הדור שלו (indexWhere + contains). אבל splitByEra, שכבר נקראת, מחזירה מפה שמסודרת לפי הדורות (_eraCategories ואחריהן "מפרשים נוספים"), וכל דור בסדר הקלט (position).
תיקון (fast-forward, קומיט 8eeb20362): getBaseCommentators עובר על eras.values, ו-_byDeathYearInPlace הועברה ל-default_commentators.dart כפונקציה פרטית. commentator_group_builder.dart חזר להיות זהה ל-dev. זה גם מבטל חפיפה של קבצים עם #8144.
- ההתנהגות זהה, כי כל כותרת נמצאת בדיוק בדור אחד של splitByEra, ובאותו סדר. שורות ב-lib בכל ה-PR: מ-+96/-4 ל-+59/-4 (בקומיט: +24/-61).
- בדיקות: 19 הקבצים שמייבאים את default_commentators / commentator_group_builder / book_chronology_repository: 234 עברו לפני הפישוט ו-234 אחריו. עם test/text_book/bloc ו-test/pdf_book: ‏1872 עברו, 0 נכשלו, 0 דולגו. analyze ו-format נקיים.
- merge-tree מול dev נקי. מול #8144, #8118, #8124 נקי.
- BODY-7801.md: שורת "הקוד" עודכנה, ונוספה שורת בדיקות. שאר הגוף לא השתנה.
- נבדק גם לפי QA.md סעיף 8. הבחירה השמורה לא מסודרת מחדש: restoredSelection קודם. העלות לכולם: בכל פתיחת ספר עם 2 מפרשי ברירת מחדל ומעלה יש splitByEra (טבלה במטמון) ו-libraryBooksByTitle (מעבר על עץ הספרייה בזיכרון, בלי DB). זה לא נמדד כאן, וה-QA הקודם קיבל את זה.

בדיקה מקומית: לא נדרשת בשביל הפישוט. הצילומים של #7801 עדיין תקפים, כי הסדר זהה.
