## מה היה
בהתקנה חדשה עמודת הטקסט בספר נפרשת על כל רוחב המסך. כשהמסך רחב, שורה ארוכה כזו לא נוחה לקריאה. אפשר לשנות את זה בהגדרות ("רוחב הטקסט"), אבל הרבה משתמשים לא יודעים שזה קיים (#7101).
palmoni5 הציע להקטין מעט, ו-Nathaniel-260 השיב "אני חושב שכדאי".

## שורש
ברירת המחדל נקבעה ב-c228dccb7 ("רוחב הטקסט: מפתח הגדרה חדש"). בהפעלה הראשונה `_writeDefaultsToStorage` כותב למפתח `key-text-column-width` את הערך `0.0`, כלומר רוחב מלא.

## התיקון
- בהתקנה חדשה נכתבים 30 ס"מ (`SettingsRepository.defaultTextColumnWidth = 30 * 96 / 2.54`). זו אותה יחידה כמו עצירות הסליידר (96 DPI), ולכן בהגדרות מוצג בדיוק "30 ס"מ". ההתנהגות הקיימת של רוחב יעד נשמרת: כשאין מקום (חלון צר, חלונית פתוחה), הטקסט עדיין מצטמצם.
- משתמש קיים לא מושפע. הערך שלו כבר שמור בהגדרות, וגם מפתח חסר נקרא כמו קודם כרוחב מלא. לא רצינו לשנות פתאום את המסך למי שכבר רגיל אליו.
- אין הגדרה חדשה. רק ברירת המחדל של ההגדרה הקיימת השתנתה.

**לשיקול המתחזקים:** הערך 30 ס"מ הוא הבחירה שלי. בשרשור הוחלט רק "להקטין מעט", בלי מספר. בטווח של הסליידר (10–40 ס"מ, ואחריו "מלא") 30 ס"מ הוא הקטנה מתונה: בערך 1134 פיקסלים לוגיים. שינוי לערך אחר הוא שינוי של קבוע אחד. אם רוצים להחיל את ברירת המחדל גם על משתמשים קיימים שלא שינו את ההגדרה, זה שינוי נפרד (גם ה-defaultValue בקריאה), ולא עשיתי אותו.

Closes #7101

## בדיקות
- בדיקה שנכשלת לפני התיקון ועוברת אחריו: `test/settings/settings_repository_test.dart` › "loadSettings initializes defaults when fontFamily is null". היא מוודאת שבהתקנה ראשונה נכתבים `30 * 96 / 2.54` למפתח רוחב הטקסט, ולא `0.0`.
- הסליידר מציג רוחב שמור בס"מ שלמים. זה כבר מכוסה ב-`test/settings/text_width_slider_test.dart`.
- `flutter test -j 1 test/settings test/app_scope test/plugins/services/plugin_settings_access_policy_test.dart test/text_book/view/combined_view/combined_view_text_margins_test.dart`:
  - בענף: ‏1456 עברו, 2 דולגו, 2 נכשלו.
  - ב-upstream/dev ‏6f0668b34: ‏1456 עברו, 2 דולגו, 2 נכשלו.
  - אותן 2 נכשלות בשניהם, ולא קשורות לשינוי: `orphan_library_service_test` ו-`personal_books_import_service_test`. אלה בדיקות "אין הרשאת כתיבה", והן נכשלות כשמריצים כ-root.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.

<!-- SUITE -->

## צילומים מהאפליקציה

אפליקציה אמיתית, בניית Linux על Xvfb, ספרייה v41, חלון 1920x1080. התקנה נקייה: פרופיל חדש בכל אחד משני השלבים.
- **לפני:** upstream/dev ‏6f0668b34.
- **אחרי:** הענף ‏8eabed88d.

**לפני / אחרי: מסילת ישרים** (ספר בלי מפרשים פתוחים; לפני למעלה, אחרי למטה, מוקטן ל-50%):
- לפני: הטקסט פרוש על כל הרוחב, בערך 1786 פיקסלים.
- אחרי: עמודה של 1130 פיקסלים (30 ס"מ = 1134), ממורכזת.

![מסילת ישרים לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7101-real/compare_book_plain.png)

**הגדרות › כתב › "רוחב הטקסט"** (לפני למעלה, אחרי למטה): "מלא" לעומת "30 ס"מ".

![רוחב הטקסט בהגדרות לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7101-real/compare_settings.png)

צילומים מלאים:
- מסילת ישרים: [לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7101-real/before_book_plain.png), [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7101-real/after_book_plain.png)
- משנה ברורה, שנפתחת עם חלונית מפרש, כך שגם לפני העמודה צרה מ-30 ס"מ, וההבדל קטן: [לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7101-real/before_book.png), [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7101-real/after_book.png)
- הגדרות: [לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7101-real/before_settings.png), [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7101-real/after_settings.png)
