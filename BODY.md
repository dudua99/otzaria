## מה התבקש

סעיף 4 ב-#6996 (Y-PLONI): "ליצור כפתור פסים מעל לספרייה/איתור/עיון, שיעלים את הסרגל, כמו ב-gmail. להגדיר שבמצב מסך מלא הוא יוסתר גם."
הבקשה מנמקת את השינוי בשני דברים: חיסכון במקום, וחיבור בין הסרגל לכפתורים שמעליו (היסטוריה/סימניות/שולחנות עבודה).

## מה יש היום (upstream/dev)

- בחלון רחב יש סרגל ניווט צדי (ספרייה/איתור/עיון/חיפוש/כלים…/הגדרות) ברוחב 74, או 52 בצפיפות קומפקטית, ולידו קו מפריד. אי אפשר להסתיר אותו.
- מעל הסרגל, בפינת שורת הכותרת, יש שלושה כפתורים: היסטוריה, סימניות והחלפת שולחן עבודה (`_buildActionButtons` ב-`custom_title_bar.dart`).
- במסך מלא (קריאה) הסרגל ושורת הכותרת כבר מוסתרים, ולכן את זה לא היה צריך לשנות.

## מה השתנה

- נוסף כפתור "פסים" (`line_horizontal_3`) בפינת שורת הכותרת, ישר מעל סרגל הניווט, כמו ב-Gmail. הוא יושב במשבצת ברוחב הסרגל (74, או 52 בצפיפות קומפקטית) וממורכז מעליו. שלושת הכפתורים הקיימים (היסטוריה/סימניות/שולחנות עבודה) נשארים בדיוק כמו קודם, מיד אחריו.
- לחיצה על הכפתור מסתירה את הסרגל, כולל הקו המפריד, והתוכן מתרחב. הכפתור נשאר באותו מקום, ולחיצה נוספת מחזירה את הסרגל.
- ה-tooltip והשם הנגיש: "הסתר את סרגל הניווט" / "הצג את סרגל הניווט". זה `AppIconButton` רגיל, ולכן אפשר להגיע אליו ב-Tab ולהפעיל אותו ב-Enter או ברווח.
- המצב נשמר בזיכרון לזמן ההפעלה בלבד. **אין הגדרה חדשה ואין מפתח שמור.** אחרי הפעלה מחדש הסרגל מוצג.
- הכפתור מוצג רק בחלון מחשב שיש בו סרגל צדי. בחלון צר עם סרגל תחתון אין שינוי. גם בטלפון לרוחב, שיש בו סרגל צדי, אין כפתור, כי שם הוא היה לוקח מקום משורת הכרטיסיות.
- במסך מלא שורת הכותרת כולה מוסתרת, ולכן גם הכפתור, כמו שהתבקש. ביציאה ממסך מלא הסרגל נשאר במצב שבו היה.
- הסיור המודרך מצביע על פריטי הסרגל. לכן כשהסיור מתחיל, סרגל מוסתר חוזר להיות מוצג, ונשאר מוצג גם אחרי הסיור. כך ה-tooltip תמיד מתאים למה שרואים.

**ברירת המחדל שמומשה** (העיצוב בידי Y-PLONI / Nathaniel-260): הכפתור בשורת הכותרת ולא בתוך הסרגל עצמו. כך יש לו מקום אחד קבוע בשני המצבים, והוא לא "קופץ" כשהסרגל נעלם. את רעיון ה"גלולה" הצפה לכל הגובה לא מימשתי. אפשר להוסיף אותו אחר כך אם תחליטו.

## צילומים מהאפליקציה

הצילומים מהאפליקציה האמיתית: בניית Linux על Xvfb, ספרייה v41, חלון 1536×864, ממשק בעברית. "לפני" = upstream/dev 2e0e32d56, "אחרי" = הענף הזה.

הפינה שהשתנתה (לפני | אחרי, סרגל מוצג | אחרי, סרגל מוסתר):

![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real2/corner_light_before_shown_hidden.png)
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real2/corner_dark_before_shown_hidden.png)

| | לפני | אחרי — סרגל מוצג | אחרי — סרגל מוסתר |
|---|---|---|---|
| עיון, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/before_light_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real2/after_light_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real2/after_light_hidden.png) |
| עיון, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/before_dark_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real2/after_dark_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real2/after_dark_hidden.png) |
| ספרייה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real/before_library_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real2/after_library_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v4-real2/after_library_hidden.png) |

בסביבת הצילום אין אינדקס חיפוש, ולכן מופיעה בפינה הודעת אינדוקס. אין לה קשר לשינוי.

## בדיקות

- ארבע בדיקות בקבוצה "כפתור הפסים של סרגל הניווט" ב-`test/navigation/small_screens/small_screens_chrome_navigation_test.dart`. הן רצות דרך `MainWindowScreen` האמיתי ומשתמשות ב-`_pumpWindow` הקיים:
  - הכפתור ממורכז מעל הסרגל, נגיש, מסתיר את הסרגל ומחזיר אותו. במסך מלא אין כפתור, וביציאה ממסך מלא הסרגל עדיין מוסתר.
  - סיור על סרגל מוסתר מחזיר את הסרגל, והוא נשאר מוצג אחרי הסיור.
  - בחלון מחשב צר (500×800) אין כפתור.
  - בטלפון לרוחב (640×360) אין כפתור.
  - על upstream/dev נכשלות 2 (הראשונה והשנייה) ועוברות 2. על הענף עוברות 4 מתוך 4.
  - הוכחה במוטציה: הסרת הסינון של סרגל צדי מכשילה את בדיקת החלון הצר. הסרת הסינון של חלון מחשב מכשילה את בדיקת הטלפון לרוחב. הסרת ה-listener של הסיור מכשילה את בדיקת הסיור.
- סוויטות קשורות: `test/navigation`, `test/settings/l10n`, `test/design_system`, `test/widgets/navigation`, `test/tour`, עם `flutter test -j 1`. בענף 3518 עברו ו-1 נכשלה. בגרסה הקודמת של הענף (3cedc5d51) אותו דבר: 3518 עברו ו-1 נכשלה. הכשלון זהה בשתיהן: `navigation_repository_test.dart`, "מסד שאינו קריא". הוא נובע מהרצה כ-root, שבה כל קובץ קריא.
<!-- SUITE -->
- `flutter analyze` על כל הפרויקט נקי, וגם `dart format --set-exit-if-changed`. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
- הענף מתמזג בלי התנגשות עם upstream/dev 2e78cbd90. מול 37 ה-PR הפתוחים אין התנגשות חדשה (`git merge-tree`).

Refs #6996
