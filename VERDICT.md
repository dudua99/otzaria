READY
ענף refactor/split39 @ f2f30c4893 (בסיס refactor/round-0101 @ d0074bfd3a, ולא dev, לפי jan01). חמישה commits של העברה בלבד, commit לכל קובץ חדש, וכל אחד עובר analyze בפני עצמו. אין PR.
קבצים: unclean_exit_detector.dart ‏817→604 (session_lock 65, ‏crash_candidate 79, ‏auto_crash_report_throttle 90). ‏legacy_word_properties.dart ‏836→680 (legacy_word_property_models 164). ‏otzaria_search_field.dart ‏814→734 (otzaria_search_action 85). פירוט ב-TABLE.tsv.
למה אלה: הקבצים מעל 800 שורות ב-round-0101 שאין עליהם PR פתוח (70 PRים נבדקו), ושלא נגעו בהם ה-12 שב-round-0101, ‏func41 או ענף שלנו שלא מוזג מאז 27.12 (commits שאינם merge). כל השאר: fluent_icon_resolver נוצר אוטומטית. ‏plugin_webview_host הוא mixin אחד, ‏adaptive_side_pane הוא ווידג'ט אחד, ו-calendar_location הוא טבלת נתונים (כמו ב-split38). ‏about_settings_tab: העיקר רשום ב-baseline. ‏error_reports_panel: ‏rep8645 מחכה למתחזק. tikkun_korim_bloc ו-user_content_repository: כל אחד מהם מחלקה אחת.
part: אין. שינויי שמות: אין. export show בקובץ הישן לכל שם שעבר. אף קורא לא השתנה.
ייבואים שהוסרו כי נשארו בלי שימוש: otzaria_report_contract (unclean_exit_detector), ‏fluentui_system_icons ו-settings_l10n_exports (otzaria_search_field).
הוכחה 1, split_check: ‏MISSING code 0. ‏ADDED code 3: אלה שלוש שורות השמות של ה-export show המפוצל בקובץ legacy_word_properties.dart. ‏26 שורות import/export. ‏NAMES 55→55, ‏gone [] new []. ‏RUNS: כל קובץ חדש הוא בלוק אחד.
הוכחה 2: ההפניות ב-lib/test/integration_test/tool: ‏diff לפני/אחרי לכל אחד מ-9 השמות הוא רק שורת ה-export החדשה. אף בדיקה לא קוראת את הקבצים כטקסט. ב-docs הנתיבים שמוזכרים (otzaria_search_field.dart, ‏minInputWidthTouchButtons) עדיין נכונים.
הוכחה 3: ‏dart analyze על lib ו-test: רק השגיאה שקיימת גם ב-dev, ‏daf_selection_actions_test.dart:275 pairs. ‏dart format נקי על 8 הקבצים. ‏ui_lint 0 חדשות. ‏baseline.json לא השתנה.
הוכחה 4: 56 קבצי הבדיקה שמייבאים את הקבצים, ‏-j 2: בענף ‎+1991, ובבסיס ‎+1991. ‏CI של ה-fork: ענף 53096376571 ובסיס 53096391096 זהים: 15 jobs עוברים, ו-3 נכשלים רק בגלל pairs.
הוכחה 5: ‏flutter build linux --debug הצליח. האפליקציה רצה 80 שניות תחת Xvfb ‏(he_IL) בלי FLUTTER ERROR. אין ספרייה במכונה. UncleanExitDetector וה-SessionLock רצים בעלייה.
הוכחה 6: אין ייבוא חדש כבד בנתיב של main.dart. הקבצים החדשים מייבאים רק מה שהקובץ הישן כבר ייבא.
התנגשויות: merge-tree מול 70 PRים פתוחים: 0 חדשות לעומת round-0101. מול dev ‏1c6c0fe91: נקי.
הערה: dart format ‏3.50.1 משנה את android_hang_monitor.dart ואת system_exit_evidence.dart שבבסיס. לא נגעתי בהם.
