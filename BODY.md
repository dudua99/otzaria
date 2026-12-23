## מה היה שבור

בהגדרות של תוסף אפשר לכבות את ההרשאה "הוספת רכיבים לתוכנה". מהשם נראה שבלעדיה התוסף לא יוסיף לאוצריא שום רכיב. המדווח כיבה אותה בתוסף "דורות הנבואה", והתוסף המשיך להוסיף כפתור ופריט תפריט.

## הסיבה

ההרשאה `app.startup_contributions` חוסמת רק רכיבים שאוצריא מוסיפה כבר בפתיחת התוכנה, לפי המניפסט, עוד לפני שפתחו את התוסף. אחרי שפותחים את התוסף, הוא מוסיף כפתורים ופריטי תפריט דרך `reader.addToolbarItem` ו-`reader.addContextMenuItem`, ושם נבדקות רק ההרשאות `reader.toolbar` ו-`reader.context_menu`. כך בנוי ה-API. ההרשאה לא נעקפת, אבל השם וההסבר לא אמרו את זה.

## התיקון

שינוי נוסח בלבד, ב-`lib/plugins/models/plugin_permission_labels.dart`:

- שם: "רכיבים בפתיחת התוכנה" (במקום "הוספת רכיבים לתוכנה").
- הסבר: "כפתורים ופריטי תפריט שמופיעים עוד לפני שפתחת את התוסף. אחרי שפתחת אותו, זה תלוי בהרשאות לשורת העיון ולתפריט הטקסט" (113 תווים, במקום 234).

אין שינוי התנהגות, ואין הגדרה חדשה.

Fixes #8074

## צילומים מהאפליקציה

מהאפליקציה האמיתית: בניית Linux על Xvfb, ספרייה v41, ממשק בעברית, חלון 1280x900. תוסף לדוגמה שמבקש את `app.startup_contributions`, `reader.toolbar` ו-`reader.context_menu`. משמאל אחרי, מימין לפני.

מסך ההתקנה:

![](https://raw.githubusercontent.com/dudua99/otzaria/67ce3aa619e705b0b40a96e358ae41525195dc59/8074s_install_row_after_before.png)

רשימת ההרשאות של תוסף מותקן:

![](https://raw.githubusercontent.com/dudua99/otzaria/67ce3aa619e705b0b40a96e358ae41525195dc59/8074s_permissions_row_after_before.png)

השם נכנס בשורה אחת. השורה נמוכה יותר: 97 פיקסלים במקום 135, בשני המסכים.

מסכים מלאים: התקנה [לפני](https://raw.githubusercontent.com/dudua99/otzaria/67ce3aa619e705b0b40a96e358ae41525195dc59/before_install.png) · [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/67ce3aa619e705b0b40a96e358ae41525195dc59/after_install.png); הרשאות [לפני](https://raw.githubusercontent.com/dudua99/otzaria/67ce3aa619e705b0b40a96e358ae41525195dc59/before_permissions.png) · [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/67ce3aa619e705b0b40a96e358ae41525195dc59/after_permissions.png)

## בדיקות

- `plugin_permission_labels_test.dart`: השם החדש, ההסבר עד 120 תווים, ולכל אחת מ-`reader.addToolbarItem` ו-`reader.addContextMenuItem` ההרשאה שנבדקת בזמן ריצה (מקטלוג ה-API) אינה `app.startup_contributions`, השם שלה מכיל "שורת העיון" / "תפריט הטקסט", וההסבר מזכיר את המילים האלה. שתי בדיקות במסך ההתקנה עודכנו לשם החדש.
- על הקוד הקודם 5 בדיקות נכשלות, עם השינוי כולן עוברות.
- `flutter test test/plugins`: 5141 עברו, 17 דולגו, 1 נכשלה. הכישלון (`plugin_bridge_adapter_test.dart` "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים") קיים גם על dev ואינו קשור: הבדיקות רצו כ-root, שיכול לכתוב לקובץ המוגן.
- `dart analyze` ו-`dart format` נקיים על הקבצים ששונו. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
