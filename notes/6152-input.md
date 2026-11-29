# #6152 input (collected locally 29.11)

## #6152 [דיווח מהתוכנה] מיספור תוצאות בכרטיסית המפרשים
labels: bug,from-app,platform:windows
assigned: dudua99

### תיאור

בשורת החיפוש בכרטיסיית המפרשים לא ניתן לראות אם נמצאו תוצאות בחיפוש כמו"כ כדאי למספר את התוצאות ליד החיצים

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26100) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/733efb8b-8e11-4dea-adb2-5ef581d7c290)

<!-- app-report: 733efb8b-8e11-4dea-adb2-5ef581d7c290 -->
<!-- app-labels: from-app, bug, platform:windows -->

> **yom-chadash:** ### אבחון טכני — 28.11.2026

נבדק מול `dev@48c441b8c442`.

**ממצא:** ב-dev כבר קיים חיווי מפורש בכרטיסיית המפרשים: CommentarySearchPane מציג 'נמצאו N תוצאות' לפני בחירה ו-'תוצאה X מתוך N' אחרי בחירה, ומבטל את חצי הקצה. hasQuery && total == 0 מועבר ל-SearchPaneBase כחיווי ללא תוצאות. שתי כרטיסיות המפרשים (טקסט ו-PDF) מעבירות את מוני החיפוש והאינדקס הפעיל לרכיב הזה. לכן הבקשה למונה מכוסה בקוד הנוכחי; הדיווח על היעדר חיווי דורש לזהות בנייה ומסך מדויק (כרטיסיית מפרשים נפרדת לעומת חלונית מפרשים לצד הספר). אין עדיין הוכחה שהחוויה של המדווח תוקנה.

**דרך טיפול:** לא להוסיף מונה מקביל. לשחזר באותה כרטיסייה על build שמזוהה ב-SHA; אם המונה חסר למרות שהחיפוש עובד, לעקוב אחרי externalTotalResultsNotifier/externalCurrentIndexNotifier → CommentarySearchPane ולבדוק שעדכון השאילתה והביטול מפרסמים אותם. אם מדובר בגרסה ישנה, להפנות לגרסה הכוללת את הרכיב הקיים. צילום מסך ושאילתה עם שם ספר יפרידו בין מצב המתנה, אפס תוצאות ומספר תוצאות.

**אימות נדרש:** חיפוש עם אפס, אחת וכמה תוצאות; מצב חדש ללא בחירה (-1); Enter לתוצאה הראשונה; קודמת/הבאה עד הקצוות; שאילתה חדשה ואיפוס; טקסט ו-PDF; חלון צר. קיימת בדיקה הבודקת 'תוצאה 1 מתוך 3', 'תוצאה 2 מתוך 3' ו-'נמצאו 3 תוצאות'.

**ראיות בקוד ובדיון:**

- [commentary_search_pane.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/book_common/view/commentary_search_pane.dart#L36-L75)
- [commentators_tab_screen.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/commentators_tab_screen.dart#L1227-L1236)
- [pdf_commentators_tab_screen.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/view/pdf_commentators_tab_screen.dart#L1268-L1280)
- [commentary_search_pane_test.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/book_common/view/commentary_search_pane_test.dart#L34-L82)
- [commentary_search_pane_test.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/book_common/view/commentary_search_pane_test.dart#L84-L124)

**מידת ודאות ומגבלות:** גבוהה לקיום המונה וחיבורו בקוד; סיבת היעדרו אצל המדווח לא זוהתה. נקראו הגוף וכל התגובות (0), שני המסכים, רכיב החיווי והבדיקות. לא הורצה האפליקציה ולא הוכחה התאמה לגרסת המדווח.

בדיקות האפליקציה לא הורצו: הקוד דורש Flutter 3.47.9, וה-SDK הזמין הוא 3.47.7.

<!-- otzaria-issue-audit:2026-11-28:6152 -->
