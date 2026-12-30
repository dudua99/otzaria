# winreader30 — ביקורת קורא מסך / UI Automation / זכוכית מגדלת ב-Windows (חלק C של notes/winacc30.md)

ביקורת בלבד, בלי קוד באפליקציה. הטבלה המלאה ב-TABLE.tsv, ממוינת לפי חומרה.

## איך נמדד
- **ריצה 1** (windows-2025, ‏52814771320): integration test שמריץ את האפליקציה המלאה (`app.main`) על נתוני PerfFixture (3 ספרים סינתטיים, PDF של 600 עמודים) ועובר בין המסכים: בית, ספרייה, איתור, קורא, תפריט הקשר, שיח, הודעה, מפרשים, חיפוש בספר, חיפוש, הגדרות, PDF. בכל שלב נשמר עץ הסמנטיקה של Flutter (מה שהאפליקציה מוסרת למנוע: שם, דגלים, פעולות, גודל). **אזהרה:** תחת ה-binding של הבדיקה Windows לא רואה את העץ (UIA הראה 2 צמתים), והמקשים האמיתיים לא הזיזו את המיקוד. לכן מהריצה הזאת נלקח רק עץ ה-Dart.
- **ריצות 2–4** (‏52823510133, ‏52832086244): ה-exe האמיתי (`flutter build windows --profile`) במצב נייד (portable.marker + נתוני ה-fixture ב-otzaria_data), מופעל ומונע מבחוץ בסקריפט PowerShell: מקשים אמיתיים (keybd_event/SendInput), ואחרי כל מקש המיקוד לפי UIA ולפי MSAA, ו-GetGUIThreadInfo לסמן. בכל שלב גם עץ UIA2, עץ UIA3 (COM, ‏Interop.UIAutomationClient, raw view) ועץ MSAA (‏IAccessible של חלון FLUTTERVIEW).
- קוד המנוע נבדק בגרסה המוצמדת palmoni5/flutter @ 2289e3eb80 (‏.github/otzaria-sdk.json).

