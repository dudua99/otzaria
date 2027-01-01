DONE (no change)
speed86 (חלונות נוספים: פתיחה, העברת כרטיסייה בין חלונות, סגירה): אין ענף perf/windows2-0101 ואין קוד.
מדידה: האפליקציה האמיתית על Linux (Xvfb, debug, Flutter 3.50.4), על upstream/dev 8bd2d6a12, עם flutter drive ומונה בניות לפי View (debugOnRebuildDirtyWidget). שלושה חלונות, כרטיסיות PDF אמיתיות, 6 העברות הלוך וחזור בין הראשי לחלון משני, שתי הרצות.
- הדבר היחיד שלא נמדד קודם (speed43 פתיחה, speed51 סגירה): העברה לחלון שכבר פתוח. היעד בונה את הכרטיסייה החדשה (3,500-4,700), המקור מציג את מה שנשאר. נחוץ.
- חלון שלישי שאינו מעורב נבנה 218-407 בכל העברה (כ-5%): מוקד החלון (Flutter) ו-PdfViewer של pdfrx (תקציב התמונות המשותף). לא בקוד שלנו, מתחת לרף, ו-pdfrx390 עובר ממילא ל-pdfrx 3.9.0. לא מצב חדש, לא הוסר.
- שמירת הכרטיסיות בקבלת כמה כרטיסיות מתמזגת (_scheduleSave/_drainSaves): אין כתיבה כפולה.
- מה שלא נבדק: גרירה של Windows (canDragTabsOut, OLE) — רק ב-Windows; כרטיסיית טקסט (אין ספרייה במכונה, PDF אישי בלבד).
שחזור: wip/fix-speed86 @ 8155367d8 (test_driver/speed86_probe.dart + _test.dart, נתונים ב-data86/). flutter build linux --debug -t test_driver/speed86_probe.dart, touch bundle/portable.marker, flutter drive --use-application-binary ... (STEPS=...).
אין PR ואין תגובות.
