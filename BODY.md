## pdf_book/, bookmarks/, tzurat_hadaf/
## מה השתנה
סקירה של קובצי בדיקה בתיקיות `test/pdf_book/`, `test/bookmarks/`, `test/book_common/`, `test/book_aliases/` ו-`test/tzurat_hadaf/`: הבדיקות שנוספו ל-dev בארבעה קבצים, ועכשיו קריאה מלאה של 19 קבצים שנוספו בהם בדיקות (כ-400 בדיקות). השינוי נוגע בארבעה קובצי בדיקה:
- 8 בדיקות הוסרו כי בדיקות אחרות מריצות את אותו קוד באותו קלט, עם טענות שוות או חזקות יותר (בכל אחת הורצה מוטציה בקוד, והבדיקות שנשארו נכשלות).
- בדיקה אחת חוזקה: היא בדקה תוצאה שלא הייתה משתנה גם כשההתנהגות נשברת.

באף אחת מהבדיקות שהוסרו אין תג issue.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | `b9bef6ff2` | `test/tzurat_hadaf/talmud_daf_view_test.dart:1287` — «Home/End open the edges; space advances a screen or spread» | `_screenStep` ב-`lib/tzurat_hadaf/view/talmud_daf_view.dart:1066`, נקרא ממקש הרווח בקורא צורת הדף (`talmud_daf_view.dart:1153`) | אחרי שלוש לחיצות רווח בגלילה רציפה בדקה רק `expect(shownStem(tester), isNot('ב-א'))` — רווח שמדפדף עמוד שלם במקום מסך עובר אותה, אף שהשם מבטיח "מסך" | אין (זו הבדיקה היחידה של רווח/Home/End בקורא) | חוזקה: אחרי רווח אחד העמוד עדיין `ב-א`, ואחרי שלושה בדיוק `ב-ב`. מוטציה: ב-`_screenStep` להסיר את `if (_mode != DafBookLayout.single)` — הבדיקה הישנה עוברת, החדשה נכשלת |
| 2 | `745fecb53` | `test/pdf_book/pdf_book_full_journey_test.dart:142` — «פתיחת שני טאבים, מעבר ביניהם, סגירת אחד» | `TabsBloc` — `AddTab`, `SetCurrentTab`, `RemoveTab` (`lib/tabs/bloc/tabs_bloc.dart:683`, `:1644`, `:1536`); מסגרת הטאבים של כל האפליקציה | אין בה דבר של PDF: אותם שלושה אירועים נבדקים עם טענות חזקות יותר בבדיקות של `TabsBloc` | `tabs_bloc_test.dart:2071` ו-`:2095` (סגירת הטאב הפעיל), `open_tab_showing_test.dart:93` (SetCurrentTab), `tool_tab_dedupe_test.dart:41` (AddTab ממקד) | הוסרה — כפילות. מוטציות: SetCurrentTab שאינו עושה דבר, AddTab שאינו ממקד, RemoveTab שמסיר את הטאב הראשון — בכל אחת הבדיקות המקבילות נכשלות |
| 3 | `745fecb53` | `test/pdf_book/pdf_book_full_journey_test.dart:203` — «CloneTab יוצר עותק עצמאי של טאב PDF» | `PdfBookTab.clone` (`lib/tabs/models/pdf_tab.dart:229`), מ-`CloneTab` בתפריט הטאב | שכפול טאב PDF נבדק עם עותק נפרד, אותו סוג ומספר העמוד, ומצב השכפול המלא נבדק בטבלת השכפול | `tabs_bloc_test.dart:368` «שכפול כרטיסייה מוצמדת יוצר עותק לא מוצמד (issue #4026)», `tabs/models/reading_snapshot_test.dart` (שכפול PDF) | הוסרה — כפילות. מוטציה: `clone()` מחזיר את אותו מופע — שתיהן נכשלות |
| 4 | `30c351c1a` | `test/bookmarks/bookmark_bloc_test.dart:366` — «שומר targetKind בסימנייה» | `BookmarkBloc._addBookmark` (`lib/bookmarks/bloc/bookmark_bloc.dart:217`); הוספת סימנייה מהקורא ומחלונית המפרשים (3 קוראים ב-`lib/`) | הבדיקה המקבילה מוסיפה אותה סימניית מפרשים ובודקת את רשימת ה-targetKind המלאה `[book, commentators]` — כלומר גם שהסימנייה החדשה נשמרה עם `commentators` | `bookmark_bloc_test.dart:310` «אותו ספר + אותו index אבל targetKind שונה — מותר (לא כפולה)» | הוסרה — כפילות. מוטציה: `_addBookmark` שומר תמיד `BookmarkTargetKind.book` — :310 ו-:341 נכשלות |
| 5 | `c05e88f7e` | `test/pdf_book/pdf_scrollbar_test.dart:233` — «גלילה אופקית לא קורסת לפני חיבור» | `PdfHorizontalScrollbar` (`lib/pdf_book/view/pdf_scrollbar.dart:569`); פס הגלילה בתצוגה המקדימה (`book_preview_panel.dart:998`) | אותו פס עם אותו controller שלא חובר נבנה בצעד הראשון של שתי בדיקות אחרות, שבודקות את אותו `takeException` | `pdf_scrollbar_test.dart:854` «החלפת controller לא גורמת לקריסה», `:876` «dispose של widget לא גורם לקריסה» | הוסרה — כפילות. מוטציה: בלי בדיקת `isReady` ובלי `catch` — :854 ו-:876 נכשלות |
| 6 | `c05e88f7e` | `test/pdf_book/pdf_scrollbar_test.dart:244` — «גלילה אנכית עם scrollBoundsBuilder לא קורסת לפני חיבור» | `PdfScrollbar` עם `scrollBoundsBuilder` (`pdf_scrollbar.dart:273`); פס הגלילה בקורא PDF (`pdf_book_screen.dart:5115`) | אותו פס (right + `scrollBoundsBuilder: Rect.zero`, controller לא מחובר) נבנה שלוש פעמים בבדיקה המקבילה | `pdf_scrollbar_test.dart:821` «rebuild מרובים עם controller לא מחובר» | הוסרה — כפילות. מוטציה: הענף עם `scrollBoundsBuilder` בלי `isReady` ובלי `catch` — :821 נכשלת |
| 7 | `c05e88f7e` | `test/pdf_book/pdf_scrollbar_test.dart:265` — «לא קורס כאשר layout זורק (visibleRect תקין)» | `PdfHorizontalScrollbar` — חריגה מ-`controller.layout` (`pdf_scrollbar.dart:575`) | אותו controller ואותו פס, עם 5 פריימים במקום 2 | `pdf_scrollbar_test.dart:278` «קריסות חוזרות של layout לא גורמות לקריסה» | הוסרה — כפילות. מוטציה: חריגת `layout` יוצאת מה-`try` — :278 נכשלת |
| 8 | `c05e88f7e` | `test/pdf_book/pdf_scrollbar_test.dart:296` — «PdfHorizontalScrollbar לא קורס כאשר isReady=true אבל visibleRect זורק» | `PdfHorizontalScrollbar` — controller מוכן ש-`visibleRect` שלו זורק (`pdf_scrollbar.dart:569`–`:578`) | אותו controller ואותו פס, עם 6 פריימים במקום 2 | `pdf_scrollbar_test.dart:356` «קריסות חוזרות בפריימים רצופים לא גורמות לקריסה» | הוסרה — כפילות. מוטציה: בלי `isReady` ובלי `catch` — :356 נכשלת. (העברת `visibleRect` לבדו אל מחוץ ל-`try` אינה נתפסת גם בבדיקה שהוסרה, כי `layout` של controller כזה זורק קודם) |
| 9 | `c05e88f7e` | `test/pdf_book/pdf_scrollbar_test.dart:315` — «PdfScrollbar (אנכי, ברירת מחדל) לא קורס כאשר isReady=true אבל visibleRect זורק» | `PdfScrollbar` בלי `scrollBoundsBuilder` (`pdf_scrollbar.dart:215`–`:219`) | אותו מצב בדיוק נבדק בלולאת הכיוונים, גם לכיוון right | `pdf_scrollbar_test.dart:911` «כיוון $orientation עם _UnreadyController לא קורס» | הוסרה — כפילות. מוטציה: חריגת `visibleRect` בענף הזה יוצאת — :911 נכשלת בארבעת הכיוונים |

### מה נשאר ולמה (דוגמאות)
- `pdf_shaped_font_test.dart:85`, `fixed_page_presentation_test.dart:222`/`:234`, `talmud_daf_availability_test.dart:209` — כל אחת הבדיקה היחידה של המסלול שלה.
- `talmud_daf_index_map_test.dart` «15 and 16 are written טו / טז» — בדיקת הסבב (stem ↔ תווית) לבדה מקבלת כל כתיב עקבי; רק זו בודקת את הכתיב.
- `pdf_book_full_journey_test.dart` «ניווט קדימה ואחורה» — הבדיקה היחידה של `NavigateToPreviousTab`/`NavigateToNextTab` (קיצורי המקלדת ב-`keyboard_shortcuts.dart:747`).

## בדיקות
- `test/pdf_book/`, `test/bookmarks/` ו-`test/tzurat_hadaf/` יחד, Flutter 3.50.1 על Linux, בסיס upstream/dev ‏`f742cba60` מול הענף:
  - בסיס: 2119 עברו, 9 דולגו, 0 נכשלו.
  - ענף: 2111 עברו, 9 דולגו, 0 נכשלו.
  - ההפרש (‎-8) הוא שמונה הבדיקות שהוסרו.
- כיסוי (`--coverage` על שלוש התיקיות, בסיס מול ענף): 0 שורות אבדו ב-`pdf_scrollbar.dart`, `bookmark_bloc.dart`, `pdf_tab.dart` ו-`pdf_book_bloc.dart`. ב-`tabs_bloc.dart` (60 שורות) וב-`tabs_event.dart` (2) שורות שבתיקיות האלה רק בדיקות הטאבים שהוסרו (שורות 2–3) הריצו — כל 62 השורות מכוסות בהרצת `test/tabs/bloc/` ו-`reading_snapshot_test.dart` (334 עברו), שם נמצאות הבדיקות המקבילות.
- כל המוטציות בטבלה הורצו בעותק נפרד של הקוד.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על ארבעת הקבצים: נקי.
- `git diff --stat upstream/dev...HEAD`: רק ארבעת קובצי הבדיקה (6 שורות נוספו, 150 הוסרו); אף PR פתוח לא נוגע בהם.

<!-- SUITE -->
