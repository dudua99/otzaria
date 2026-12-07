READY
תיקון CI ל-#6810 של YMP112: הוספתי את reuseOnlyAtSameLocation למימוש המדומה של openTab בבדיקה. השינוי הוא שורה אחת בקובץ בדיקה.
ענף: fix/6798-locate-new-tab-ci, ראש e261c1568, מעל הראש של YMP112 ‏54845c5b5 (אומת: זה הראש העדכני, אין קומיטים חדשים).
כותרת ה-PR: בדיקות: המימוש המדומה של openTab מקבל את reuseOnlyAtSameLocation (#6810)
ה-PR מיועד לענף של YMP112 ‏(fix/6798-locate-new-tab), לא ל-dev. לא נגעתי בענף שלו.
flutter analyze (Flutter 3.50.1, כמו ב-CI): לפני — שגיאת invalid_override אחת (‎plugin_bridge_adapter_test.dart:226); אחרי — No issues found.
בדיקות (‎-j 1, ענף מול upstream/dev 1453f4f57): navigation+tabs_bloc+find_ref ‏819/1 מול 900/1; utils ‏2613/0 מול 2616/0; plugins/bridge ‏1048/1 מול 1050/1; שאר plugins ‏3837/0 מול 3838/0.
2 הנכשלות זהות בענף וב-dev ונובעות מהרצה כ-root (הרשאות קובץ). ההבדלים במספרים נובעים מבסיס ישן יותר (5bebde072).
dart format: הקובץ כבר לא היה מעוצב לפי dart format של 3.50.1 ב-dev (שני ביטויי showWarningDialog). לא שיניתי את זה, כדי לשמור על שורה אחת בלבד.
התנגשויות: merge-tree מול upstream/dev נקי, ואין התנגשות חדשה מול אף PR פתוח.
אין שינוי חזותי.
