## מה היה שבור

בתחילת ספר שמות (ובכל מקום שבו כותרת פרשה או נושא מוזרקת מעל כותרת של הספר) הכותרות לא היו במרחקים שווים. מדדתי באפליקציה האמיתית (dev ‏bcaafd11b, ספרייה v44, גודל הכתב שבברירת המחדל 25, חלון 1280x800). הרווח הוא בין תחתית שורת הכותרת לראש השורה הבאה:

| מ- | אל | רגילה | משולבת | צורת הדף |
|---|---|---|---|---|
| שמות (h1) | פרשת שמות | 10 | 10 | 10 |
| פרשת שמות | ראשון | 0 | 0 | 0 |
| **ראשון** | **פרק א (h2)** | **20** | **20** | **20** |
| פרק א | הפסוק הראשון | 12 | 12 | 12 |

הרווח בין "ראשון" ל"פרק א" כפול מכל רווח אחר, אף ש"ראשון" הוא ציון קטן ששייך לכותרת הפרשה. זה מה שבולט בתמונה של המדווח. הרווח בין "פרשת שמות" ל"ראשון" כבר תוקן ב-#8245 (‏#8226).

## הסיבה

- הכותרות המוזרקות (פרשה ועלייה) עולות אל מעל שורות הכותרת של הספר (‏`sectionHeadingLinesAbove`, ‏973bd0ec0). ב-v44 שורה 0 של שמות היא `<h1>שמות</h1>`, שורה 1 היא `<h2>פרק א</h2>`, ושורה 2 היא הפסוק. "פרשת שמות" ו"ראשון" מעוגנות בשורה 2 ומוצגות מעל שורה 1.
- ‏90eddb3da (‏#8222, 23.12) הוסיף לכל שורה שכולה כותרת רווח לפי רמתה (`AppFonts.headingSpacing`). ל-h2 זה 18 פיקסלים מעל ו-8 מתחת. הרווח העליון נועד להפריד כותרת מהטקסט שלפניה, אבל הוא חל גם כשמעל השורה יש כותרות מוזרקות: 18 ועוד ריפוד השורה (2) נותנים 20.

## התיקון

כלל אחד: **שורה שכולה כותרת, שמוצגת מיד מתחת לכותרות המוזרקות, מקבלת מעליה את הרווח שהיא משאירה מתחתיה** (ל-h2 ‏8 במקום 18).
- ‏`SmartTextWidget.belowSectionHeadings`: ‏`_withHeadingSpacing` משתמש בו לרווח העליון.
- התצוגה הרגילה והמשולבת (`CombinedView`) וצורת הדף (`SimpleTextViewer`) מעבירות אותו רק לשורה שהכותרות המוזרקות מוצגות מעליה באותו פריט.
- כותרת אחרי טקסט (למשל "פרק ב" אחרי פסוק) לא משתנה. גם שורה שאינה כותרת לא משתנה, וגם פסקה רציפה (שם הכותרת בתוך הזרימה).
- אחרי התיקון, בשלוש התצוגות: 10 / 0 / **10** / 12.

Fixes #8496

## צילומים מהאפליקציה

האפליקציה האמיתית (בניית Linux debug על Xvfb, ‏1280x800, ממשק בעברית, ספרייה v44), שמות פרק א. בכל תמונה למעלה לפני (dev) ולמטה אחרי.

תצוגה רגילה:
![](https://raw.githubusercontent.com/dudua99/otzaria/d54d664b01cafd63d92cd5c15264f8e2992dff6a/heads8496-regular-compare.png)

תצוגה משולבת:
![](https://raw.githubusercontent.com/dudua99/otzaria/d54d664b01cafd63d92cd5c15264f8e2992dff6a/heads8496-combined-compare.png)

צורת הדף:
![](https://raw.githubusercontent.com/dudua99/otzaria/d54d664b01cafd63d92cd5c15264f8e2992dff6a/heads8496-pageshape-compare.png)

המסכים המלאים: רגילה [לפני](https://raw.githubusercontent.com/dudua99/otzaria/d54d664b01cafd63d92cd5c15264f8e2992dff6a/before_regular.png) / [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/d54d664b01cafd63d92cd5c15264f8e2992dff6a/after_regular.png), משולבת [לפני](https://raw.githubusercontent.com/dudua99/otzaria/d54d664b01cafd63d92cd5c15264f8e2992dff6a/before_combined.png) / [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/d54d664b01cafd63d92cd5c15264f8e2992dff6a/after_combined.png), צורת הדף [לפני](https://raw.githubusercontent.com/dudua99/otzaria/d54d664b01cafd63d92cd5c15264f8e2992dff6a/before_pageshape.png) / [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/d54d664b01cafd63d92cd5c15264f8e2992dff6a/after_pageshape.png).

## בדיקות

- `test/text_book/view/combined_view/heading_under_section_heading_gap_test.dart` (חדשה): ספר עם `<h1>`, ‏`<h2>פרק א</h2>` ופסוק, וכותרת נושא מעוגנת בפסוק.
  - "פרק א" רחוק מהכותרת המוזרקת כמו שהיא רחוקה משם הספר: ב-dev ‏20 מול 10 (נכשלת), בענף 10 (עוברת).
  - "פרק ב" אחרי פסוק שומר 22 פיקסלים: עוברת בשניהם.
- ‏`flutter test -j 1` על test/widgets/smart_text, ‏test/text_book/view/combined_view, ‏test/text_book/view/page_shape, ‏test/text_book/view/reader_line, ‏parasha_aliyah_gap_test ו-inline_section_markers_test (כולל החדשה):
  - ענף: 1,460 עברו, 0 נכשלו.
  - dev ‏bcaafd11b עם הבדיקה החדשה: 1,459 עברו, נכשלה 1 (החדשה).
- `dart analyze` ו-`dart format` נקיים בקבצים שנגעתי בהם. ‏`dart tool/ui_lint_cli.dart`: אין הפרות חדשות.

- בדיקה בלתי תלויה (QA):
  - הבדיקה החדשה נכשלה ב-dev ‏bcaafd11b ועוברת בענף. אותה קבוצת בדיקות הורצה שוב: בענף 1,460 עברו ו-0 נכשלו, ב-dev ‏1,459 עברו ונכשלה 1 (החדשה).
  - הכותרות המוזרקות עולות רק מעל שורות h2–h6 (`sectionHeadingLinesAbove`), לא מעל h1. לכן שם הספר (h1) לא משתנה. בספר שהשורה הראשונה שלו היא h3 מתחת לכותרת מוזרקת, הרווח העליון שלה יורד ל-4 (הרווח התחתון שלה), לפי אותו כלל.
  - הכלל חל רק כשהכותרות באמת מוצגות מעל השורה: בשתי התצוגות הכותרות מצוירות בדיוק כשהרשימה של השורה אינה null, ורשימה כזו אף פעם לא ריקה (`buildSectionHeadings`).
  - מיזוג עם 72 ה-PR הפתוחים: אין התנגשות חדשה לעומת dev. גם המיזוג עם הענפים של #8494 ושל #8484 נקי.

<!-- SUITE -->
