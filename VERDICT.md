NOT READY
ALREADY FIXED: 9a8a4a4869 PR #5740 (mmichaelush, merged 2.12 in 0589778a84) — ב-CategoryPreviewPanel הכותרת, ה"אודות" והמונים עברו לתוך אותו CustomScrollView עם רשימת התוכן (SliverToBoxAdapter + SuperSliverList), ולכן גלגלת העכבר מעל התיאור גוללת את כל החלונית.
הסיבה בקוד (בגרסה המשוחררת): ב-0.9.98.3+809 (וגם 0.9.98+801, 0.9.98.2+807) lib/library/view/category_preview_panel.dart בנה Column קבוע: כותרת + Text(description) + מונים, ורק Expanded(ListView.builder) של התיקיות גולל. תיאור ארוך (תלמוד בבלי) חורג מהחלונית ואין מה שיגלול אותו — בדיוק התיאור של המדווח.
אימות אמיתי (בדיקת widget זמנית, לא נשמרה): חלונית 400×400, RTL, תיאור ארוך + 5 תתי-תיקיות, אירוע גלילת עכבר (PointerScrollEvent 300) מעל התיאור:
- upstream/dev aa2dcb38d: התיאור זז מ-y=168 ל-y=-132 (נגלל), בלי חריגות.
- קוד החלונית מ-0.9.98.3+809: התיאור נשאר ב-y=168, וגם "RenderFlex overflowed by 2828 pixels on the bottom".
התיקון יגיע למדווח בגרסה הבאה (0.9.99). אין צורך בשינוי קוד, אין ענף, אין PR.
הערה: מספר הגרסה 0.9.98+99803 משותף לגרסה המשוחררת ול-dev, אבל התיאור תואם רק את הקוד שלפני 9a8a4a4869.
