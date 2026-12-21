## מה התבקש

סעיף 4 ב-#6996 (Y-PLONI): "ליצור כפתור פסים מעל לספרייה/איתור/עיון, שיעלים את הסרגל, כמו ב-gmail. להגדיר שבמצב מסך מלא הוא יוסתר גם."
הבקשה מנמקת את השינוי בשני דברים: חיסכון במקום, וחיבור בין הסרגל לכפתורים שמעליו (היסטוריה/סימניות/שולחנות עבודה).

## מה יש היום (upstream/dev)

- בחלון רחב יש סרגל ניווט צדי (ספרייה/איתור/עיון/חיפוש/כלים…/הגדרות) ברוחב 74, או 52 בצפיפות קומפקטית, ולידו קו מפריד. אי אפשר להסתיר אותו.
- מעל הסרגל, בפינת שורת הכותרת, יש שלושה כפתורים: היסטוריה, סימניות והחלפת שולחן עבודה (`_buildActionButtons` ב-`custom_title_bar.dart`).
- במסך מלא (קריאה) הסרגל ושורת הכותרת כבר מוסתרים, ולכן את זה לא היה צריך לשנות.

## מה השתנה

- נוסף כפתור בפינת שורת הכותרת, ישר מעל סרגל הניווט, כמו ב-Gmail. האייקון שלו הוא לוח בצד ימין שמראה את המצב (ראו "אייקון (21.12)" למטה). הוא יושב במשבצת ברוחב הסרגל (74, או 52 בצפיפות קומפקטית) וממורכז מעליו. שלושת הכפתורים הקיימים (היסטוריה/סימניות/שולחנות עבודה) נשארים בדיוק כמו קודם, מיד אחריו.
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

