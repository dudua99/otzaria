# #5887 [דיווח מהתוכנה] גלילת עכבר מהירה מדאי
filed: 2026-11-23 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

העכבר גולל יותר מדאי מהר ביחס לגלילה הרגילה בשאר תוכנות מיקרוסופט. תודה רבה על תוכנה מעולה כ"כ- זיכוי הרבים פשוטו כמשמעו.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/6169dd66-8c0c-459c-a4e1-e5baa3e2ef9b)

<!-- app-report: 6169dd66-8c0c-459c-a4e1-e5baa3e2ef9b -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T18:29:
<!-- otzaria-issue-audit:2026-11-28:5887 -->
### בדיקת מסלול הגלילה — המרחק נשמר; עדיין חסר המיקום שבו נצפית הבעיה

בדקתי את `dev@48c441b`, כולל הקריאות בפועל ב[קורא המשולב](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/combined_view/combined_book_screen.dart#L2447-L2462) וב[צורת הדף](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/simple_text_viewer.dart#L3133-L3149). שתיהן משתמשות ב־`SmoothWheelScroll`. הרכיב [צובר את `scrollDelta.dy` פעם אחת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/misc/smooth_wheel_scroll.dart#L138-L166) ומבטל את פעולת ברירת המחדל של אותו אירוע; [ההחלקה פורסת את המרחק בזמן](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/misc/smooth_wheel_scroll.dart#L180-L220), בלי להכפיל אותו.

הרצתי **24 בדיקות של הרכיב המקורי**, עם `positioned_sliver_list 0.2.5` כפי שנעול באפליקציה. בין התוצאות: אירוע של 100 פיקסלים מסתיים בתזוזה של 100, ארבעה אירועים מסתיימים ב־400 גם כשהם מגיעים תוך כדי ההחלקה, והכיוון ההפוך והקצוות נשמרים. הקבצים המקוריים של הרכיב ושל הבדיקות לא שונו; בפרויקט הבדיקה בודד רק קבוע הזיהוי של גלילה אוטומטית מהתלויות שאינן נדרשות. [בדיקת המרחק המקורית](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/widgets/smooth_wheel_scroll_test.dart#L94-L124).

יש הבדל בין **מרחק לנקישה** לבין **משך ההחלקה**: ב[מנוע Windows של Flutter 3.47.9](https://github.com/flutter/flutter/blob/3.47.9/engine/src/flutter/shell/platform/windows/flutter_window.cc#L469-L479), מכפיל הגלגלת הוא `lines_per_scroll × 100 / 3`; הגדרת Windows של שלוש שורות נותנת מכפיל 100. שינוי זמן ההחלקה בלבד לא מקטין את המרחק. [PR #661](https://github.com/Otzaria/otzaria/pull/661) שהוסיף את ההחלקה מוזג ביולי, לפני הדיווח הזה, ולכן אינו ראיה שהדיווח כבר תוקן.

**כדי להכריע במקרה המדווח חסרים שני פרטים קטנים:** באיזה אזור זה קורה — טקסט ספר, מפרשים, PDF, ספרייה או תוצאות חיפוש — ומהי ההגדרה ״מספר שורות לגלילה בכל פעם״ ב־Windows. כדאי לצרף את שם הספר או ה־PDF, האם זו גלגלת עכבר רגילה, ומהי תוכנת Microsoft להשוואה. הקורא, ה־PDF ורשימות הספרייה אינם אותו מסלול גלילה.

**הטיפול הנכון:** למדוד באותו אזור את הדלתא הנכנסת ואת התזוזה המצטברת לנקישה; אם הן שונות, לתקן את המקום שמוסיף תזוזה. אם הן שוות והבקשה היא למרחק קטן יותר, זהו כיול של תגובת הגלגלת באותו משטח, בנפרד ממשך ההחלקה. יש לשמר את בדיקות המרחק, הכיוון, קצוות הרשימה, גלילה מקוננת וקיצורי Ctrl/Shift.

**גבול ההוכחה:** הבדיקות עברו ב־Flutter 3.47.7 מקומי; קוד מנוע Windows נקרא גם בגרסת 3.47.9 הנדרשת ל־HEAD. לא הורץ הבינארי המדווח ב־Windows ולא הוכח שהרכיב שנבדק הוא האזור שעליו דווח. לכן זו אינה הכרזה שהבאג נפתר או שאינו קיים.

