מתחת לציטוט "זה הכותב ספרים ומשאילן לאחרים" בלשונית אודות הופיע ניצוץ (sparkle). הסמל הזה מזוהה היום עם כלי בינה מלאכותית, ואין לו קשר לתרומת ספרים. אותו ניצוץ הופיע גם בסיור המודרך. החלפתי אותו בסמל ניטרלי.

## מה השתנה

| מקום | לפני | אחרי |
|---|---|---|
| אודות — המפריד שמעל "זה הכותב ספרים ומשאילן לאחרים" | ניצוץ | ספר (`OtzariaIcons.book_24_regular`) |
| כרטיס הסיור המודרך (כל השלבים חוץ מהאחרון, שבו ✓) | ניצוץ | נורה (`FluentIcons.lightbulb_24_regular`) |
| הגדרות → מערכת → "סיור מודרך להכרת התוכנה" | ניצוץ | נורה — אותו סמל כמו בכרטיס הסיור |

- שני הסמלים כבר בשימוש באפליקציה: הספר ברבים מתפריטי הספר, והנורה ב"הצעה" שבדיווח מהתוכנה. אין נכס חדש.
- הגודל, הצבע והשקיפות לא השתנו.

@mmichaelush — אשמח לדעתך על בחירת הסמלים: ספר מתחת לציטוט על השאלת ספרים, ונורה (הדרכה/טיפ) לסיור.

## מה לא שונה, ולמה

- **"מה חדש בספרים"** (חלון הערות העדכון של הספרייה, והכפתור "מה חדש בגרסת הספרייה" בהגדרות המערכת): כאן הניצוץ מסמן "חדש", במשמעות הרגילה שלו. לא שיניתי, כדי לא להרחיב את ה-PR מעבר לדיווח. אם רוצים להחליף גם שם — שורה אחת בכל מקום.
- **הרשאת התוסף "חיפוש לפי משמעות"**: זה באמת חיפוש במודל, ולכן הסמל מתאים.
- דוגמת ה-manifest ב-`docs/plugin-sdk/API_REFERENCE.md` (`sparkle_24_regular`) היא שם סמל לדוגמה לתוסף.

## מקור

זו לא רגרסיה. הניצוץ במפריד הציטוט נכנס ב-ffcd769f2 (PR #322), ובסיור המודרך ב-9a9f357a3.

## צילומים מהאפליקציה

אפליקציית Linux אמיתית על Xvfb, ספריה v42, ממשק עברי, חלון 1280x800. בכל צילום משולב: למעלה **לפני** (upstream/dev 796a8aa69), למטה **אחרי**. בחיתוכים (מוגדלים פי 2): **לפני משמאל, אחרי מימין**.

- אודות — המפריד שמעל הציטוט: ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7730-real/crop_about.png) (מסך מלא: ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7730-real/cmp_about.png))
- הגדרות מערכת — "סיור מודרך להכרת התוכנה": ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7730-real/crop_system_tour.png) (מסך מלא: ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7730-real/cmp_system_tour.png))
- כרטיס הסיור המודרך: ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7730-real/crop_tour_card.png) (מסך מלא: ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7730-real/cmp_tour_card.png))
- כהה: ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7730-real/crop_about_dark.png) ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7730-real/crop_system_tour_dark.png) ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7730-real/crop_tour_card_dark.png)

נבדק מעץ הווידג'טים ומהשוואת פיקסלים, בבהיר ובכהה: בכל מסך השינוי הוא רק בתיבת הסמל. באודות, למשל, תיבת ההבדל 11x12 בדיוק במקום הסמל שבעץ. שאר המסך זהה לפיקסל.

Closes #7730

## בדיקות

**בדיקה חדשה:** `test/settings/tabs/about_tour_neutral_icons_test.dart` (2 בדיקות):
- לשונית אודות: ליד הציטוט אין ניצוץ, ויש סמל ספר.
- כרטיס הסיור המודרך (שלב שאינו האחרון): אין ניצוץ, ויש נורה.

שתיהן נכשלות על upstream/dev (796a8aa69, ושוב על 319b6c27a — נמצא ניצוץ) ועוברות בענף.

**סוויטה קשורה** (`flutter test -j 1 test/settings test/tour`):
- ענף: +1481 ~2 -2
- בסיס (upstream/dev 319b6c27a): +1479 ~2 -2

שתי הנכשלות זהות בענף ובבסיס: `personal_books_import_service_test` ("תיקיית יעד ללא הרשאת כתיבה") ו-`orphan_library_service_test` ("כשל בסריקת ענף"). שתיהן בודקות שגיאת הרשאות, ונכשלות כשמריצים כ-root בסביבת הבדיקה. ההפרש (+2) הוא בדיוק הבדיקות החדשות.

`dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי. `dart tool/ui_lint_cli.dart --check`: תקין (0 חדשות). מיזוג מול upstream/dev 319b6c27a: נקי. מול 62 ה-PR הפתוחים: אין התנגשות חדשה (18 PR שמתנגשים, מתנגשים כבר עם dev עצמו).

<!-- SUITE -->
