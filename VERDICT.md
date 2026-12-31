READY
ענף refactor/split32-a @ b056ab54e, על dev ‏7c7efc06c. שלושה commits, commit אחד לכל קובץ חדש, וכל אחד עומד בפני עצמו (analyze נקי והבדיקות הקשורות עוברות אחרי כל אחד).
כותרת PR: פיצול link_anchor_markers.dart ו-tikkun_korim_screen.dart לקבצים לפי נושא (העברה בלבד)
הקבצים: link_anchor_markers.dart ‏1080→883 (+206); tikkun_korim_screen.dart ‏1087→824 (+111, +167). הפירוט ב-TABLE.tsv.
בחירת הקבצים (של 00-C, אומתה מחדש ב-17:50Z): שלושת הקבצים הארוכים הבאים שאף PR פתוח (75) לא נוגע בהם ושלא נלקחו ב-split31a-e ו-split32b/c. plugin_webview_host.dart לא פוצל: mixin אחד של אבטחת התוסף, initPluginHost לבדה 360 שורות, ושתי בדיקות (plugin_reference_resolver_wiring_test, plugin_webview_file_server_gate_test) וה-workflow perf_probe.yml מפנים לקובץ לפי הנתיב.
שינויי שם: ‏_PageIndicator → TikkunPageIndicator (בקובץ משלו בתוך תיקיית הכלי), עם super.key כי כלל ה-lint דורש key בווידג'ט ציבורי. ‏_PageIndicatorState נשאר באותו שם. שורת התיעוד "/// מחוון העמוד — ..." שישבה בטעות מעל _TikkunColumns עברה עם המחלקה שהיא מתעדת.
השיטה: link_anchor_commentator_styles.dart הוא קובץ Dart רגיל עם ייבוא משלו (בלי גישה פרטית; ‏_titleMatches עבר איתו כי רק הוא משתמש בו). הקובץ הישן מייצא אותו, ולכן אף קורא לא השתנה. הבוררים של תיקון קוראים: part עם extension פרטי, כי הם קוראים ל-widget.data. הסרגל העליון נשאר, כי הוא קורא ל-setState (מ-extension זה invalid_use_of_protected_member).
הוכחות:
1. split_check (split_check.txt): names 43→43. ‏MISSING code 5 = חמש שורות של שינוי השם _PageIndicator, וה-ADDED המקבילות. שאר ה-ADDED: ייבוא, part, ‏part of, כותרת extension, הערות כותרת וסוגר.
2. ספירות ההפניות שוות לכל השמות שעברו (lib+test, בלי ייבוא): anchorStyleIndexByCommentator 28, linkAnchorStyleIndexFor 12, linkAnchorHiddenOnBase 5, kLinkAnchorCommentatorVariants 3, kLinkAnchorHiddenOnBase 3, ‏_titleMatches 3, כל בורר 2, ‏_selector< 10; ‏_PageIndicator 5 → TikkunPageIndicator 5.
3. flutter analyze על כל הפרויקט: נקי. dart format: נקי (לא נגעתי בקבצים אחרים שאינם מפורמטים ב-dev). ui_lint rc 0, הרשומה _PageIndicatorState.build עברה לנתיב החדש ב-baseline.json, הסכום לא השתנה. ci_enforcement_catalog_test עובר.
4. CI מלא ב-fork: הענף run 53010803506 ‏(tmp/split32a-probe, workflow_dispatch), ‏dev run 53003773424 (tmp/split32b-dev, אותו 7c7efc06c). שניהם success. shards 0-4: ‏7962/34, ‏8243/20, ‏8042/38, ‏7954/12, ‏8366/54 בענף; ב-dev אותו דבר, חוץ מ-shard 2 שבו בדיקה לא יציבה אחת נכשלה ועברה בהרצה החוזרת של CI (8041 + 1). Responsive ‏8504, ‏Goldens ‏34, ‏Windows ‏25/16, ‏Keyed ‏13 בשניהם.
   מקומית: test/book_common ‏683 עוברות; test/tools/tikkun_korim ‏589/1 skip.
5. הפעלה ב-Linux על Xvfb, ספרייה v45, ממשק עברי (בדיקה מקומית שלא נכנסת ל-PR): בראשית עם רש"י נפתח, תיקון קוראים נפתח ("עמוד", "מתוך 245"), גם בחלון 700x900. אפס שגיאות Flutter. הפלט זהה בענף וב-dev.
6. אין ייבוא חדש במסלול של main.dart: שני הקבצים החדשים מייבאים רק מה שהקובץ המקורי כבר ייבא.
התנגשויות: git merge-tree מול 75 ה-PRs הפתוחים לא מראה אף התנגשות חדשה לעומת dev. גם מול refactor/split32-b: נקי.
באג או כפילות שנמצאו בדרך: אין.
