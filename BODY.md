## split40 — פיצול שלושה קבצים ארוכים (העברה בלבד)

חלק מה-PR המשותף של הפיצולים. בסיס: refactor/split-round-0101 @ b81219b95, ועליו מוזגו split39 (f2f30c489) ו-func42 (e65c3d60a). הקוד הועבר כמו שהוא. אין שינוי בהתנהגות. Refs #1692

| קובץ מקורי | לפני | אחרי | קובץ חדש | שורות | מה עבר |
|---|---|---|---|---|---|
| lib/tools/tikkun_korim/export/tikkun_pdf_exporter.dart | 806 | 510 | tikkun_export_options.dart | 107 | אפשרויות הייצוא: מצב העימוד, הטורים, ההיקף ו-TikkunExportOptions |
| | | | tikkun_export_column_selection.dart | 174 | בחירת הטורים והשורות לייצוא (טור, טווח, פרשה, חומש, טווח פסוקים) ותחום בוררי הפסוקים |
| | | | tikkun_export_pagination.dart | 48 | TikkunLineRange ו-paginateTikkunLines: חלוקת השורות לדפים במצב רצף |
| lib/core/diagnostics/developer_diagnostics.dart | 830 | 653 | diagnostics_launch_mode.dart | 31 | איך ביקשו את מצב המפתחים בהפעלה: הדגל, משתני הסביבה ו-parseDiagnosticsLaunchMode |
| | | | frame_stats.dart | 173 | סטטיסטיקת הפריימים: FrameSample, ‏EstimateRefreshWindow, ‏estimateRefreshDelta, ‏FrameStats, ‏computeFrameStats |
| lib/app_report/services/app_report_service.dart | 838 | 795 | app_report_delivery_result.dart | 53 | תוצאת המסירה של דיווח: AppReportDeliveryStatus, ‏AppReportFailureReason, ‏AppReportDeliveryResult |

- כל הקבצים החדשים הם קבצים רגילים עם ייבואים משלהם. אין part.
- הקובץ הישן מייצא (`export ... show`) את השמות שעברו, ולכן אף קורא לא השתנה.
- שינוי שם אחד: הפונקציה הפרטית `_round1` (עיגול לעשירית) עברה ל-frame_stats.dart בשם `roundToTenth`, כי גם developer_diagnostics.dart משתמש בה (שלוש שורות). הגוף שלה לא השתנה. היא לא מיוצאת מהקובץ הישן.
- ייבואים שנשארו בלי שימוש בקובץ הישן הוסרו: dart:collection, ‏dart:math, ‏verse_range_slicer ו-pdf (מ-tikkun_pdf_exporter.dart).
- קוד שרשום ב-tool/ui_lint/baseline.json לא זז, והקובץ לא השתנה.

## בדיקות
- split_check.py (בסיס..ענף): ‏NAMES 34→34, לא נעלם שם ולא נוסף שם. ‏MISSING code 7: אלה רק שבע השורות של `_round1` שנקרא `roundToTenth`. ‏ADDED code 29: שבע השורות האלה, ועוד 22 שורות של רשימות ה-show ב-export. כל קובץ חדש בא מבלוק רצוף בקובץ הישן.
- מספר ההפניות לכל אחד מ-24 השמות שעברו, ב-lib/test/integration_test/tool (בלי שורות import/export): זהה לפני ואחרי.
- flutter analyze על כל הפרויקט: אין בעיות. ‏dart format נקי. ‏ui_lint: 0 חדשות.
- 37 קבצי הבדיקה שמייבאים את הקבצים: בענף ‎+553 ~8, ובבסיס ‎+553 ~8. הכל עובר בשניהם.
- flutter build linux --debug הצליח. האפליקציה רצה 80 שניות תחת Xvfb בלי FLUTTER ERROR, ועוד 45 שניות עם `--dev-diagnostics=log`: נכתבו 14 רשומות סטטיסטיקה, כך שהקוד שעבר רץ.
- QA בלתי תלוי: split_check חוזר עם אותה תוצאה. בנוסף השוויתי בעצמי, לכל אחד משלושת הקבצים, את השורות שנמחקו מהקובץ הישן מול תוכן הקבצים החדשים (בלי import/export): זהים. ההבדלים היחידים הם הערת תיעוד אחת בראש כל קובץ חדש, עם `library;`, ו-`_round1` שנקרא `roundToTenth`. מספר ההפניות לכל אחד מ-24 השמות זהה לפני ואחרי.
- 37 קבצי הבדיקה, כמשתמש רגיל (לא root): בענף ‎+561, ובבסיס ‎+561. הכל עובר בשניהם.
<!-- SUITE -->
