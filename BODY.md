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

- כלל רחב יותר (אותו קומיט מוכן באתר ובאפליקציה, README בלבד): בספרייה v44, מול ייצוא ספריא שממנו נבנתה (`SefariaExport` 2026-12-17), הכלל הנוכחי שולח לספריא 255,490 קישורים, מהם 6,317 (2.5%) שלנו (שולחן ערוך -> "פרי מגדים אשל אברהם" שאנחנו מפצלים), ו-93.4% מקישורי ספריא לא מגיעים אליהם. כלל רחב, כל הסוגים חוץ מ-`LINKER`, `RELATED`, `FOOTNOTES`, `SOURCE` ולא מוכר, שולח 3,823,971: לכל היותר 101,252 (2.6%) שלנו, ומחמיץ 62,842 (1.7%). אוצריא מקבלת עותק בשני המקרים.
- הנמענים לקישור של ספריא: ספריא כנמען ראשי ואוצריא בעותק (בלי תא שמע, שמקבל עותק בדיווחי טקסט של ספריא). אם צריך גם את תא שמע – שורה אחת באתר.
- העותק לאוצריא הוא אותו מייל קריא לספריא, בלי ה-JSON המלא. ההקשר המלא נשמר בדיווח עצמו באתר (`ErrorReport.linkContext`) ובמסך הניהול.
- קישורים שהועברו לספר "אשל אברהם" שאנחנו מפצלים מפרי מגדים (`SefariaPeriMegadimSplit`) נשארו קישורים של ספריא, אבל מספרי השורות שלהם שלנו. אוצריא מקבלת עותק גם עליהם.

Refs #8507

## בדיקות

- חבילת החוזה `packages/otzaria_report_contract`: ענף 111 עוברות / dev 110 עוברות (הבדיקה החדשה).
- `test/reports/link_target_report_dialog_test.dart`: ענף 48/48; על dev עם קובץ הבדיקה של הענף 47 עוברות ו-1 נכשלת (ספר יעד מספריא מקבל `sourceFolder`).
- כל `test/reports` ו-`test/text_book/view/error_report_dialog_test.dart`, `flutter test -j 1`: ענף 234 עוברות, dev 231 עוברות, אין כשלים.
- `link_problem_report_test.dart`: מקרה הדוגמה החדש (payload ו-digest זהים לאתר), שדה ארוך מ-200 או לא מחרוזת נדחה, השדה על ספר המקור נדחה, דיווח בלי השדה מתקבל.
- `dart analyze` ו-`dart format` על הקבצים שנגעו נקיים; `dart tool/ui_lint_cli.dart` בלי הפרות חדשות.
- `git merge-tree` מול 38 ה-PR הפתוחים: אין התנגשות חדשה. אינו תלוי ב-#8507 (סגור, לא מוזג): השדה נוסף בתוך `showLinkTargetReportDialog`, כך שגם המסלולים ש-#8507 מוסיף מקבלים אותו; המיזוג נקי בשני הסדרים.

<!-- SUITE -->
