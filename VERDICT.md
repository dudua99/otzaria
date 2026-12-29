READY
ענף: refactor/split-c-2912 @ 2f4b3a4ab. אלה 6 קומיטים מעל upstream/dev ‏26b643ca2, קומיט לכל קובץ שהוצא. הקומיטים של 99-U9 מ-wip/fix-split29c הועברו ל-dev הנוכחי ב-cherry-pick בלי שינוי.
הקבצים: plugin_extended_validator.dart ירד מ-2262 ל-1042 שורות (4 קבצים חדשים), plugin_correction_session_service.dart מ-1424 ל-1315 (part ‏_Session), ו-plugin_tab_page.dart מ-1224 ל-1179 (plugin_tab_webview_config.dart). הפירוט ב-TABLE.tsv.
שינויי שמות (כולם ב-lib/plugins/services):
- ‏_stripCommentsForScan נקרא עכשיו PluginScriptCommentStripper.stripComments.
- ‏_withoutHtmlComments נקרא עכשיו PluginScriptCommentStripper.withoutHtmlComments.
- ‏_checkDesignCompliance נקרא עכשיו PluginDesignComplianceCheck.check.
- ‏_validateNetwork נקרא עכשיו PluginNetworkManifestValidation.validate.
- ‏_validateStartupContributions עבר מ-static לפונקציה פרטית בקובץ part, ו-17 חברים סטטיים נכתבים בו עם הקידומת PluginExtendedValidator. ‏(בתוך מחרוזות: ${...}).
הוכחה 1, ‏split_check: שמות ברמה העליונה 23→27, ‏gone 0. ‏MISSING code 37, וכולן שינויי השמות והקידומות שלמעלה ואותן שורות אחרי dart format. ‏ADDED: אותן שורות, ושורות import/part/export/show. הפלט המלא ב-split_check.txt.
הוכחה 2: ספירות ההפניות זהות לכל שם ציבורי, חוץ מ-+1 לשורת ה-show של כל export. ב-PluginExtendedValidator יש 27 הופעות נוספות, אלה הקידומות. גם הבדיקות שקוראות את המקור כטקסט וגם plugin_spec_generator (הקבועים נשארו בקובץ הוולידטור) עוברות.
הוכחה 3: ‏flutter analyze על כל הפרויקט נקי, dart format נקי, ו-ui_lint --check: 0 חדשות.
הוכחה 4: ‏flutter test מלא בענף (-j 4): 41,384 עברו, 349 דולגו, 20 נכשלו. ה-20 זהים בשמם לכישלונות של dev ‏26b643ca2 בהרצה המלאה של split29a (env_failures.txt שם, ובענף הזה branch_failures.txt): הרשאות root וכלי אריזה.
- הסייג: את dev המלא לא הרצתי על המכונה הזו. התחלתי, ועצרתי בגלל הזמן. הסכומים של split29a היו 41,367 עברו ו-334 דולגו, והם שונים מעט בגלל הסביבה. הענף לא משנה אף קובץ בדיקה.
- ‏test/plugins על אותה מכונה, בענף וב-dev: אותה תוצאה בדיוק, 5,257 עברו, 17 דולגו, 1 נכשלה (env).
הוכחה 5: אפליקציה אמיתית ב-Linux, ‏WPE 2.48.7, ‏Xvfb ו-Openbox. ‏installed_plugin_resource_probe_test נבנה ב-profile והורץ עם run_installed_plugin_linux.py. התרחיש מריץ app.main, מתקין תוספים מחנות 2.13 (עובר בוולידטור) ופותח טאבי PluginTabPage. התוצאה: status passed, ‏errors [], ‏0 שגיאות Flutter. גם build linux --debug של האפליקציה הצליח.
הוכחה 6: הקבצים החדשים מייבאים רק מה שהקבצים המקוריים כבר ייבאו. אין ייבוא חדש בנתיב של main.dart.
קונפליקטים: אין קונפליקט חדש מול אף אחד מ-65 ה-PRs הפתוחים. ל-#8345/#8346 לא נגעתי. #8342 נוגע גם הוא ב-.github/workflows/android_webview_startup_probe.yml (שורת paths סמוכה), והמיזוג נקי. כלל 7 מחייב את השורה הזו.
לא פוצלו: ‏_PluginTabPageState, נושא אחד. ‏3 הפונקציות שמסומנות @visibleForTesting, שהקובץ עצמו משתמש בהן. מחזור הכתיבה של שירות התיקונים, שקורא ל-notifyListeners.
נמצא בדרך: אין. אין הגדרה חדשה, ו-pubspec לא השתנה.
