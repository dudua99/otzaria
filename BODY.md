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

<!-- SUITE -->
