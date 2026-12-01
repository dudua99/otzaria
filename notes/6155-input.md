# #6155 [דיווח מהתוכנה] היסטורית חלונית הניווט
filed: 2026-11-27 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

ישנם ספרים שאין בהם אפשרות ניווט כך שבכל פעם שפותחים אותם צריך לסגור את חלונית הניווט כדי שלא תתפוס מקום במסך נשמח אם אפשר שאוצריא תזכור בכל ספר מהפתיחה הקודמת אם חלונית הניווט היתה פתוחה או לא

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26100) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/faded04c-6486-45ec-97a6-80afe69c8f21)

<!-- app-report: faded04c-6486-45ec-97a6-80afe69c8f21 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:36:
### אבחון טכני — 28.11.2026

נבדק מול `dev@48c441b8c442`.

**ממצא:** המצב נשמר כיום בכרטיסייה: showLeftPane נכתב ב-TextReadingSnapshot/PdfReadingSnapshot, ו-resolveRestoredReadingLeftPaneState מכבד bool שמור. אולם פתיחה חדשה של ספר דרך BookOpenCoordinator מחשבת מחדש shouldAutoOpenReadingLeftPane מההגדרה הכללית key-default-sidebar-open ומרוחב החלון; אין כאן העדפה הנשמרת לכל ספר אחרי סגירת הכרטיסייה. זה מסביר מדוע סגירת החלונית אינה נזכרת כשפותחים את הספר מחדש מן הספרייה. זו הרחבה קטנה של מדיניות פתיחה, לא אובדן כללי של שמירת כרטיסיות.

**דרך טיפול:** לשמור את בחירת המשתמש בפתיחה/סגירה מפורשת לפי זהות ספר יציבה הכוללת מקור ומזהה, ולהשתמש בה בפתיחה חדשה לפני ברירת המחדל הכללית. שחזור כרטיסייה ימשיך לכבד את המצב הספציפי שלה; כניסה יזומה לחיפוש/תוכן עניינים תוכל לפתוח את החלונית. אין לסגור את כל החלונית אוטומטית רק בגלל TOC ריק: היא משמשת גם חיפוש וסימניות. עד למימוש ניתן לכבות פתיחה אוטומטית בהגדרות, אבל זו העדפה כללית ולא לכל ספר.

**אימות נדרש:** פתיחת ספר A, סגירת החלונית, סגירת הכרטיסייה ופתיחה חדשה; ספר B לא מושפע; שחזור שולחן עבודה משמר מצבים שונים; שני ספרים בעלי שם זהה ממקורות שונים; PDF וטקסט; פתיחה יזומה לחיפוש ותצוגה צרה. הבדיקות הקיימות test/utils/ui/reading_left_pane_policy_test.dart ו-test/tabs מתייחסות לשחזור/ברירת מחדל.

**ראיות בקוד ובדיון:**

- [book_open_coordinator.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/utils/navigation/book_open_coordinator.dart#L198-L232)
- [reading_left_pane_policy.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/utils/ui/reading_left_pane_policy.dart#L46-L71)
- [text_tab.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/tabs/models/text_tab.dart#L575-L589)
- [pdf_tab.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/tabs/models/pdf_tab.dart#L234-L258)
- [text_book_bloc.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/bloc/text_book_bloc.dart#L1303-L1324)

**מידת ודאות ומגבלות:** גבוהה למסלול פתיחה חדש ושחזור המצב בקוד. נקראו הגוף וכל התגובות (0), מדיניות הפתיחה והסדרות השמירה. לא בוצע שחזור ממשק ולא שונה קוד.

בדיקות האפליקציה לא הורצו: הקוד דורש Flutter 3.47.9, וה-SDK הזמין הוא 3.47.7.

<!-- otzaria-issue-audit:2026-11-28:6155 -->

**Y-PLONI** 2026-11-29T00:17:
לשמור פר-ספר? לא נראה לי.
@palmoni5 לסגור?

**palmoni5** 2026-11-29T00:18:
לא יודע

