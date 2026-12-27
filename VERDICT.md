READY
QA עצמאי של ה-rebase של PR #8079 (rb8079): ענף feat/link-report-no-target-7976, ראש 9f7531b22 על upstream/dev e34af2750. לא נדחפו קומיטים חדשים, כי לא נמצא מה לתקן.
כותרת PR (ללא שינוי): תיקון issue #7976 — דיווח על קישור: זה לא קישור / קישור לא נכון / הגדרת היעד הנכון. Refs #7976 (סעיף 3 בלבד, כמו קודם).
תוכן זהה: git range-diff של 5 הקומיטים מול הגרסה שלפני ה-rebase (feat/link-report-problem-field-7976s @ bdd9cb1b4, אותם 5 קומיטים; את 7bef47e73 עצמו אי אפשר היה להביא) — קומיטים 1, 3 ו-4 זהים; ב-2 וב-5 השתנו רק שורות ההקשר של dev (הנוסח החדש של linkTargetRequired מ-7c68ca45b, #8279). שני הצדדים נשמרו ב-report_messages.dart וב-settings_en.arb.
קטלוג: dart run tool/generate_settings_l10n.dart -> "Catalog up-to-date (2117 entries)", בלי diff.
בדיקות (Flutter 3.50.1, Linux), רשימת reporting_qa.yml המלאה (32 נתיבים): ענף +1179 ~10, 0 נכשלו; dev ‏+1168 ~10, 0 נכשלו. שני קובצי הבדיקה החדשים שהועתקו ל-dev נכשלים בקומפילציה (wrongTarget / notALink / linkProblem אינם קיימים).
packages/otzaria_report_contract: ‏dart test ‏+110 עברו; dart analyze --fatal-infos נקי. flutter analyze על קובצי lib ששונו: נקי. dart format על 12 קובצי dart ששונו: 0 שינויים.
merge-tree מול dev: נקי (dev הוא אב של הענף). מול 56 ה-PRs הפתוחים: 10 נוגעים באותם קבצים (arb/catalog). רק #3036 מתנגש עם #8079 ולא עם dev, ורק ב-settings_catalogs.g.dart (רשומות שכנות בקובץ שנוצר בכלי). אותה התנגשות הייתה גם לפני ה-rebase (bdd9cb1b4), כלומר היא לא חדשה. מי שימוזג שני יריץ את הכלי מחדש.
pubspec.yaml / pubspec.lock לא שונו.
הערה ל-BODY: גוף ה-PR ב-GitHub מתחיל כעת בשורה "run-ci,ממתין" (כנראה תוויות שנכתבו לגוף בטעות). ב-BODY.md כאן היא הוסרה, ונוספה שורה אחת בסעיף "בדיקות" עם המספרים אחרי ה-rebase, וגם <!-- SUITE -->. שאר הגוף לא השתנה.
בדיקה חזותית: אין צורך. ה-rebase לא שינה קוד UI, והצילומים הקיימים עדיין נכונים.
