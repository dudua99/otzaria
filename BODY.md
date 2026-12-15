## מה השתנה

בתיקייה `test/update/signature/`: שלוש בדיקות כפולות הוסרו מ-2 קבצים ובטבלת מלכודות אחת נוסף מקרה (קלט שלא היה מכוסה במקום אחר). מספר הבדיקות 280 ← 277.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | `fae88eda5` | `test/update/signature/openpgp_regression_test.dart:399` — «an oversized armored input is refused before it is decoded» | `dearmor`/`dearmorAll` (`lib/update/signature/openpgp.dart:233,341`) — פענוח כל חתימה/מפתח בעדכון | `dearmor` רק מעביר ל-`dearmorAll`; קלט ענק נדחה בבדיקת `maxArmoredChars` (שורה 234) — אותו מסלול | `test/update/signature/openpgp_fuzz_test.dart:305` «size limits: input, lines, …» (`rejects(… maxArmoredChars+1, 'too large')`) | הוסרה. מוטציה: ביטול בדיקת האורך — הבדיקה הנותרת ב-fuzz נכשלת |
| 2 | `0b2e45959` | `test/update/signature/release_data_test.dart:82` — «refuses every trap» | `parseSums` (`lib/update/signature/release_data.dart:110`) — פענוח SHA256SUMS בכל אימות עדכון | הבדיקה הקרובה בקובץ השני כללה מקרה אחד שלא כאן: digest באורך 63 | — | אוחדה: נוסף המקרה `short digest`. מוטציה: `{64}` ← `{63,64}` ב-`_sumsLine` — נכשל רק המקרה החדש |
| 3 | `f95dbe9dc` | `test/update/signature/release_verification_test.dart:328` — «rejects malformed lines, path tricks and duplicates» | `parseSums` | כל קלט כלול ב«refuses every trap» (והטענה שם חזקה יותר: `malformed`); המקרה היחיד שלא נכלל הועבר בקומיט 2 | `release_data_test.dart:82` | הוסרה. מוטציה ב-`_sumsLine` נתפסת על ידי release_data_test |
| 4 | `f95dbe9dc` | `test/update/signature/release_verification_test.dart:394` — «OpenPgpException is not swallowed into a pass» | `normalizeFingerprint` (`openpgp.dart:1648`) | רק `normalizeFingerprint('nope')` זורק — כלול ברשימת הקלטים הפסולים של הבדיקה המקבילה | `test/update/signature/openpgp_test.dart:96` «normalizeFingerprint accepts the common spellings and nothing else» | הוסרה. מוטציה: ביטול בדיקת ה-regexp — הבדיקה הנותרת נכשלת. הוסר import שנשאר ללא שימוש |

## בדיקות

- בסיס (dev ‏`8e7cad385`) מול הענף — הרצת כל התיקייה: 280 עברו ← 277 עברו. (‎-3 = שלוש הבדיקות שהוסרו; המקרה שנוסף נמצא בתוך בדיקה קיימת).
- כיסוי (`flutter test --coverage` על התיקייה, בסיס מול ענף): אף שורת קוד ב-`lib/` שהייתה מכוסה בבסיס לא איבדה כיסוי. 
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקבצים ששונו: נקי.
- `git diff --stat upstream/dev...HEAD`: רק קבצים תחת `test/`; אף קובץ שנמצא בהצעות משיכה פתוחות לא נגע; תגיות issue בבדיקות שהוסרו — אין.
- בדיקת QA בלתי תלויה (dev ‏`1b20b6096`, Flutter 3.50.1, Linux): התיקייה כולה — בסיס 279 עברו, 1 נכשלה ← ענף 276 עברו, 1 נכשלה. ההפרש (‎-3) הוא שלוש הבדיקות שהוסרו; הכישלון היחיד זהה בשניהם ותלוי סביבה (`openpgp_matrix_test` «live gpg…»).
- מוטציות חוזרו בבדיקת ה-QA, והבדיקות הנותרות תפסו כל אחת: (1) ביטול בדיקת `maxArmoredChars` ב-`dearmorAll` — `openpgp_fuzz_test` «size limits…» נכשלת; (2) `{64}` ← `{63,64}` ב-`_sumsLine` — `release_data_test` «refuses every trap» נכשלת (המקרה `short digest`); (3) ביטול בדיקת ה-regexp ב-`normalizeFingerprint` — `openpgp_test` «normalizeFingerprint accepts the common spellings and nothing else» נכשלת.
- כיסוי בענף: `openpgp.dart` ו-`release_data.dart` מכוסים (626 ו-230 שורות); שום קובץ `lib/` אחר לא איבד שורה. השורות שהבדיקות שהוסרו הריצו מוכחות כמכוסות על ידי הבדיקות הנותרות דרך שלוש המוטציות.

<!-- SUITE -->
