## פיצול קבצים ארוכים (split29d)

הקוד רק עבר ממקום למקום. אין שינוי התנהגות.

| קובץ | לפני | אחרי | קבצים חדשים |
|---|---|---|---|
| `lib/theme/app_fonts.dart` | 1632 | 1130 | `font_models.dart` (114), `sfnt_font_coverage.dart` (296), `system_font_family_accumulator.dart` (107) |
| `lib/tools/calendar/widgets/calendar_times_panel.dart` | 1387 | 757 | `calendar_time_entry.dart` (114), `zman_card.dart` (536) |

הטבלה המלאה, שורה לכל commit, נמצאת ב-TABLE.tsv.

### מה עבר לאן
- **font_models.dart**: מחלקות הנתונים של הגופנים (`FontCategory`, `FontInfo`, `SystemFontScanResult`, `SystemFontFamilyFaces`). `app_fonts.dart` מייצא אותן, כך שכל ה-imports הקיימים ממשיכים לעבוד.
- **sfnt_font_coverage.dart**: קריאת טבלאות SFNT. הקובץ בודק כיסוי של עברית, טעמים, רווח וסקריפטים, ומסווג serif / sans-serif. אלה פונקציות טהורות על בתים, בלי מצב משותף.
- **system_font_family_accumulator.dart**: צבירת ה-faces של משפחה בזמן הסריקה, ובחירת ה-face הרגיל והבולד.
- **calendar_time_entry.dart**: מודלי זמני הלוח והבנייה שלהם מהגדרת זמן. `calendar_times_panel.dart` מייצא אותם.
- **zman_card.dart**: כרטיס זמן בגריד, עם השורה המשותפת, הצבעים, המקטעים ופעולת ההתראה.

### שינויי שמות
שמות פרטיים שעברו לקובץ אחרי באותה תיקייה, ולכן נעשו ציבוריים:
- `_sfntSupportsHebrew`, `_sfntScripts`, `_sfntSupportsTaamim`, `_sfntMapsSpace`, `_sfntCoversAny`, `_sfntCategory` → אותם שמות בלי הקו התחתון. הן עברו ממתודות סטטיות של `AppFonts` לפונקציות ברמת הקובץ.
- `_FamilyAccumulator` → `SystemFontFamilyAccumulator`
- `_FontFaceInfo` → `SystemFontFaceStyle`
- `_faceKey` → `systemFontFaceKey`
- `_splitFaceKey` → `splitSystemFontFaceKey`
- `_pairedEntry` → `pairedCalendarTimeEntry` (גם בשתי הערות שמזכירות את השם)
- `_ZmanCard` → `ZmanCard` (נוסף `super.key`, כי כלל ה-lint `use_key_in_widget_constructors` חל על ווידג'ט ציבורי)
- `_ZmanRowLayout` → `ZmanRowLayout`
- `_runZmanAlertOp` → `runZmanAlertOp`

### מה לא פוצל ולמה
- `system_settings_tab.dart` ו-`shortcuts_settings_tab.dart` לא פוצלו, כי PR #3036 הפתוח נוגע בשניהם (נבדק שוב ב-29.12 ערב).
- `AppFonts` נשאר 1130 שורות. זו מחלקה אחת שכל המתודות בה חולקות את המטמונים הסטטיים הפרטיים שלה (`_systemFamiliesCache`, `_loadingSystemFonts` ועוד). פיצול נוסף היה דורש `part` בלי גבול אמיתי.
- `_MoladCard` (כ-70 שורות) נשאר בפאנל, שכבר בטווח היעד.

## בדיקות
- `split_check.py upstream/dev HEAD`: כל שורה ש-MISSING או ADDED היא אחת מאלה:
  - שינויי השמות שלמעלה;
  - הסרת `static` כשמתודה הפכה לפונקציה;
  - שלוש שבירות שורה של `dart format` (`encDirSize`, החתימה של `_isBoldSibling` ו-`) {`), בגלל שמות ארוכים יותר או הזחה קטנה יותר;
  - `as zmanim_helpers;` (ה-import כפול ב-zman_card.dart);
  - `super.key`.
- מספר ההפניות ב-lib ו-test, בלי שורות import, זהה לפני ואחרי: FontCategory 49, FontInfo 39, SystemFontScanResult 22, SystemFontFamilyFaces 29, debugSfntCategory 11, CalendarTimeEntry 24, CalendarTimeAlertOption 11, entryFromZmanDefinition 7, CalendarTimesPanel 12.
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי. `tool/ui_lint_cli.dart`: 0 הפרות חדשות, ו-baseline.json לא השתנה.
- כל הבדיקות שנוגעות בלוח או בגופנים (206 קבצים): בענף 4643 עברו, 24 דולגו, 1 נכשלה. ב-dev אותו הדבר בדיוק. הכישלון היחיד (`plugin_bridge_adapter_test`: "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים") נובע מריצה כ-root בסביבת הענן.
- האפליקציה האמיתית: בנייה של Linux (debug) תחת Xvfb עם ספריית v41. אותו תסריט רץ על dev ועל הענף: האפליקציה עלתה, סריקת גופני המערכת מצאה 13 גופנים עבריים, עם אותה קטגוריה (serif / sans-serif) ואותה תמיכה בטעמים לכל גופן; כלי לוח השנה נפתח עם 14 כרטיסי זמן; מסך ההגדרות נפתח. הלוגים של dev ושל הענף זהים, ואין FLUTTER ERROR באף אחד מהם.
- `import` חדש: כל קובץ חדש מייבא רק חלק מה-imports של הקובץ שממנו יצא, ולכן אין ספרייה חדשה בדרך של `main.dart`.
- כל `flutter test` של הפרויקט, ב-60 קבוצות לפי תיקיית `test/`, בענף ובבסיס שלו (26b643ca2) על אותה מכונה: בכל קבוצה אותם מספרים ואותם כשלים בדיוק. סה"כ 41,369 עברו, 362 דולגו, 22 נכשלו, בשני הצדדים. כל 22 הכשלים קיימים גם ב-dev ונובעים מסביבת הענן (ריצה כ-root, אין רשת לחלק מהשרתים); הרשימה המלאה של הקבוצות והחתימה (md5) של שמות הכשלים ב-TABLE-SUITE.tsv.

<!-- SUITE -->
