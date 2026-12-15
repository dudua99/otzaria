## החלטה פתוחה

ב-#7049 המדווח ביקש להעביר את "שפת ההגדרות" מלשונית "מראה" ללשונית "מערכת". palmoni5 הציע להרחיב בהמשך את התרגום לחלקים נוספים של התוכנה, ותייג את Nathaniel-260. Nathaniel-260 תייג את palmoni5 ואת Y-PLONI. לא התקבלה החלטה. ה-PR הזה מממש את מה שהמדווח ביקש: הכרטיס עובר כמו שהוא לראש לשונית "מערכת". הנימוק הוא ששפת הממשק היא הגדרה כללית של התוכנה ולא חלק מהמראה. החלופה היא להשאיר את הכרטיס ב"מראה" ולסגור את ה-issue. ההרחבה של palmoni5 (תרגום חלקים נוספים) לא נכללת כאן. PR טיוטה, לאישור Nathaniel-260 / palmoni5.

## מה השתנה

- הכרטיס "שפת ההגדרות" (בורר: אוטומטי / עברית / English) הוסר מראש לשונית "מראה" ועבר לראש לשונית "מערכת", לפני "גרסאות".
- רשומת החיפוש בהגדרות עברה איתו: `system.language.settings_language`, בכרטיס `system.language`, בלשונית מערכת. כשמחפשים "שפה" או "language" מגיעים ללשונית מערכת.
- אותו מפתח הגדרה ואותה התנהגות. **אין הגדרה חדשה.** אין מחרוזת חדשה, כי הקטלוג האנגלי כבר מכיל את כל המחרוזות.
- הקוד: `design_settings_tab.dart` (הכרטיס ורשומת החיפוש הוסרו, וגם import שכבר לא היה בשימוש) ו-`system_settings_tab.dart` (הכרטיס ורשומת החיפוש נוספו). ה-diff של lib הוא 46+/46-.

Refs #7049

## צילומים מהאפליקציה

בניית Linux אמיתית של האפליקציה על Xvfb, עם ספריית v41, ממשק בעברית, ערכה בהירה, DPR 1 וחלון 1280x800. לפני = upstream/dev 24756171f. אחרי = הענף 9fe6f20fd (הקומיט שאחריו משנה רק בדיקות). בתמונות המשולבות: משמאל אחרי, מימין לפני.

לשונית "מראה". לפני: "שפת ההגדרות" ראשון. אחרי: הלשונית מתחילה ב"ערכת נושא":
![](https://raw.githubusercontent.com/dudua99/otzaria/89df3bd01e6fda8b31941dadd002c773317194d9/compare_design.png)

לשונית "מערכת". אחרי: "שפת ההגדרות" ראשון, ומתחתיו "גרסאות" כמו קודם:
![](https://raw.githubusercontent.com/dudua99/otzaria/89df3bd01e6fda8b31941dadd002c773317194d9/compare_system.png)

## בדיקות

- בדיקה חדשה `test/settings/settings_language_system_tab_test.dart` (2 מקרים): רשומת החיפוש של "שפת ההגדרות" מפנה ללשונית מערכת, והכרטיס נמצא ב-`SystemSettingsTab` ולא ב-`DesignSettingsTab`. על upstream/dev: 2 נכשלים. על הענף: 2/2 עוברים.
- `test/settings/l10n/settings_screen_language_test.dart`: ארבע בדיקות של הבורר עוברות עכשיו ללשונית "מערכת" לפני שהן בודקות אותו. הבדיקה מספקת `LibraryBloc` ו-`TourCubit`, ש"מערכת" צריכה.
- `flutter test -j 1` על test/settings, test/tour וכל קובץ בדיקה נוסף שמזכיר את לשוניות מראה/מערכת או את בורר השפה (small_screens_bottom_bar, reader_back_history_menu, reader_mishnah_progress, mishnah_tracking_screen, external_uri_router, flutter_markdown_plus_compatibility, settings_plugins_responsive): בענף **1968 עברו, 2 דולגו, 2 נכשלו**; בבסיס (upstream/dev 24756171f) **1966 עברו, 2 דולגו, 2 נכשלו**. ההפרש = 2 הבדיקות החדשות. שני הכשלונות זהים בענף ובבסיס: `personal_books_import_service_test` "תיקיית יעד ללא הרשאת כתיבה" ו-`orphan_library_service_test` "כשל בסריקת ענף" — שתיהן מצפות לשגיאת הרשאה, והסביבה רצה כ-root. אין קשר לשינוי.
- הבדיקה החדשה על upstream/dev העדכני (04dd3bb51): 2 נכשלות (`SettingsTab.design` במקום `system`; הכרטיס לא נמצא במערכת).
<!-- SUITE -->
- `flutter analyze` על כל הפרויקט נקי. `dart format --set-exit-if-changed` נקי. `dart tool/ui_lint_cli.dart` זהה לבסיס.
