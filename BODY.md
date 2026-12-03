עדכון הענף מול dev:

- הוסר הקומיט 9c9cacbeb ‏(build(linux) / flutter_tests.yml) שנכנס לענף בטעות ואינו שייך ל-PR הזה — באמצעות revert, בלי שכתוב היסטוריה. ה-PR שוב אינו נוגע בקבצים תחת ‎.github/‎ ולא ב-linux/CMakeLists.txt.
- מוזג upstream/dev. קונפליקט יחיד ב-`selected_text_restore.dart`: נשמר הפרמטר `structuralMarkerPattern` שנוסף ב-dev, יחד עם תיוג ציוני ההערות של ה-PR. שאר שינויי ה-PR עברו את המיזוג ללא שינוי.
- בדיקה חדשה מ-dev ‏(`reader_selection_copy_service_test.dart`) הותאמה לשדה `notes` של `SelectionLine`.

## בדיקות
flutter test -j 1 על 185 קובצי בדיקה (בדיקות ה-PR וכל בדיקה שמייבאת קובץ שה-PR משנה):
- בענף: 2721 עברו, 1 נכשל.
- ב-dev (נקודת המיזוג 3251e1ca9): 2714 עברו, 0 נכשלו.
- הכישלון היחיד הוא `page_shape_super_commentary_wait_test` ("מפרש שמור שאינו ברשימה…"), בדיקה תלוית תזמון שנכשלת לסירוגין גם ב-dev: בהרצה חוזרת של הבדיקה לבדה עברה 3 מתוך 6 פעמים בענף ו-2 מתוך 6 ב-dev.
- בדיקות ה-PR נכשלות על dev (4 כשלים) ועוברות בענף.
- dart analyze ו-dart format נקיים על הקבצים שהשתנו; ui_lint זהה ל-dev.

<!-- SUITE -->
