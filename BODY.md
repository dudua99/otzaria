## מה השתנה
בקובץ `test/release/update_package_test.dart` חוזקה בדיקה אחת (נבדקו כל הבדיקות בקובץ; יתר הבדיקות נשארו כמות שהן).

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | b7a4b96 | `update_package_test.dart` — "ערך patch נושא hash ישן וחדש; ערך מלא נושא חדש בלבד" | `buildUpdatePackage` ב-`tool/release/generate_update_package.dart`, נקרא מתהליך ההפצה ומהבדיקות | `expect(patch['oldSha256'], isA<String>())` ו-`isA<String>()` על `newSha256` — כל מחרוזת עוברת, גם hash שגוי | "הלוך-ושוב…" באותו קובץ תופסת hash שגוי רק בהחלת חבילה מלאה | חוזקה: ה-hash מושווה ל-sha256 האמיתי של הקובץ הישן והחדש. מוטציה: שורה 290 ב-`generate_update_package.dart` `'oldSha256': 'a' * 64` — הבדיקה הישנה עוברת, החדשה נכשלת |

## בדיקות
- `test/release/update_package_test.dart`: 25 עוברות לפני ואחרי (אותו מספר בדיקות; zstd מותקן).
- `dart analyze` ו-`dart format` על הקובץ נקיים; ה-diff נוגע רק ב-`test/`.

<!-- SUITE -->
