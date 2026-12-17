## מה היה שבור
בצורת הדף, כשמצמצמים את חלונית "הגדרות תצוגת טורים", שורות ההגדרה נשברות אות-אות. הכותרות והתיאורים ("הדגש פרשנים קשורים", "החל את רוחב הטקסט") נדחסים לטור צר לצד המתג. גם בבורר התחום, התוויות "ספר זה" ו"שולחן עבודה זה" נשברות ונקטעות.

## הסיבה
- `SettingsSwitchTile` בלי פעולות נוספות מעביר `responsiveActions: false` (מ-f34b4057f). לכן `SettingsActionTile` בונה תמיד `ListTile` עם המתג בצד, בכל רוחב. בפאנל הצף, שמתכווץ עד 200 פיקסלים, נשארים לטקסט 12 פיקסלים בלבד.
- `SettingsSegmentedTile` במצב הצר מציב את הבורר ברוחב מלא, אבל שלוש האפשרויות נשארות בשורה אחת. ב-220 פיקסלים כל מקטע צר מהמילה שבתווית.

זה לא רגרסיה: כך זה היה מאז ששורות ההגדרה המשותפות הוכנסו לפאנל.

## התיקון
התיקון ברכיבים המשותפים ב-`lib/settings/widgets/settings_card.dart`, כך שכל מארח צר מרוויח ממנו:
- `SettingsActionTile.text` מקבל `columnBelowWidth`, כמו הבנאי הרגיל, והוא חל גם בלי מדידת טקסט. שורת מתג צרה מ-276 פיקסלים (אייקון, ריפוד, מתג, ולפחות 120 לטקסט) נערמת: הטקסט ברוחב מלא והמתג מתחתיו. מעל הרוחב הזה הפריסה לא השתנתה. בשורה עם `responsiveActions: false` ובלי `columnBelowWidth` (רשימת התוספים) אין `LayoutBuilder`, כמו קודם.
- `SettingsSegmentedTile` במצב הצר מפעיל את `twoRowsWhenClipped`, שכבר קיים ב-`AppSegmentedControl`. כשהתוויות לא נכנסות גם ברוחב מלא, האפשרויות עוברות לשתי שורות. הכותרת במצב הזה מקבלת עד שתי שורות גם בחלון רחב.

Closes #7664

## צילומים מהאפליקציה
בניית Linux אמיתית על Xvfb, ספרייה v41, ממשק בעברית, DPR 2. הספר בראשית בצורת הדף, וחלונית "הגדרות תצוגת טורים" פתוחה. בכל תמונה: לפני משמאל, אחרי מימין.

חלונית צרה (252, התוכן ברוחב 220), בהיר:
![חלונית צרה, בהיר: לפני משמאל, אחרי מימין](https://raw.githubusercontent.com/dudua99/otzaria/f20f4f4d8951e5479def57a02ee5d28564720364/panel_before_left_after_right_2_narrow_light.png)

חלונית צרה, כהה:
![חלונית צרה, כהה: לפני משמאל, אחרי מימין](https://raw.githubusercontent.com/dudua99/otzaria/f20f4f4d8951e5479def57a02ee5d28564720364/panel_before_left_after_right_3_narrow_dark.png)

רוחב ברירת המחדל (350): ללא שינוי. רק 29 פיקסלים שונים, בפס הגלילה בקצה החלונית:
![רוחב ברירת המחדל: לפני משמאל, אחרי מימין](https://raw.githubusercontent.com/dudua99/otzaria/f20f4f4d8951e5479def57a02ee5d28564720364/panel_before_left_after_right_1_default_light.png)

## בדיקות
- בדיקה חדשה `test/text_book/view/page_shape/page_shape_settings_panel_narrow_test.dart`. היא בונה את הפאנל בגופן אמיתי (Rubik) בחלון של מחשב, ברוחב תוכן 220, 260 ו-318. בכל שורות ההגדרה בודקים שאף מילה לא נשברת ואף טקסט לא נקטע. ב-318 המתגים נשארים לצד הטקסט, וברוחב צר יותר הם מתחתיו. על upstream/dev הבדיקה נכשלת ב-220 וב-260, ועוברת ב-318.
- `flutter test -j 1` על 176 קבצים: כל test/settings, כל test/text_book/view/page_shape, וכל בדיקה שמייבאת את settings_card, settings_widgets_exports או segmented_control.
  - בענף: 2061 עברו, 4 דולגו, 4 נכשלו.
  - על upstream/dev (e0293da15): 2060 עברו, 4 דולגו, 5 נכשלו.
  - בשני הצדדים נכשלות אותן שתי בדיקות הרשאות קבצים, שנכשלות כשמריצים כ-root (personal_books_import_service, orphan_library_service).
  - library_release_network_message ו-library_setup_dialog נכשלו בריצה המלאה תחת עומס (בבסיס בווריאנט אחר). כשמריצים אותן לבד הן עוברות בשני הצדדים: 52/52.
  - בבסיס נכשלות גם שתי הבדיקות החדשות.
- `dart analyze` ו-`dart format` נקיים, ו-`dart tool/ui_lint_cli.dart` בלי הפרות חדשות.

## להחלטת המתחזקים
שדות הבחירה של המפרשים והגופן בפאנל עדיין מקצרים את הערך ב"..." ברוחב 220, כמו כל שדה בחירה. התיקון הזה לא נוגע בהם.

<!-- SUITE -->
