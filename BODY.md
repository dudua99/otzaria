## גרירת טקסט נבחר: הטקסט נגרר עם הסמן, כמו בוורד ובדפדפן

### מה השתנה מאז #7820 (תשובה לסקירה)
- **מיקום הסמן בטקסט משמאל לימין (סיבת הסגירה).** בנתיב הגרירה האמיתי (`_startSystemDrag`) הקריאה ל-`buildSelectedTextDragPreview` לא העבירה כיוון, ולכן תמיד נלקח ברירת המחדל RTL. בגרירה של `drag text` הסמן נשלח בקצה הימני של התמונה. עכשיו:
  - `selectedTextDragDirection` קובעת את הכיוון לפי התו החזק הראשון בטקסט הנגרר (כמו `dir="auto"` בדפדפן; `Bidi.startsWithRtl/startsWithLtr` של intl). זה המקום שבו מצויר הגליף הראשון. כשאין בטקסט אות בכלל (רק מספרים וסימנים) נלקח כיוון הדף (`Directionality.of(context)`, נקרא לפני ה-await הראשון).
  - הנתיב האמיתי מעביר את הכיוון הזה, וגם התמונה נפרסת בו.
  - הפרמטר `textDirection` של `buildSelectedTextDragPreview` הוא עכשיו חובה, בלי ברירת מחדל. כך אף נתיב לא יכול לקבל RTL בשקט.
  - התוצאה: ב-`drag text` הסמן בתחילת הגליף הראשון בשמאל (6 נקודות מהקצה, ב-dev היה 12). בעברית הוא בקצה הימני, כמו קודם.
- **הבדיקה עוברת דרך הווידג'ט, כמו בסקירה.** הבדיקה החדשה מפעילה את הגרירה ב-`SelectedTextDragRegion`, לוכדת את הבקשה `startDrag` בערוץ מדומה (עם `needsCombinedDragImage=true`, כמו ב-Windows), ומודדת מה שנשלח למערכת: `position - combinedDragImage.rect.topLeft`. זה החישוב של `win32/drag.rs:184-212` לפני ההכפלה ב-devicePixelRatio. הבדיקה רצה ב-100%, 125%, 150% ו-200%, לטקסט LTR ולטקסט עברי, בדף RTL ובדף LTR.
- **שחרור ה-`ui.Picture`.** אחרי `toImage` ה-Picture משוחרר במפורש (`try/finally`). בדיקה סופרת דרך `ui.Picture.onCreate/onDispose`: יצירה אחת ושחרור אחד.
- **מגבלות התצוגה המקדימה** (כותרות בצורת הדף, שחזור חלקי של הגופן והעיצוב): לא השתנו בסבב הזה. זה כמו בגוף של #7820.
- כל השאר כמו ב-#7820: המראה, התקרות (4 שורות, 360 רוחב, 1000 תווים) וה-DPR. `super_native_extensions` לא שונה.

### מה ראו לפני #7820
התמונה שנגררת עם הסמן הייתה כרטיס קבוע של 240×44 עם שורה אחת בגופן הממשק (`_preview` ב-`selected_text_drag.dart`, ‏#6780). המשתמש לא ראה בה את הטקסט שהוא גורר. היא גם נמסרה ל-Windows ב-1x, ולכן במסך של 150% היא הייתה קטנה.

### התיקון (כולל #7820)
`buildSelectedTextDragPreview` מצייר את הטקסט הנבחר עצמו:
- עד 4 שורות, ו-"…" כשהטקסט ארוך יותר. נפרסים רק 1000 התווים הראשונים.
- הגופן והגודל של הקורא, בכיוון של הטקסט הנבחר.
- צבע הבחירה של הנושא, על רקע שקוף למחצה (`AppSurfaces.dragPreviewBackground`, המשטח ב-85%).
- רוחב לפי השורה הארוכה, ועד 360.
- הציור ב-devicePixelRatio של המסך, ו-`image.devicePixelRatio` מסומן. כך Windows מקבל תמונה חדה בגודל הנכון.
- הסמן בתחילת הגליף הראשון: בקצה הימני בעברית, ובקצה השמאלי בטקסט LTR.

הגרירה עצמה לא השתנתה: הנתונים, הפעולה copy, ‏Esc ושמירת הבחירה. לא נוספה הגדרה.

<!-- REAL SHOTS NEEDED: Windows 11 at 100% / 125% / 150% / 200%: select "drag text" (an English line) and a Hebrew line in the reader, drag toward Word; capture the drag image with the cursor: cursor at the LEFT start of the English text, at the RIGHT start of the Hebrew text -->

## בדיקות
- `test/text_book/view/selection/selected_text_drag_hotspot_test.dart` (חדש, 18 בדיקות):
  - 16 גרירות דרך הווידג'ט: הטקסטים "drag text" ו"בראשית ברא", בדף RTL ובדף LTR, ב-1.0, 1.25, 1.5 ו-2.0. בכל אחת: הסמן שנשלח ב-`startDrag` נמצא עד 12 נקודות מקצה ההתחלה של הטקסט (שמאל ב-LTR, ימין בעברית), ובחצי העליון של התמונה. ‏`devicePixelRatio` של התמונה שווה ל-DPR, ורוחב הפיקסלים שווה ל-ceil(רוחב×DPR).
  - הכיוון לפי התו החזק הראשון, וכיוון הדף כשאין אות.
  - ה-Picture משוחרר אחרי הרסטריזציה.
  - על הקוד של #7820 (‏5b2eec0c16) הבדיקה נכשלת: 8 הגרירות של "drag text" שולחות סמן ב-x=150 מתוך הרוחב, וה-Picture לא משוחרר (9 נכשלו, 8 עברו).
- `selected_text_drag_preview_test.dart` (מ-#7820, 4 בדיקות): עובר.
- תיקיית `test/text_book/view/selection/`, כל מי שמייבא את `selected_text_drag.dart` (הערות אישיות, צורת הדף, אזור בחירה, רשימת קישורים, חלונית מפרשים של PDF) ו-`test/theme/`, עם `flutter test -j 1`: בענף 611 עברו, 0 נכשלו, 0 דולגו; ב-dev ‏589/0/0. ההפרש הוא 22 הבדיקות החדשות.
- `flutter analyze` על כל הפרויקט: נקי. `dart format` על הקבצים ששונו: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות, ו-baseline לא השתנה.

<!-- SUITE -->

Fixes #7771
