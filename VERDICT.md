READY
QA קבוצה עצמאית (T1, 25.12) של prbody/ta8-g-fix — ענף test/audit-ta8, ראש fec2e7071 (קומיט אחד על upstream/dev 4c34c3dd1). לא נוספו קומיטים; BODY.md זהה לשל היצרן.
כותרת הקטע: בדיקות כותרות בגופנים: הסרת בדיקה כפולה
שורה 1 (כפילות): הבדיקה שהוסרה (heading_font_weight_test:185, h1 בפרנק-רוהל, משקל 400 וגודל > 20) נקראה מול heading_levels_test:178 — אותו SmartTextWidget, אותו גופן, fontSize 20, אותו מסלול (מהיר), ובודקת משקל 400 וגודל מדויק (20 × headingScale['h1']) — חזקה יותר. מספרי השורות ב-BODY (:178, :144) נכונים לפי dev; אלה שבהודעת הקומיט (:194, :137) לא — לא מהותי.
מוטציות (עותק נפרד של הקוד; הבדיקה הישנה מ-dev רצה לצד בדיקות הענף):
  headingFontWeightOverride בלי '400' לגופן עם face נפרד — :178, :144 ועוד 3 בקובץ ובדיקת BookVersionTile נכשלות.
  במסלול המהיר בלי הגדלה כשיש override (fontSize = הגוף) — :178 ועוד 5 בדיקות נכשלות.
  במסלול המהיר תמיד FontWeight.bold — :178, :144 ועוד בדיקות נכשלות.
  בכל השלוש גם הבדיקה שהוסרה נכשלת, כלומר אין שבירה שרק היא תופסת.
"מי משתמש": headingStyleForTag — inline_html_document, plugin_correction_controller ו-SimpleInlineHtml (מסלול הטקסט של SmartTextWidget); headingFontWeightOverride — גם smart_text_css ו-book_versions_dialog. נכון.
ספירות שוחזרו: test/theme (24 קבצים) בסיס 4c34c3dd1 ‏285/0/0 → ענף 284/0/0; כיסוי 4588 = 4588 (אין שורה שאיבדה כיסוי).
analyze — אין בעיות; dart format --set-exit-if-changed — נקי; השינוי רק ב-test/theme/heading_font_weight_test.dart; אין תגיות issue בשורות שהוסרו (תגית issue #900 בבדיקה השכנה נשארה).
התמזגות: merge-tree מול upstream/dev 0d913ce4e נקי; קובצי הבדיקה, simple_inline_html.dart ו-app_fonts.dart לא השתנו ב-dev מאז הבסיס.
PR-ים פתוחים (36, נבדקו קבצי כולם): אף אחד לא נוגע בקובץ, ב-heading_levels_test, ב-simple_inline_html.dart או ב-app_fonts.dart.
