READY
QA בלתי תלוי ל-6810f. לא נדחפו קומיטים. הענף fix/6798-locate-new-tab-ci נשאר בראש e261c1568, קומיט אחד מעל הראש של YMP112. וידאתי מחדש מול github.com/YMP112/otzaria שהראש שלו עדיין 54845c5b5.
כותרת ה-PR: בדיקות: המימוש המדומה של openTab מקבל את reuseOnlyAtSameLocation (#6810). ה-PR מיועד לענף fix/6798-locate-new-tab של YMP112, לא ל-dev.
- הכשל שוחזר: flutter analyze על כל הריפו (הפקודה של flutter_tests.yml:239) מחזיר invalid_override אחד ב-plugin_bridge_adapter_test.dart:226 כשהשורה מוסרת. עם השורה: No issues found.
- התיקון נכון ומינימלי: הפרמטר נוסף באותו מיקום ועם אותה ברירת מחדל כמו ב-BookOpenCoordinator.openTab. המימוש המדומה לא צריך לרשום אותו, כי הבדיקות שלו בודקות רק את tab ואת navigateToPositionIfReused. אין עוד מימושים שדורסים את openTab.
- בדיקות (‎-j 1, plugin_bridge_adapter_test + tabs_bloc_test + find_ref_open_result_test + test/navigation): בענף 1117 עברו, 1 דולגה, 2 נכשלו. ב-upstream/dev ‏80df44ceb: ‏1200 עברו, 1 דולגה, 2 נכשלו.
  שתי הנכשלות זהות בשניהם ונובעות מהרצה כ-root (navigation_repository_test, "מסד שאינו קריא"; plugin_bridge_adapter_test, "כשל באמצע הכתיבה"). ההבדל במספרים נובע מבסיס ישן יותר (5bebde072).
- פורמט: ה-CI של הריפו הראשי לא מריץ dart format על lib ו-test, רק על חבילת otzaria_context_menu. השורה שנוספה מעוצבת.
- merge-tree מול upstream/dev נקי.
- אין הגדרה חדשה. אין שינוי חזותי.
