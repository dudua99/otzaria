## פיצול קובצי התוספים (סבב split29c)

שלושה קבצים ארוכים בתיקיית `lib/plugins` חולקו לפי נושאים. **רק העברה של קוד, בלי שינוי לוגיקה.**

| קובץ | שורות לפני → אחרי | מה עבר ממנו |
|---|---|---|
| `services/plugin_extended_validator.dart` | 2,262 → 1,042 | ארבעה קבצים, בטבלה הבאה |
| `services/plugin_correction_session_service.dart` | 1,424 → 1,315 | המחלקה הפרטית `_Session` |
| `view/plugin_tab_page.dart` | 1,224 → 1,179 | הגדרות ה-WebView של טאב תוסף |

| קובץ חדש | שורות | מה יש בו |
|---|---|---|
| `services/plugin_script_comment_stripper.dart` | 271 | `PluginScriptCommentStripper`: הסרת הערות JS ו-HTML מקוד התוסף לפני סריקת הקריאות ל-API |
| `services/plugin_design_compliance_check.dart` | 276 | `PluginDesignComplianceCheck`: בדיקת תאימות העיצוב של קובצי HTML ו-CSS, וגם `DesignComplianceReport` ו-`_CssChunk` |
| `services/plugin_startup_contributions_validation.dart` | 579 | קובץ `part`: הבדיקה של `contributes.startup`, פונקציה פרטית אחת |
| `services/plugin_network_manifest_validation.dart` | 134 | `PluginNetworkManifestValidation`: הבדיקה של הצהרות הרשת במניפסט |
| `services/plugin_correction_session.dart` | 112 | קובץ `part`: `_Session`, בלי שינוי באף שורה |
| `view/plugin_tab_webview_config.dart` | 54 | `buildPluginTabWebViewSettings`, `pluginTabWebViewGestureRecognizers` |

- נתיבי הייבוא הציבוריים לא השתנו. `plugin_extended_validator.dart` מייצא את `DesignComplianceReport`, ו-`plugin_tab_page.dart` מייצא את שתי הפונקציות שעברו. לא נגעתי באף קורא.
- שינויי שמות, כולם בתוך `lib/plugins/services`:
  - `_stripCommentsForScan` נקרא עכשיו `PluginScriptCommentStripper.stripComments`.
  - `_withoutHtmlComments` נקרא עכשיו `PluginScriptCommentStripper.withoutHtmlComments`.
  - `_checkDesignCompliance` נקרא עכשיו `PluginDesignComplianceCheck.check`.
  - `_validateNetwork` נקרא עכשיו `PluginNetworkManifestValidation.validate`.
  - `_validateStartupContributions` עבר מ-static במחלקה לפונקציה פרטית בקובץ ה-part.
  - בקובץ ה-part, 17 חברים סטטיים של המחלקה נכתבים עם הקידומת `PluginExtendedValidator.`. בתוך מחרוזות הם נכתבים `${PluginExtendedValidator._x}`.
  - `PluginExtendedValidator.stripCommentsForScan` הציבורי נשאר במקומו, וקורא למחלקה החדשה.
- נשאר בלי פיצול:
  - `_PluginTabPageState` (כ-980 שורות): זה State אחד עם mixin, נושא אחד.
  - שלוש הפונקציות של `plugin_tab_page.dart` שמסומנות `@visibleForTesting`: הקובץ עצמו משתמש בהן, ומעבר לקובץ אחר היה מסומן `invalid_use_of_visible_for_testing_member`.
  - מחלקת השירות של התיקונים: מחזור הכתיבה קורא ל-`notifyListeners` (protected), ואי אפשר להעביר אותו ל-extension בלי עטיפה.
- ב-`.github/workflows/android_webview_startup_probe.yml` נוסף הקובץ החדש `plugin_tab_webview_config.dart` לרשימת ה-`paths`.

## בדיקות
- `split_check.py upstream/dev HEAD`: שמות ברמה העליונה 23 → 27, אף שם לא נעלם. ארבעת השמות החדשים הם שלוש המחלקות החדשות והפונקציה הפרטית. 37 שורות MISSING code, וכולן שינויי השמות והקידומות שלמעלה, ואותן שורות אחרי dart format.
- ספירת השמות הציבוריים שעברו, ב-lib, ‏test, ‏tool ו-integration_test, בלי שורות import/export: זהה, חוץ מ-+1 לשורת ה-`show` של כל export. ב-`PluginExtendedValidator` יש 27 הופעות נוספות, ואלה הקידומות בקובץ ה-part.
- `flutter analyze` על כל הפרויקט נקי. `dart format` נקי. ‏`ui_lint --check`: 0 הפרות חדשות. ה-baseline לא מזכיר את הקבצים האלה.
- `tool/plugins/plugin_spec_generator.dart` קורא את הקבועים מתוך `plugin_extended_validator.dart`, וכולם נשארו בו. `plugin_spec_freshness_test` עובר, וגם הבדיקות שקוראות את `plugin_tab_page.dart` כטקסט.
- `flutter test` מלא בענף (-j 4): 41,384 עברו, 349 דולגו, 20 נכשלו. אלה בדיוק 20 הכישלונות של dev ‏26b643ca2 ברשימה של split29a: בדיקות הרשאות שנכשלות כי המכונה רצה כ-root, ובדיקות כלי אריזה. `test/plugins` על אותה מכונה: בענף וב-dev אותה תוצאה, 5,257 עברו, 17 דולגו ונכשלה אחת (אותה בדיקת הרשאות).
- הפעלה אמיתית ב-Linux (WPE ‏2.48.7, ‏Xvfb ו-Openbox): `integration_test/installed_plugin_resource_probe_test.dart` נבנה ב-profile והורץ עם `tool/perf_probe/run_installed_plugin_linux.py`. התרחיש מריץ את `app.main` האמיתי, מתקין תוספים מחנות 2.13 המקובעת, ובזה עובר בוולידטור, ופותח טאבים של תוספים ב-`PluginTabPage`. התוצאה: `status: passed`, ‏`errors: []`, ‏`contractErrors: []`, ‏0 שגיאות Flutter. גם בניית debug של האפליקציה עצמה הצליחה.

<!-- SUITE -->
