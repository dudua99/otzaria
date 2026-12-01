# #5313 שמור וזכור
filed: 2026-11-17 by OtzariaBot | labels: from-forum | assigned: dudua99 | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

בשמור וזכור יש בעיה שלקוביות עצמם יש גלילה ולכן א"א לגלולל את העמוד.
ואם אפשר לעשות שיהיה חלוקה לפרקים, נפק"מ שאם סיימתי עד סוף הפרק שזה באמצע העמוד אני יכול לסמן עד לשם

---
https://otzaria.org/forum/post/48925

<!-- forum-labels: from-forum -->

## Comments
**yom-chadash** 2026-11-28T19:27:
### גלילת הכרטיסים כבר טופלה; סימון עד אמצע עמוד הוא בקשה נפרדת

החלק הבאגי טופל ב[PR #5547, שמוזג ב־19 בנובמבר](https://github.com/Otzaria/otzaria/pull/5547). במימוש הקודם התוכן גדל לאחר שינוי תצוגת מחזורי הלימוד, אך תא הרשת נשאר בגובה קבוע של 192 פיקסלים. לכן ה־`SingleChildScrollView` שבתוך הכרטיס קיבל טווח גלילה ותפס את המחווה לפני הדף.

ב־`dev@48c441b8c`, [רשת הכרטיסים מקצה כעת גובה 264 עם התאמה להגדלת הטקסט](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/tools/shamor_zachor/widgets/category_books_grid.dart#L340-L360). ההגדלה משתמשת ב־`scale(1)` ומוגבלת מלמטה ל־1, כך שהתא אינו מצטמצם עם גופן קטן והטיפול מתאים גם להגדלה לא לינארית. [הגלילה הפנימית נשארת כרשת ביטחון לחריגה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/tools/shamor_zachor/widgets/book_card_widget.dart#L196-L205); היא אינה אמורה לקבל טווח גלילה בכרטיסים שהגובה החדש מכיל.

[בדיקת הרגרסיה הקיימת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/shamor_zachor/category_books_grid_test.dart#L257-L379) עוברת דרך הרשת האמיתית, עם כותרת ארוכה, תגית ״הושלם״ וכמה הגדלות טקסט. היא בודקת שאין טווח פנימי בכרטיסים, שגלגלת מעל כרטיס מזיזה את הדף ושגרירה אינה גוללת את הכרטיס. קראתי את הבדיקה ואת המימוש; לא הרצתי אותה מחדש ולא נבדק כאן המחשב המדווח. אם הבאג עדיין קיים בבנייה שמכילה את #5547, הנתון הנוסף המועיל הוא רוחב החלון, גודל וגופן הממשק והכרטיס החורג — כדי למדוד את החריגה שנותרה, ולא להסיר הגנה מפני גלישת תוכן באופן גורף.

לגבי חלוקה לפרקים: כבר קיימת [בניית יחידות לימוד מעלי תוכן עניינים](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/tools/shamor_zachor/models/book_model.dart#L227-L273), אך הצרכן [טוען את תוכן העניינים הראשי](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/tools/shamor_zachor/providers/shamor_zachor_data_provider.dart#L528-L555). זה אינו בהכרח תוכן הפרקים החלופי. לדוגמה, ב[נתוני v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443) של ביצה, דף לה ע״ב מתחיל בשורה 1055, ואילו פרק ״משילין״ מתחיל בשורה 1062 בתוך אותו עמוד. זו דוגמת נתונים שנבדקה, לא זיהוי הספר שבו השתמש המדווח.

סימון סוף הפרק הזה בלי לסמן את יתר העמוד דורש יחידת התקדמות שונה; הוספת כותרת פרק בלבד אינה מספקת. מאחר שההתקדמות [נשמרת כיום לפי אינדקס יחידת הלימוד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/tools/shamor_zachor/providers/shamor_zachor_progress_provider.dart#L202-L210), אין להחליף את היחידות בלי לשמור את משמעות הסימונים הישנים. זהו שינוי רחב יותר של מודל המעקב והנתונים, ולכן החלק הזה לא הורחב במסגרת הסקירה של תיקונים קטנים. #5547 אכן מציין במפורש שאינו מממש אותו.

<!-- otzaria-issue-audit:2026-11-28:5313 -->

