## מה נכשל

ב-#6810 נוסף הפרמטר `bool reuseOnlyAtSameLocation = false` ל-`BookOpenCoordinator.openTab`
(`lib/utils/navigation/book_open_coordinator.dart`), אבל המימוש המדומה `_RecordingReaderCoordinator.openTab`
ב-`test/plugins/bridge/plugin_bridge_adapter_test.dart` לא עודכן. לכן שלב Analyze ב-CI נכשל:

```
error • '_RecordingReaderCoordinator.openTab' (...) isn't a valid override of 'BookOpenCoordinator.openTab'
(... bool reuseOnlyAtSameLocation}) • test/plugins/bridge/plugin_bridge_adapter_test.dart:226:8 • invalid_override
```

## התיקון

שורה אחת: `bool reuseOnlyAtSameLocation = false,` ברשימת הפרמטרים של המימוש המדומה, באותו מקום כמו בחתימה האמיתית.
שאר המימושים של `BookOpenCoordinator` בבדיקות הם `Mock`/`Fake` (`implements`) ואינם דורסים את `openTab`, ולכן אין צורך לגעת בהם.
הקוד של ה-PR לא השתנה.

## בדיקות

- `flutter analyze` (הפקודה של שלב Analyze ב-CI), Flutter 3.50.1: לפני — שגיאה אחת (`invalid_override`); אחרי — `No issues found!`.
- `git merge-tree --write-tree upstream/dev HEAD`: ללא התנגשויות. אין התנגשות חדשה מול ה-PR-ים הפתוחים.
- `flutter test -j 1` על הענף (מעל 54845c5b5) מול upstream/dev (1453f4f57):

| קבוצה | ענף | upstream/dev |
|---|---|---|
| tabs_bloc_test + find_ref_open_result_test + test/navigation | 819 עברו, 1 נכשלה | 900 עברו, 1 נכשלה |
| test/utils | 2613 עברו, 46 דולגו | 2616 עברו, 46 דולגו |
| test/plugins/bridge (כולל plugin_bridge_adapter_test) | 1048 עברו, 1 דולגה, 1 נכשלה | 1050 עברו, 1 דולגה, 1 נכשלה |
| שאר test/plugins | 3837 עברו, 16 דולגו | 3838 עברו, 16 דולגו |

שתי הנכשלות זהות בענף וב-dev ונובעות מהרצה כ-root בסביבת הבדיקה (הרשאות קובץ): `navigation_repository_test` ("מסד שאינו קריא נחשב ספרייה ריקה") ו-`plugin_bridge_adapter_test` ("כשל באמצע הכתיבה אינו פוגע בקובץ הקיים"). ההבדלים במספרים נובעים מכך שהענף מבוסס על 5bebde072 ו-dev התקדם מאז.

בדיקה חוזרת (QA): הראש של YMP112 עדיין 54845c5b5. ‏`flutter analyze` על כל הריפו: בלי השורה יש שגיאה אחת (`invalid_override`), ועם השורה `No issues found!`. בקבוצה plugin_bridge_adapter_test + tabs_bloc_test + find_ref_open_result_test + test/navigation: בענף 1117 עברו, 1 דולגה, 2 נכשלו. ב-upstream/dev ‏80df44ceb: ‏1200 עברו, 1 דולגה, 2 נכשלו. אלה אותן שתי הנכשלות (הרצה כ-root).

<!-- SUITE -->