![](https://raw.githubusercontent.com/dudua99/otzaria/500594b58821ff92d519418a98be279f73971d45/corner_light_before_shown_hidden.png)
![](https://raw.githubusercontent.com/dudua99/otzaria/500594b58821ff92d519418a98be279f73971d45/corner_dark_before_shown_hidden.png)

| | לפני | אחרי — סרגל מוצג | אחרי — סרגל מוסתר |
|---|---|---|---|
| עיון, בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/f1c5e7f7cd0727b25db0de09319c52ade6bfebcd/before_light_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/500594b58821ff92d519418a98be279f73971d45/after_light_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/500594b58821ff92d519418a98be279f73971d45/after_light_hidden.png) |
| עיון, כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/f1c5e7f7cd0727b25db0de09319c52ade6bfebcd/before_dark_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/500594b58821ff92d519418a98be279f73971d45/after_dark_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/500594b58821ff92d519418a98be279f73971d45/after_dark_hidden.png) |
| ספרייה | ![](https://raw.githubusercontent.com/dudua99/otzaria/f1c5e7f7cd0727b25db0de09319c52ade6bfebcd/before_library_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/500594b58821ff92d519418a98be279f73971d45/after_library_shown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/500594b58821ff92d519418a98be279f73971d45/after_library_hidden.png) |

בסביבת הצילום אין אינדקס חיפוש, ולכן מופיעה בפינה הודעת אינדוקס. אין לה קשר לשינוי.

## אייקון (21.12)

בעקבות ההערה של @mmichaelush: שלושת הפסים לא היו ברורים ולא השתלבו. האייקון עכשיו הוא לוח בצד ימין, צד הסרגל ב-RTL, והוא מראה את המצב:
- סרגל מוצג: `panel_right_contract` (חץ לכיוון הלוח: "כווץ").
- סרגל מוסתר: `panel_right_expand` (חץ החוצה: "הרחב").

שני האייקונים מ-`fluentui_system_icons`, שכבר נמצא באפליקציה. אין חבילה חדשה. בקוד כתוב הגליף של LTR (`panel_left_contract_20_regular` / `panel_left_expand_20_regular`) בתוך `RtlIcon`, ונוספו ל-`RtlIcon` שני זוגות ההחלפה לגליף הימני. כך בממשק משמאל לימין הלוח יוצג בצד שמאל, איפה שהסרגל נמצא שם. הגודל 20 כי ל-`panel_right_expand` אין גרסת 24, והכפתור מצייר את האייקון ב-16 בכל מקרה. ה-tooltip לא השתנה.

צילומים מהאפליקציה האמיתית: בניית Linux על Xvfb, ספרייה v41, חלון 1280×800, ממשק בעברית. "לפני" = הענף ב-49b44b8a2 (שלושת הפסים), "אחרי" = 1b49d43f4. הפינה מוגדלת פי 2 (לפני | אחרי):

| | סרגל מוצג | סרגל מוסתר |
|---|---|---|
| בהיר | ![](https://raw.githubusercontent.com/dudua99/otzaria/96a50f96681d60690a7b1c0399e5d3cc974ffa1f/crop_light_rail_shown_before_after.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/96a50f96681d60690a7b1c0399e5d3cc974ffa1f/crop_light_rail_hidden_before_after.png) |
| כהה | ![](https://raw.githubusercontent.com/dudua99/otzaria/96a50f96681d60690a7b1c0399e5d3cc974ffa1f/crop_dark_rail_shown_before_after.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/96a50f96681d60690a7b1c0399e5d3cc974ffa1f/crop_dark_rail_hidden_before_after.png) |

החלון המלא, אחרי: [בהיר, מוצג](https://raw.githubusercontent.com/dudua99/otzaria/96a50f96681d60690a7b1c0399e5d3cc974ffa1f/after_light_rail_shown.png) · [בהיר, מוסתר](https://raw.githubusercontent.com/dudua99/otzaria/96a50f96681d60690a7b1c0399e5d3cc974ffa1f/after_light_rail_hidden.png) · [כהה, מוצג](https://raw.githubusercontent.com/dudua99/otzaria/96a50f96681d60690a7b1c0399e5d3cc974ffa1f/after_dark_rail_shown.png) · [כהה, מוסתר](https://raw.githubusercontent.com/dudua99/otzaria/96a50f96681d60690a7b1c0399e5d3cc974ffa1f/after_dark_rail_hidden.png)

## בדיקות

- ארבע בדיקות בקבוצה "כפתור הפסים של סרגל הניווט" ב-`test/navigation/small_screens/small_screens_chrome_navigation_test.dart`. הן רצות דרך `MainWindowScreen` האמיתי ומשתמשות ב-`_pumpWindow` הקיים:
  - הכפתור ממורכז מעל הסרגל, נגיש, מסתיר את הסרגל ומחזיר אותו. במסך מלא אין כפתור, וביציאה ממסך מלא הסרגל עדיין מוסתר.
  - סיור על סרגל מוסתר מחזיר את הסרגל, והוא נשאר מוצג אחרי הסיור.
  - בחלון מחשב צר (500×800) אין כפתור.
  - בטלפון לרוחב (640×360) אין כפתור.
  - על upstream/dev נכשלות 2 (הראשונה והשנייה) ועוברות 2. על הענף עוברות 4 מתוך 4.
- בדיקה חמישית באותה קבוצה (21.12): "האייקון הוא לוח ימני שמראה אם הסרגל מוצג". היא בודקת שבממשק RTL הכפתור מצייר `panel_right_contract_20_regular` כשהסרגל מוצג ו-`panel_right_expand_20_regular` אחרי הסתרה. ב-49b44b8a2 (שלושת הפסים) היא נכשלת, אחרי התיקון עוברת.
  - הוכחה במוטציה: הסרת הסינון של סרגל צדי מכשילה את בדיקת החלון הצר. הסרת הסינון של חלון מחשב מכשילה את בדיקת הטלפון לרוחב. הסרת ה-listener של הסיור מכשילה את בדיקת הסיור.
- סוויטות קשורות לשינוי האייקון (21.12, `flutter test -j 1`): `test/navigation/small_screens`, `custom_title_bar_test`, `chrome_direction_test`, `reading_tabs_side_panel_test`, `test/widgets/rtl_icon_test`, `nav_rail_item_test`, `responsive_action_bar_test`, `action_buttons_test`. בענף 371 עברו, 0 נכשלו. ב-49b44b8a2: 370 עברו, 0 נכשלו. ההפרש הוא הבדיקה החדשה.
- בדיקת QA בלתי תלויה (21.12, על 1b49d43f4): הבדיקה החדשה נכשלת ב-49b44b8a2 (8 עברו, 1 נכשלה) ועוברת בענף. כל הבדיקות שמייבאות את `custom_title_bar.dart`, `rtl_icon.dart` או `main_window_screen.dart` (39 קבצים, `flutter test -j 1`): בענף 824 עברו, 0 נכשלו, 140 דולגו. ב-49b44b8a2: 823 עברו, 0 נכשלו, 140 דולגו. ההפרש הוא הבדיקה החדשה.
- סוויטות קשורות: `test/navigation`, `test/settings/l10n`, `test/design_system`, `test/widgets/navigation`, `test/tour`, עם `flutter test -j 1`. בענף 3518 עברו ו-1 נכשלה. בגרסה הקודמת של הענף (3cedc5d51) אותו דבר: 3518 עברו ו-1 נכשלה. הכשלון זהה בשתיהן: `navigation_repository_test.dart`, "מסד שאינו קריא". הוא נובע מהרצה כ-root, שבה כל קובץ קריא.
<!-- SUITE -->
- `flutter analyze` על כל הפרויקט נקי, וגם `dart format --set-exit-if-changed`. (נבדק שוב 21.12 על 1b49d43f4: `flutter analyze` נקי, `dart format` על שלושת הקבצים ששונו נקי.) `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
- הענף מתמזג בלי התנגשות עם upstream/dev a1ec75174 (נבדק שוב 21.12). מול 37 ה-PR הפתוחים לא הייתה התנגשות חדשה (`git merge-tree`, בדיקה קודמת). השינוי של 21.12 נוגע רק בשורת האייקון בענף הזה ובארבע שורות במפת `RtlIcon`.

Refs #6996

ה-PR מטפל רק בסעיף 4 של #6996. שאר הסעיפים מטופלים ב-PR אחרים או ממתינים למידע מהמדווח.
