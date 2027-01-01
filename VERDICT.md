READY
ענף refactor/split42 @ c7d073dfd. הבסיס: 67d89cdf4 = refactor/func44 @ 9bd3c5dee + מיזוג refactor/split41 @ 01c44dd3c (לפי jan01). חמישה commits של העברה בלבד, commit לכל קובץ חדש. אין PR.
קבצים: text_correction_editor.dart ‏973→366 (correction_text_diff 112, ‏correction_source_mapping 204, ‏correction_diff_view 315). ‏calendar_settings_panel.dart ‏911→634 (ics_subscription_dialog 88, ‏google_calendars_picker 202). פירוט ב-TABLE.tsv.
למה אלה: שני הקבצים הארוכים ביותר ב-lib שאף אחד מ-83 ה-PR הפתוחים לא נוגע בהם, וגם לא הערימה (func44 + split41) ולא commit פתוח שלנו. text_correction_editor היה תפוס עד עכשיו בגלל #8583 (נסגר, ועבודת הנגישות נעצרה). calendar_settings_panel היה תפוס בגלל ניקוי שכבר מוזג ל-dev (a492809c4). אין חפיפה עם func45 (קבצים אחרים).
לא נלקחו: seforim_repository ‏(split31a מחכה), ‏fluent_icon_resolver (נוצר אוטומטית), ‏plugin_webview_host (mixin אחד), ‏calendar_location (טבלת נתונים), ‏about_settings_tab (baseline), ‏error_reports_panel (rep8645), ‏tikkun_korim_bloc ו-user_content_repository (מחלקה אחת כל אחד), ‏line_paginator (כמו ב-split40). כל שאר הקבצים החופשיים קצרים מ-810 שורות.
part: אין. export show בקובץ הישן לכל שם ציבורי שעבר (11 שמות). אף קורא לא שונה.
שינויי שם (3): ‎_isPlainTextRange→isPlainSourceRange, ‏‎_IcsSubscriptionDialog→IcsSubscriptionDialog (ועם super.key, בגלל use_key_in_widget_constructors), ‏‎_pickGoogleCalendars→pickGoogleCalendars. כולם נשארים בתוך התיקייה, ולא מיוצאים מהקובץ הישן.
baseline.json לא השתנה: שתי ה-build עם רשומות (_TextCorrectionEditorState.build, ‏_CalendarSettingsTabState.build) נשארו בקובץ המקורי. docs מזכירים רק את text_correction_editor.dart עם הרשומה שלו, וזה נשאר נכון.
הוכחה 1, split_check ‏(67d89cdf4 מול HEAD): ‏NAMES 36→36. ‏gone = 3 השמות הישנים, ‏new = 3 החדשים. ‏MISSING code 14, כולן שורות שינוי השם. ‏ADDED code 22 = אותן 14 עם השם החדש + 8 שורות של רשימות export show. ‏MISSING imports 0.
הוכחה 2: ההפניות ל-33 שמות שעברו או נשארו (כולל הפרטיים: ‏_lcsDiff, ‏_renderCorrectionDiffHtml, ‏_targetTag, ‏_CalendarMultiSelectionDialog ועוד) זהות לפני ואחרי. לכל אחד מ-11 השמות המיוצאים יש +1, וזו השורה שלו ברשימת ה-show. אין בדיקה שקוראת את הקבצים כטקסט.
הוכחה 3: ‏flutter analyze על כל הפרויקט: No issues found. ‏dart format על 7 הקבצים: 0 שינויים. ‏ui_lint --check: 0 חדשות.
הוכחה 4: 130 קבצי בדיקה קשורים (-j 2, כ-root): ענף ‎+1737 -5, בסיס ‎+1737 -5. אותם 5 בשני הצדדים, וכולם קבצי עזר בלי main שנכנסו לרשימה בטעות, ולא בדיקות. ‏CI של ה-fork (Flutter Tests, workflow_dispatch): ענף 53115156746, בסיס 53115158919 (נדחף כ-tmp/split42-base). כל 18 ה-jobs עוברים בשני הצדדים, וה-shards זהים: ‏7734/19, ‏7769/44, ‏8253/11, ‏8410/82, ‏8553/47. בכל צד בדיקה לא יציבה אחת עברה בריצה החוזרת, בקבצים שלא נגעתי בהם: ענף library_index_life_test, בסיס plain_text_book_off_main_isolate_test.
הוכחה 5: ‏flutter build linux --debug הצליח (WPE SDK לפי SHOTS.md), וגם Build (Linux) ב-CI. האפליקציה רצה 80 שניות תחת Xvfb ‏(he_IL, בלי ספרייה) בלי FLUTTER ERROR.
הוכחה 6: אין ייבוא חדש כבד. הקבצים החדשים מייבאים רק מה שהקובץ הישן כבר ייבא.
התנגשויות: merge-tree מול 83 ה-PR הפתוחים (כולל 8702-8704 החדשים): 0 חדשות לעומת הבסיס. מול dev ‏1eb40eb62: נקי. ‏pubspec.lock לא השתנה.
נמצא בדרך: אין.
ענף הבסיס tmp/split42-base ‏(67d89cdf4) לא נמחק: ה-push של המחיקה נקטע כאן (unexpected disconnect), ו-DELETE דרך ה-API חסום (403). צריך למחוק אותו ידנית.
