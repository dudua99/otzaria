עדכון הענף מול dev:

- הוסר הקומיט 9c9cacbeb ‏(build(linux) / flutter_tests.yml) שנכנס לענף בטעות ואינו שייך ל-PR הזה — באמצעות revert, בלי שכתוב היסטוריה. ה-PR שוב אינו נוגע בקבצים תחת ‎.github/‎ ולא ב-linux/CMakeLists.txt.
- מוזג upstream/dev העדכני. קונפליקט יחיד ב-`selected_text_restore.dart`: נשמר הפרמטר `structuralMarkerPattern` שנוסף ב-dev, יחד עם תיוג ציוני ההערות של ה-PR.
- בדיקה חדשה מ-dev ‏(`reader_selection_copy_service_test.dart`) הותאמה לשדה `notes` של `SelectionLine`.

בדיקות (flutter test -j 1, כל קובצי הבדיקה המייבאים את הקבצים שה-PR משנה): בענף 2721 עברו / 3 נכשלו; ב-dev ‏2713 עברו / 3 נכשלו — אותם 3 כשלים בשניהם (שני קובצי עזר שאינם בדיקות, ו-page_shape_super_commentary_wait_test שנכשל גם ב-dev). dart analyze ו-dart format נקיים, ui_lint זהה ל-dev.
