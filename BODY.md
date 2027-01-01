## split39 — פיצול שלושה קבצים ארוכים (העברה בלבד)

חלק מה-PR המשותף של הפיצולים (בסיס: refactor/round-0101 @ d0074bfd3a). הקוד הועבר כמו שהוא. אין שינוי בהתנהגות. Refs #1692

| קובץ מקורי | לפני | אחרי | קובץ חדש | שורות | מה עבר |
|---|---|---|---|---|---|
| lib/app_report/services/unclean_exit_detector.dart | 817 | 604 | session_lock.dart | 65 | SessionLock: תוכן קובץ הנעילה session.lock |
| | | | crash_candidate.dart | 79 | CrashIncidentKind, CrashCandidate: קריסה או תקיעה שמציעים לדווח עליה |
| | | | auto_crash_report_throttle.dart | 90 | AutoCrashReportThrottle: מגבלת הדיווחים האוטומטיים |
| lib/utils/file/legacy_word_properties.dart | 836 | 680 | legacy_word_property_models.dart | 164 | שלוש מחלקות הנתונים של מאפייני Word בינארי |
| lib/widgets/text/otzaria_search_field.dart | 814 | 734 | otzaria_search_action.dart | 85 | OtzariaSearchAction, OtzariaSearchClearButton |

- כל הקבצים החדשים הם קבצים רגילים עם ייבואים משלהם: אין part, ואין שם פרטי שהפך לגלוי.
- הקובץ הישן מייצא (`export ... show`) את השמות שעברו, ולכן אף קורא לא השתנה.
- ייבואים שנשארו בלי שימוש בקובץ הישן הוסרו: otzaria_report_contract מ-unclean_exit_detector.dart, ו-fluentui_system_icons ו-settings_l10n_exports מ-otzaria_search_field.dart.
- קוד שרשום ב-tool/ui_lint/baseline.json לא זז, והקובץ לא השתנה.

לא פוצלו: about_settings_tab.dart (הווידג'טים העיקריים שלו רשומים ב-baseline), error_reports_panel.dart (rep8645 מחכה לתשובת מתחזק על קוד העריכה שבו).

## בדיקות
- split_check.py round-0101..split39: ‏MISSING code 0, ‏NAMES 55→55 (לא נעלם שם ולא נוסף שם). כל קובץ חדש הוא בלוק רצוף אחד מהקובץ הישן.
- מספר ההפניות לכל שם שעבר, ב-lib/test/integration_test/tool: זהה, חוץ משורת ה-export החדשה.
- dart analyze: נקי, חוץ מהשגיאה שקיימת גם ב-dev (test/tzurat_hadaf/daf_selection_actions_test.dart:275, ‏DafBookLayout.pairs). כל commit עובר analyze גם לבדו. dart format נקי. ui_lint: 0 חדשות.
- 56 קבצי הבדיקה שמייבאים את הקבצים: בענף ‎+1991, ובבסיס ‎+1991. הכל עובר בשניהם.
- CI של ה-fork (workflow_dispatch): הענף 53096376571 והבסיס round-0101 ‏53096391096: בשניהם 15 jobs עוברים ואותם 3 נכשלים (Analyze, ‏Test shard 1/5, ‏CI result), כולם בגלל DafBookLayout.pairs. ב-shard 1 בשניהם: 7732 עוברות, 1 נכשלת, 44 מדולגות.
- flutter build linux --debug הצליח. האפליקציה רצה 80 שניות תחת Xvfb בלי FLUTTER ERROR, כולל זיהוי היציאה הלא נקייה, שרץ בעלייה.
- QA בלתי תלוי: split_check חוזר עם אותה תוצאה (‏MISSING code 0, ‏ADDED code 3 = שמות ה-export show, ‏NAMES 55→55). כל אחד מ-9 השמות שעברו: מספר ההפניות ב-lib/test/integration_test/tool גדל ב-1 בדיוק (שורת ה-export). אין גישה לשם פרטי מעבר לגבול קובץ.
- 56 קבצי הבדיקה שנוגעים בקבצים ובשמות, כמשתמש רגיל (לא root), ‎-j 3: בענף ‎+1978, ובבסיס ‎+1978. הכל עובר בשניהם.
<!-- SUITE -->
