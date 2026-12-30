## מה ביקשו

המתחזק ב-PR #8507: דיווח על קישור שייך לספריא צריך להגיע לספריא, "באפליקציה ובאתר". היום כל דיווח מסוג `link_target` הולך לאוצריא בלבד, גם כשהקישור הוא של ספריא.

## למה אי אפשר להכריע לפי "הספר מספריא"

בדקתי בקוד המחולל של Otzaria/SeforimLibrary (`ecc36f15a`, `generator/sefariasqlite`) מי כותב כל סוג קישור. בטבלת `link` אין עמודת מקור, והמחולל כותב גם הוא קישורים בין שני ספרי ספריא:

- `LINKER` – המקשר שלנו (1,070,045 קישורים בין שני ספרי ספריא בספרייה v44).
- `COMMENTARY` – קישורי פירוש נגזרים שספריא לא שולחת (`SefariaDerivedCommentaryLinks`), פלפולא חריפתא–רא"ש (`SefariaPilpulaChariftaRoshLinks`), תיקונים מאושרים (`SefariaLinkSourceCorrections`, `SefariaMaharshaTosafotCorrections`).
- `REFERENCE` – הפניות מתוך הטקסט שאנחנו מפענחים (`insertSefariaRefLinks`), ושורות פירוש שאנחנו מסווגים מחדש.
- `RELATED` – טור/שולחן ערוך (`SefariaParallelCodeLinks`) וסעיפים מקבילים (`insertParallelSectionLinks`).
- `OTHER` – שורות פירוש שאנחנו מורידים לדרגת הפניה (`resolveDirectionalConnectionTypesForMeta`).
- `TARGUM`, `MIDRASH` – הסקה מהסכימה ומיון מחדש של `DIBUR_HAMATCHIL`/`PARSHANUT`.
- `FOOTNOTES` – ההערות שלנו (`GenerateHavroutaLinks`).
- `SOURCE` – לא נשמר במסד: מראה של קישור הפוך, וסוגו האמיתי לא ידוע.

לעומתם, הסוגים `EIN_MISHPAT`, `MESORAT_HASHAS`, `QUOTATION`, `MISHNAH_IN_TALMUD`, `SUPER_COMMENTARY`, `SIFREI_MITZVOT`, `ESSAY`, `ALLUSION`, `LITURGY`, `ELUCIDATION`, `EXPLICATION`, `LAW`, `SUMMARY` נכתבים רק מתוך עמודת הסוג בייצוא של ספריא (`mapCsvConnectionType`). שום קוד שלנו לא מייצר אותם, והתיקונים שלנו חלים רק על שורות `COMMENTARY` או בלי סוג. גם קישורי האוצריא הידניים בין שני ספרי ספריא מדולגים (`otzariasqlite/Generator.kt`: `if (sourceIsSefaria && targetBook.id in sefariaBookIds) continue`).

**הכלל:** קישור שייך לספריא רק אם זה לא קישור חסר, שני הספרים בספרייה הרשמית (`o`), ספק הטקסט של שניהם ספריא, והסוג ברשימה השנייה. בכל ספק – אוצריא. אוצריא תמיד מקבלת עותק.

## מה משתנה באפליקציה

הדיווח כבר נושא את `connectionType` ואת ה-namespace של שני הספרים, ואת ספק הטקסט של המקור (`source_folder`). חסר היה ספק הטקסט של ספר היעד.