## מה נמצא (פירוט ב-TABLE.tsv)
1. **הגדרות: מצב מופעל/כבוי לא מגיע לקורא המסך.** SettingsSwitchTile ממזג את השורה לצומת אחד שיש לו גם isButton וגם isToggled. המנוע בוחר role לפי סדר הדגלים, ו-is_button קודם (‏`accessibility_bridge.cc` ‏SetRoleFromFlutterUpdate). ‏kCheckedState נקבע רק ל-kSwitch/kCheckBox/kRadioButton. ב-MSAA השורה "Hide the toolbar in full screen" היא push button בלי checked, אף שב-Dart ‏isToggled=true. תיקון קטן בווידג'ט אחד.
2. **"הצג מפרשים" מכסה את כל אזור הקריאה.** ל-PanelOpenHandle יש Semantics(button, label, onTap) בלי container. בקורא הטקסט השם, התפקיד והלחיצה עולים לצומת של כל חלונית הקריאה (953x615, עם פעולות הגלילה, וכל שורות הספר מתחתיו). כך אזור הקריאה מוקרא ככפתור "הצג מפרשים". ב-PDF אותו ווידג'ט הוא צומת נפרד 20x80, כמו שצריך. התיקון: ‏`container: true`.
3. **כפתור "הצג ניווט" בלי שם.** ‏nav_side_panel.dart:384: כשה-peek פעיל והחלונית סגורה, התווית יושבת על Semantics בלי container, ול-IconButton אין tooltip. התווית עולה לצומת סרגל הכלים ("Show navigation מדידה בינונית"), והכפתור נשאר בלי שם.
4. **המנוע חושף MSAA בלבד.** ב-BUILD.gn של shell/platform/windows לא מוגדר FLUTTER_ENGINE_USE_UIA, ולכן OnGetObject לא מחזיר ספק UIA (‏flutter#114547). נמדד: לקוח UIA2 ולקוח UIA3 רואים רק את החלונית FLUTTERVIEW (צומת אחד, גם אחרי 30 שניות ובכל 20 השלבים), והאלמנט הממוקד לפי UIA הוא תמיד החלונית. ב-MSAA העץ קיים (33 צמתים במסך הבית, 70 בהגדרות). לא נבדק אם Narrator עצמו מגיע לעץ דרך ה-MSAA proxy של Windows: את זה צריך לבדוק במחשב אמיתי (סעיף "לבדיקה ידנית").
5. **סמן המערכת (זכוכית מגדלת "עקוב אחרי סמן הטקסט").** המנוע יוצר סמן 1x1 ב-(0,0) ב-WM_SETFOCUS. הוא מזיז אותו רק כשחלון IME פעיל (‏MoveImeWindow). נמדד rcCaret=0,0,1,1 כמעט בכל השלבים.
6. **כותרות בספר** אינן מסומנות כ-header. גם עם הדגל, המנוע ממפה header ל-kHeader (‏banner) ולא ל-kHeading, ולכן ב-Windows התיקון לבדו כמעט לא עוזר.
7. **שורות הקורא:** הפעולה היחידה היא longPress (תצוגה מקדימה של קישור). אין פעולה שפותחת תפריט הקשר, ואין בחירת טקסט או כמה שורות. הטענה מהפורום מאושרת.
8. **PDF:** הטקסט חשוף שורה-שורה (read-only), בלי בחירה. הטענה מאושרת.
9–10. רעש: פינות שינוי הגודל מופיעות כצמתי טקסט ריקים. כל צומת MSAA מסומן focusable,selectable.

## שלושת החשובים
1 (מצב המתגים), 2 ("הצג מפרשים" על כל הקורא), 4 (MSAA בלבד: קובע מה אפשר בכלל). 1–3 תיקונים קטנים באפליקציה, בלי עלות ריצה. 4 ו-5 שייכים למנוע.

## עלות
הממצאים 1–3 ו-9 לא מוסיפים צמתים: הם משנים דגל או מאחדים צמתים. מדידת עלות לא נדרשה. הסמנטיקה נדלקת רק כשלקוח נגישות שואל (WM_GETOBJECT; ‏semanticsEnabled=true אחרי השאילתה הראשונה), כך שמשתמש בלי קורא מסך לא משלם דבר.

## לבדיקה ידנית (במחשב Windows 11 אמיתי; הגדרות ניגודיות ואנימציה לא נוגעים)
1. להפעיל Narrator (Ctrl+Win+Enter) ולפתוח את אוצריא. לבדוק: (א) Tab בסרגל הניווט: האם Narrator מקריא "ספרייה, לחצן"? אם הוא שותק, ממצא 4 משפיע על משתמשים אמיתיים. (ב) הגדרות > תצוגה, מתג "הסתר את סרגל הכלים במסך מלא": האם נשמע "מופעל"/"כבוי" (ממצא 1)? (ג) לפתוח ספר טקסט ולעבור עם Caps+חצים לאזור הקריאה: האם נשמע "הצג מפרשים, לחצן" (ממצא 2)?
2. Accessibility Insights for Windows / Inspect.exe על החלון: האם מתחת ל-FLUTTERVIEW יש צמתים במצב UIA (ממצא 4)?
3. זכוכית מגדלת (Win+'+'), "עקוב אחרי סמן הטקסט": להקליד בשדה איתור המקור ולראות אם הזכוכית עוקבת (ממצא 5).

## מה לא כוסה
- דרך ה-exe לא נפתח ספר: Ctrl+L, איתור והקלדה + Enter השאירו 0 טאבים. לכן השורות של הקורא, המפרשים, תפריט ההקשר וה-PDF מבוססות על עץ ה-Dart מריצה 1 ולא על MSAA. בהגדרות, בחיפוש ובמסך הבית יש גם MSAA.
- הודעות (UiSnack): ‏`SemanticsService.sendAnnouncement` קיים (ui_snack.dart:504), והמנוע שולח EVENT_SYSTEM_ALERT (‏AnnounceAlert). לא נמדד אם Narrator מקריא אותן.
- ‏ShowContextMenu דרך UIA3 נקרא על האלמנט הממוקד, שהוא תמיד החלונית (ממצא 4), ולא היה לו השפעה.

## קבצים
- probe (לא ל-PR): ‏wip/fix-winreader30 @ f76b91850: ‏integration_test/winreader30_*.dart, ‏tool/winreader30_*.ps1/.cs, ‏.github/workflows/tmp_winreader30.yml.
- נתונים גולמיים: ‏tmp/winreader30-out-52814771320 (‏dart-*.tsv), ‏tmp/winreader30-out-52832086244 (‏msaa-*.tsv, ‏uia-*.tsv, ‏keys.tsv, ‏diag.txt).
- לניקוי: הענפים tmp/winreader30-1..4 ו-tmp/winreader30-out-*.
