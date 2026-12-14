אין PR: הבעיה כבר תוקנה ב-dev.

#7314 זהה ל-#7278: בחירת כותרת מסמנת את כל הקטע, וגלילה שמוציאה את שורת הכותרת מהמסך מבטלת את הסימון.

- PR #7303 (‏772f7db71, מוזג 14.12): ‏`_onScroll` ב-`combined_book_screen.dart` מבטל את הבחירה רק כשאף שורה בטווח הקטע (`selectedIndex`..`selectedHeadingSectionEnd`) לא נראית.
- 7cda823b4 (ypl): ‏`_onUpdateVisibleIndecies` ב-bloc מודד את המרחק מסוף הקטע, ולכן `selectedIndices` לא נמחק בגלילה בתוך הקטע.

## בדיקות
- upstream/dev ‏77c9108aa: ‏`heading_section_scroll_keeps_selection_test.dart` + `heading_section_selection_test.dart` — ‏15 עברו, 0 נכשלו.
- 24756171f (לפני #7303), עם אותן בדיקות: 8 עברו, 7 נכשלו.

<!-- SUITE -->