- `lib/text_book/view/error_report_dialog.dart`: `resolveLinkTargetSourceFolder` קורא את שם המקור של ספר היעד מהמסד, רק לספר רשמי שהמזהה שלו עדיין מצביע על אותו שם, ומוסיף אותו ל-`link_context.targetBook.sourceFolder`. ספר אישי, מסד מצורף, PDF בלי רשומה, מזהה שמצביע על ספר אחר, שם ארוך מ-200 או כשל בקריאה: השדה לא נשלח.
- `packages/otzaria_report_contract`: `targetBook.sourceFolder` רשות, מחרוזת עד 200. דיווחים בלי השדה (לקוחות ישנים, דיווחים שכבר בתור, טיוטות שמורות) מתקבלים ונשלחים כמו קודם, וה-digest שלהם לא משתנה. README מעודכן.
- דוגמת החוזה המשותפת `link_problem_reports_schema2.json` קיבלה מקרה חדש `wrong_target_sefaria_link`; המקרים הקיימים לא השתנו בבייט. הקובץ זהה בבייט לקובץ באתר.
- `connectionType` הוא הסוג הגולמי של המסד: `_linkFromRow` ב-`database_library_provider.dart` מעביר את `connectionTypeName` כמות שהוא; רק קישור הפוך מגיע כ-`SOURCE`, והוא נשאר אצל אוצריא.
- דיווח על קישור חסר אין בו סוג ואין בו ספר יעד, ולכן תמיד נשאר אצל אוצריא.

## סדר המיזוג

**קודם האתר** (Otzaria/Otzaria_Website, מקבל דיווחים עם השדה ובלעדיו), **ואחר כך האפליקציה.** שרת ישן דוחה `targetBook` עם מפתח לא מוכר (`invalid_link_book`), ולכן גרסת אפליקציה עם השינוי לפני האתר תשאיר דיווחים על קישורי ספרים רשמיים בתור.

## להחלטת המתחזקים

- הנמענים לקישור של ספריא: ספריא כנמען ראשי ואוצריא בעותק (בלי תא שמע, שמקבל עותק בדיווחי טקסט של ספריא). אם צריך גם את תא שמע – שורה אחת באתר.
- העותק לאוצריא הוא אותו מייל קריא לספריא, בלי ה-JSON המלא. ההקשר המלא נשמר בדיווח עצמו באתר (`ErrorReport.linkContext`) ובמסך הניהול.
- קישורים שהועברו לספר "אשל אברהם" שאנחנו מפצלים מפרי מגדים (`SefariaPeriMegadimSplit`) נשארו קישורים של ספריא, אבל מספרי השורות שלהם שלנו. אוצריא מקבלת עותק גם עליהם.

Refs #8507

## בדיקות

- חבילת החוזה `packages/otzaria_report_contract`: ענף 111 עוברות / dev 110 עוברות (הבדיקה החדשה).
- `test/reports/link_target_report_dialog_test.dart` – שלוש בדיקות חדשות: ספר יעד מספריא מקבל `sourceFolder`; מזהה שמצביע על ספר אחר – בלי שדה; ספר יעד אישי – בלי שדה. הראשונה נכשלת על dev.
- `link_problem_report_test.dart` – מקרה הדוגמה החדש (payload ו-digest זהים לאתר), שדה ארוך מ-200 או לא מחרוזת נדחה, השדה על ספר המקור נדחה, דיווח בלי השדה מתקבל. נכשלות על dev.
- כל הבדיקות שמייבאות את `error_report_dialog.dart` או את חבילת החוזה, וכל `test/reports` (79 קבצים), `flutter test -j 1`: ענף 1,938 עוברות, 35 מדולגות, 3 נכשלות; dev 1,935 / 35 / 3. אותן 3 בשניהם: שני קובצי עזר בלי `main` (`app_report_test_fakes.dart`, `link_target_report_fixture.dart`) ובדיקת הרשאות קובץ ב-`plugin_bridge_adapter_test.dart` שנכשלת כשרצים כ-root. `link_target_report_dialog_test.dart` בראש הענף: 48/48.
- `dart analyze` ו-`dart format` על הקבצים שנגעתי בהם נקיים; `dart tool/ui_lint_cli.dart` בלי הפרות חדשות.
- `git merge-tree` מול 44 ה-PR הפתוחים: אין התנגשות חדשה.

<!-- SUITE -->
