READY
WINDOWS-LOCAL-CHECK: בבנייה המקומית של Windows, תוסף פיתוח בלי הרשאות רשת, בדף <a href="https://github.com/Otzaria/otzaria">: ללחוץ — התוסף נשאר חי, אין "שגיאה בטעינת הקובץ", וההודעה של אוצריא מופיעה בחלון של הלשונית. ואז צילומים אמיתיים לפי ה-REAL SHOTS NEEDED ב-BODY.
6965g2 (worker U10): המשך של fix/plugin-blocked-website-message-6965g, fast-forward מ-73f467e0da. ראש הענף: c77f1358d.
קומיטים חדשים: bdf5b0734 (בדיקה) ו-c77f1358d (תיקון).
הממצא של 6965g-qa אומת לפי המדידה ב-Windows: על 204 מגיע NavigationCompleted עם ConnectionAborted (9). ה-fork קורא ל-onReceivedError עם הכתובת של דף התוסף במסגרת הראשית, ו-PluginTabPage הציג מסך שגיאה במקום התוסף.
התיקון באפליקציה (בלי שינוי ב-fork): כשהשער מבטל מסמך עם 204, הלשונית שומרת סימון (_blockedDocumentAt). הכשל הראשון מסוג CONNECTION_ABORTED או CANCELLED במסגרת הראשית, בתוך 6 שניות, נצרך כאותו ביטול. הסימון חד-פעמי. כשל אמיתי בלי חסימה לפניו עדיין מציג שגיאה.
CANCELLED נכלל למקרה ש-WebView2 ידווח OPERATION_CANCELED על אותו ביטול. נמדד רק 9 (CONNECTION_ABORTED). בגלל הסימון החד-פעמי זה בטוח.
WebResourceErrorType ב-Windows: 9 = CONNECTION_ABORTED ו-14 = CANCELLED (platform_interface .g.dart). ה-== של ה-enum משווה לפי השם, ולכן הבדיקה בלינוקס משווה כמו ב-Windows.
בדיקות: plugin_tab_page_entrypoint_test, קבוצה "#6965" (2 בדיקות). הבדיקה של רצף Windows נכשלת ב-73f467e0da ועוברת בענף. הבדיקה של כשל אמיתי עוברת בשניהם.
סוויטה קשורה, 52 קבצים, ‎-j 1‎, Flutter 3.50.1: בענף 791 עברו, 4 דולגו, 0 נכשלו. ב-73f467e0da עם קובץ הבדיקות החדש: 790 עברו, 4 דולגו, 1 נכשלה (החדשה).
dart analyze ו-dart format נקיים. ui_lint: 0 הפרות חדשות.
merge-tree מול upstream/dev נקי. ה-fork ב-dev ‏(003e12add): ה-handler של NavigationCompleted זהה ל-c5aa84dee.
אין הגדרה חדשה.
כותרת PR: תיקון issue #6965 — ניווט של תוסף לאתר חסום משאיר את דף התוסף ומציג הודעה של אוצריא בחלון שלו
BODY: נוסף סעיף התיקון של Windows ונוסף "מה נמדד ב-Windows". הסיכון "לא נבדק ב-Windows" הוחלף במדידות. נשארו "להחלטת המתחזקים" (iframe, Android/macOS, ניסוח) ו-REAL SHOTS NEEDED.
לפני PR צריך QA בלתי תלוי וצילומים אמיתיים של WebView2 באוצריא (coordinator).
