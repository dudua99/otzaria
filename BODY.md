## מה השתנה

ארגון קוד בלבד (func38): שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות עם שם שאומר מה הן עושות. העברה בלבד, באותו סדר, בלי שינוי התנהגות. commit אחד לכל מתודה, וכל commit עומד לבדו.

| קובץ | מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|---|
| lib/plugins/services/plugin_installer_service.dart | PluginInstallerService._finalizeInstall | 137 | 78 | ‏_checkPermissionDecisions, ‏_newInstalledPlugin, ‏_savePluginRecord, ‏_deleteReplacedRelease |
| lib/update/signature/release_data.dart | crossCheckLegacyManifest | 128 | 70 | ‏_legacyManifestComponents, ‏_checkSplitAsset |
| lib/tools/tikkun_korim/export/tikkun_pdf_writer.dart | TikkunVectorPdfWriter._writePage | 143 | 58 | ‏_writeTextOp |

- בהתקנת תוסף: ה-try/finally, הדגל installCommitted ומאגר האמון נשארו במתודה הראשית, כך שהניקוי אחרי כשל לא השתנה.
- בבדיקת מניפסט הגרסה: הפונקציה המקומית expect עוברת כפרמטר ל-_checkSplitAsset, ולכן המונה checked נספר באותו מקום ובאותו סדר, ואותן הודעות שגיאה.
- בכתיבת דף של תיקון קוראים: ציור מילה אחת עבר ל-_writeTextOp, באותה צורה כמו _writeWordSpace הסמוכה. הלולאה, הביטול והרווח בין המילים נשארו במקום.

כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם.

אין issue. מתאים ל-PR המאוחד של ארגון הקוד.

## בדיקות

- split_check ‏(upstream/dev מול הענף): ‏MISSING code 3, כולן מוסברות: `final plugin = InstalledPlugin(` הפך ל-`return InstalledPlugin(`, ושתי שורות של oldInstallDir שאוחדו לשורה אחת ב-dart format (ההזחה קטנה). שמות ברמת הקובץ 46 → 48, אף שם לא נעלם.
- בדיקת אפיון זמנית (לא נכנסה לענף) לכתיבת ה-PDF: דף עם חיתוך, Artifact, שיקוף, הטיה, מתיחה, צבע, הדגשה סינתטית וקו תחתון. זרמי התוכן זהים בייט-בייט ב-dev וב-ענף (5,785 בייטים).
- בדיקות קשורות (test/update, test/tools/tikkun_korim, test/plugins/services ו-13 קבצי בדיקה נוספים שמייבאים את הקבצים), ‏`flutter test -j 2`:
  - ענף: ‏+3989 ~19 -1
  - dev: ‏+3989 ~19 -1
  - הכשל זהה בשני הצדדים: verified_artifact_test, "a 0700 directory that cannot be written is not private" (הריצה היא כ-root).
- ‏`flutter analyze` על כל הפרויקט: נקי. ‏`dart format` על שלושת הקבצים: 0 שינויים. ‏ui_lint ‏--check: 0 חדשות, ו-baseline.json לא השתנה.
- קונפליקטים: merge-tree מול dev נקי. מול 77 ה-PR הפתוחים אין אף קונפליקט חדש. אף PR פתוח ואף ענף refactor/perf שלנו לא נוגע בשלושת הקבצים.

### בדיקה בלתי תלויה (QA)
- קראתי כל commit שורה אחרי שורה: העברה בלבד, באותו סדר. הארגומנטים שעוברים למתודות החדשות הם קריאות של ערכים קיימים בלבד, כך שסדר החישוב לא השתנה. ‏`_checkPermissionDecisions` נשארה בתוך ה-try. ‏`expectedPermissions` הוא `Map<String, bool>` עם ברירת מחדל `const {}`, כמו קודם.
- split_check מחדש: אותו פלט (MISSING code 3, כולן מוסברות; שמות 46 → 48, אף שם לא נעלם).
- בדיקת PDF משלי (לא נכנסה לענף): שני מסמכים (בלי איחוד קנה מידה ועם איחוד), שמונה מילים שמפעילות כל אחת מהאפשרויות ושילוב של כולן יחד (הדגשה + הטיה + קו תחתון + שיקוף + מתיחה + חיתוך + Artifact), צבע וקו. 13 הזרמים (25,320 בייטים אחרי פריסה) זהים ב-dev וב-ענף. ההבדל היחיד בקובץ הוא ה-/ID האקראי של המסמך.
- כל commit לבדו: `dart analyze` על הקבצים שלו נקי.
- בדיקות קשורות (416 קבצים: כל מה שמייבא את lib/plugins/services, ‏lib/tools/tikkun_korim ו-lib/update), ‏`flutter test -j 2`: **ענף ‏+9510 ~35 -10, ‏ca66bd5a2 ‏+9510 ~35 -10**, אותם כשלים בשני הצדדים: 6 קבצי עזר שאינם בדיקות, release_packaging (אין pwsh במכונה), ו-plugin_bridge_adapter / verified_artifact (הרצה כ-root).
- ‏`flutter analyze` על כל הפרויקט נקי; ‏ui_lint ‏--check: 0 חדשות; baseline.json, ‏pubspec.yaml ו-pubspec.lock ללא שינוי.
- מיזוג עם dev ‏23f98fdfd נקי, ו-dev לא נגע בשלושת הקבצים. מול 73 ה-PR הפתוחים (כולל #8680–#8682 החדשים) אין קונפליקט חדש.

<!-- SUITE -->
