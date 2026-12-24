## מה משתנה

ב-job של Analyze ב-`.github/workflows/flutter_tests.yml` נוסף אותו צעד מטמון של `.dart_tool/hooks_runner/shared` שכבר קיים ב-shards, עם אותו מפתח (`<os>-native-hooks-v1-<hash של pubspec.yaml ו-pubspec.lock>`).

ב-Analyze, ה-`dart run` הראשון (חילול אינדקס החיפוש) וה-`dart test` של בדיקות העיצוב מריצים את ה-build hooks. בלי מטמון הם בונים את כל הנכסים הנייטיביים מאפס בכל סבב. ה-shards כבר שומרים את המטמון הזה, ועכשיו Analyze משתמש בו.

החלפת `dart run` ב-`dart` לא חוסכת כלום: ה-`dart test` שבא אחריו בונה את ה-hooks בכל מקרה (נמדד: 54 שניות).

## מדידה

אלה הצעדים שתלויים ב-hooks: שלושת ה-`dart run` (אינדקס, תרגומים, מפרט התוספים) וה-`dart test` של בדיקות העיצוב.

| | בלי מטמון | עם מטמון |
|---|---|---|
| ראנר ubuntu-latest (חציון 3) | 98 שניות | 44.8 שניות |
| מקומי (חציון 3) | 77.5 שניות | 34 שניות |

כ-53 שניות ראנר בכל סבב, פחות זמן ההורדה של המטמון עצמו. בניסוי הראנר המטמון הועתק מהדיסק המקומי. המטמון שוקל כ-138MB אחרי דחיסה, ופריסתו המקומית לוקחת פחות משנייה. לכן החיסכון בפועל הוא כ-45–50 שניות.

בשני ה-jobs אותו מפתח, ולכן המטמון נשמר על ידי מי שמסיים ראשון. בדרך כלל זה Analyze. נבדק שאין לזה מחיר ל-shards: ה-`dart run` וה-`dart test` בונים את ה-hooks באותה תצורה בדיוק כמו `flutter test`, כלומר אותה תיקיית hash. גם `flutter test` שרץ על מטמון שנבנה רק בצעדים של Analyze לא בנה שום דבר מחדש: לא הייתה בנייה של cargo ולא נוספה תיקיית תצורה.

שורות ב-lib: 0. בקובץ ה-workflow: ‎+8.

`flutter_tests.yml` הוא קובץ אכיפה, ולכן ה-PR צריך תווית של מתחזק.

Refs #1692

## בדיקות
- `node --test .github/scripts/*.test.cjs`: ‏354/354.
- `python3 -m pytest tool/ci/`: ‏114 עברו.
- `dart test test/design_system/ci_enforcement_catalog_test.dart` עם ה-workflow החדש: ‏5/5.
<!-- SUITE -->
