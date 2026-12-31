## מה
פיצול של שני קבצים ארוכים לקבצים לפי נושא. העברה בלבד, בלי שינוי התנהגות.

- `lib/book_common/utils/link_anchor_markers.dart` (‏1080 → 883): טבלת ציוני המפרשים (הקומה, הסוגריים, הגופן וההדגשה של כל מפרש, ומפרשים שאינם מסומנים על בסיס מסוים) עברה ל-`link_anchor_commentator_styles.dart` (‏206). הקובץ הישן מייצא את החדש, ולכן כל ייבוא קיים ממשיך לעבוד.
- `lib/tools/tikkun_korim/view/tikkun_korim_screen.dart` (‏1087 → 824):
  - מחוון העמוד עבר ל-`view/widgets/tikkun_page_indicator.dart` (‏111), בשם `TikkunPageIndicator` (היה `_PageIndicator`).
  - בוררי הסרגל (פרשה, עלייה, ספר, פרק, הפטרה, קריאה) עברו ל-`tikkun_korim_selectors.dart` (‏167), קובץ part עם extension פרטי.

הסרגל העליון נשאר במסך, כי הוא קורא ל-setState, ומ-extension אי אפשר.
`lib/plugins/view/plugin_webview_host.dart` לא פוצל: זה mixin אחד של אבטחת התוסף, עם מתודת אתחול אחת של 360 שורות, ובדיקות קוראות את הקובץ לפי הנתיב שלו.

## בדיקות
- split_check: אף שם לא נעלם (43 → 43). השורות היחידות שהשתנו הן שינוי השם `_PageIndicator` → `TikkunPageIndicator` (5 שורות) והוספת `super.key`.
- ספירת ההפניות לכל שם שעבר שווה לפני ואחרי.
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי. ui_lint: אין הפרות חדשות; הרשומה של מחוון העמוד עברה לנתיב החדש, והסכום לא השתנה.
- CI מלא ב-fork: הענף run 53010803506 (tmp/split32a-probe), dev run 53003773424 (tmp/split32b-dev, אותו 7c7efc06c). שניהם success. shards 0-4: 7962/34, 8243/20, 8042/38, 7954/12, 8366/54 בענף; ב-dev אותו דבר, חוץ מ-shard 2: 8041 ובדיקה לא יציבה אחת שנכשלה ועברה בהרצה החוזרת של CI. Responsive 8504, Goldens 34, Windows 25/16, Keyed semantic 13 בשניהם.
- האפליקציה עולה ב-Linux על Xvfb (ספרייה v45, ממשק בעברית): ספר בראשית עם רש"י נפתח, תיקון קוראים נפתח עם "עמוד ... מתוך 245", גם בחלון צר. אפס שגיאות Flutter, ופלט זהה ל-dev.
<!-- SUITE -->
