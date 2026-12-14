NOT READY
ALREADY FIXED: 9e62a0d0c PR #7303 (תיקון issue #7278, מוזג 14.12 16:11Z) + 7cda823b4 (ypl, "קורא: שמור על בחירת קטע כותרת גם אחרי עדכון גלילה") — DUPLICATE OF #7278
#7314 הוא בדיוק #7278 (סגור): לחיצה על כותרת בוחרת את כל הקטע, וגלילה שמוציאה את שורת הכותרת מהמסך מבטלת את הבחירה. זה מה שפלמוני כתב ("כמדומה שדווח").
הסיבה בקוד, ומה שתוקן ב-dev (77c9108aa):
- combined_book_screen.dart ‏_onScroll (מפרשים בצד): היה מבטל כשהעוגן selectedIndex לא נראה. ב-772f7db71 הבחירה נחשבת נראית כל עוד שורה כלשהי בטווח selectedIndex..selectedHeadingSectionEnd נראית.
- text_book_bloc.dart ‏_onUpdateVisibleIndecies: איפוס העוגן ב-distance>3 נמדד כעת מסוף הקטע (headingEnd), ולכן selectedIndices לא מתרוקן בגלילה בתוך הקטע (7cda823b4).
אימות (Flutter 3.50.1, ‏-j 1, הקבצים heading_section_scroll_keeps_selection_test.dart + heading_section_selection_test.dart):
- upstream/dev ‏77c9108aa: ‏15 עברו / 0 נכשלו (וגם יחד עם heading_section_range_test ו-continuous_commentary_split_test: ‏65/0).
- 24756171f (dev לפני #7303), עם אותן בדיקות מ-dev: ‏8 עברו / 7 נכשלו. אלה בדיוק התרחישים של המדווח: גלילה שמוציאה רק את הכותרת, בתצוגה רגילה ורציפה, וחלון גלוי רחוק מהכותרת בתוך הקטע.
- גרסת המדווח 0.9.98+99803 קודמת לתיקון. התיקון יגיע אליו ב-nightly הבא שאחרי 14.12 16:11Z.
אין ענף קוד ואין PR. הצעה לסגור את #7314 ככפילות של #7278, בנוסח שב-COMMENT.md.
