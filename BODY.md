## מה היה שבור

בחומש, בתחילת פרשה, ציון העלייה "ראשון" הוצג רחוק מכותרת הפרשה שמעליו (למשל "פרשת ויחי" ומתחתיה, אחרי רווח, "ראשון"). המדווח ביקש שהכותרת תהיה צמודה ל"ראשון".

## הסיבה

הכותרות שנפתחות בשורה מוזרקות מעליה כבלוקי `<h3>`: כותרת הפרשה ואחריה ציון העלייה (`sectionHeadingsHtml` ב-`inline_section_markers.dart`). לשניהם יש `margin-bottom: 0`, אבל לציון העלייה נשאר ה-`margin-top` של `h3` (כ-em אחד: 16.7 פיקסלים בגודל טקסט 20), והוא שהרחיק את "ראשון" מכותרת הפרשה.
נשבר ב-bf63d12a6 (#7144), שהוסיף את ציון העליות עם `margin-bottom: 0` בלבד.

## התיקון

`margin-top: 0` לציון העלייה (`smart_text_css.dart`, שורה אחת).
ציון עלייה לבדו (שני, שלישי...) פותח את בלוק הכותרות של השורה, ושם אין מרווח עליון ממילא, ולכן הוא נשאר בדיוק במקומו. השינוי נראה רק כשציון העלייה בא אחרי כותרת פרשה.

Fixes #8226

## צילומים מהאפליקציה

האפליקציה האמיתית (בניית Linux profile על Xvfb, ‏1280x800, ממשק בעברית, ספרייה v44), בראשית בתחילת פרשת ויחי (מז, כח). למעלה לפני (dev), למטה אחרי:

![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8226-real/8226-compare.png)

| | לפני | אחרי |
|---|---|---|
| תחתית "פרשת ויחי" | 259.9 | 259.9 |
| ראש "ראשון" | 280.8 | 259.9 |
| רווח | 20.9 פיקסלים | 0 |

המסך המלא: [לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8226-real/8226-before.png), [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8226-real/8226-after.png).

## בדיקות

- `test/text_book/view/parasha_aliyah_gap_test.dart` (חדשה): הרווח בין "פרשת ויחי" ל"ראשון" — ב-dev ‏16.7 פיקסלים (נכשלת), בענף 0 (עוברת); ציון עלייה לבדו נשאר במקומו (עוברת בשניהם).
- 59 קבצי בדיקה (כולל החדשה) של smart_text ושל הכותרות המוזרקות (test/widgets/smart_text, inline_section_markers_test, torah_aliyot_headings_test, line_content_split_test, reader_selection_paragraphs_test ועוד): ענף 721 עוברות, 0 נכשלות; בסיס (dev 8e3de824c) 720 עוברות, 1 נכשלת (הבדיקה החדשה).
- `dart analyze` ו-`dart format` נקיים.

<!-- SUITE -->
