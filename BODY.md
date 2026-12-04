## מה היה שבור

כשקורא טקסט של תוסף מוגדר כקורא ברירת המחדל (מצב embedded) והתוסף קורא ל-`Otzaria.call('reader.reportTextReaderLocation', { index, ref })`, המקלדת נלקחת מה-WebView של התוסף (`document.hasFocus()` הופך ל-`false`). אחרי ניווט ראשון במקלדת (למשל Ctrl+חץ), הלחיצות הבאות לא מגיעות לתוסף עד קליק בתוך הטקסט.

## הסיבה

1. כשהמשתמש לוחץ בתוך ה-WebView, המקלדת עוברת לחלון הקלט הנייטיבי של WebView2. ה-View של Flutter מקבל `unfocused`, והפוקוס של Flutter "חונה" ב-root scope.
2. הדיווח מפעיל את `tab.lines.reportExternalLine(index)`. ה-`TextBookBloc` מאזין למיקום ופולט `TextBookLoaded` עם `visibleIndices` חדשים, ולכן המסך נבנה מחדש.
3. ב-`TextBookViewerBloc` (`lib/text_book/view/text_book_screen.dart`) רשום callback שרץ אחרי כל build. הוא רואה ש-`_bookContentFocusNode` אינו ממוקד ומבקש לו פוקוס (`_bookContentFocusNode.requestFocus()`).
4. ה-View של Flutter מתרגם את הבקשה ל-`requestViewFocusChange`, כלומר `SetFocus` נייטיבי לחלון של Flutter. המקלדת עוזבת את ה-WebView.

זה גם מסביר את הניסוי של המדווח: כל עוד הדיווח לא נשלח אין build, ולכן אין גניבה.

השורש הוא 9576bfe12 (SDK: embed plugin text readers in native book tabs). הוא הציב את ה-WebView של התוסף במקום הקורא הרגיל בתוך המסך, אבל לא החריג אותו מהמיקוד האוטומטי שרץ בכל build (מ-c5fa71e90).

## התיקון

המיקוד האוטומטי שאחרי build מדלג על כרטיסייה שמוצגת בקורא של תוסף (`PluginTextReaderRegistry.instance.usesPlugin(widget.tab)`). המקלדת עוברת לקורא של תוסף בלחיצה בתוך ה-WebView, והחזרתה אליו כשהחלון חוזר לחזית נעשית ב-`PluginTabPage` (`PluginWebViewFocusRestorer` → `requestKeyboardFocus`). קיצורי המקלדת של האפליקציה עוברים במצב הזה דרך `PluginHostShortcuts`, ולא דרך ה-Focus של מסך הספר. המיקום, הכותרת והחלוניות ממשיכים להתעדכן ברקע כמו קודם. לא נוספה הגדרה.

Closes #6658

## בדיקות

- בדיקה חדשה, `test/text_book/view/plugin_reader_location_keeps_focus_test.dart`: בונה את מסך הספר האמיתי עם קורא של תוסף פעיל (PluginTextReader → PluginTabPage) וטוען ספר דרך `LoadContent`. אחר כך היא מדמה מעבר של המקלדת ל-WebView (אירוע unfocused על ה-View) ומבצעת את מה שהמטפל של `reportTextReaderLocation` עושה בכרטיסייה. היא בודקת שהמיקום התעדכן (`visibleIndices`, `tab.index`) ושלא נשלחה בקשת `requestViewFocusChange`. על dev היא נכשלת (נשלח `ViewFocusEvent focused`), ועם התיקון היא עוברת.
- `flutter test -j 1` על 572 קבצי בדיקה קשורים: כל `test/text_book/view`, כל `test/plugins`, כל `test/tabs`, וכל בדיקה שמייבאת את `text_book_screen.dart` או את `plugin_text_reader_registry.dart`.
  - הענף: 8238 עברו, 18 דולגו, 1 נכשלה. בנוסף הבדיקה החדשה עברה.
  - בסיס (upstream/dev a61eb1476): 8238 עברו, 18 דולגו, 1 נכשלה.
  - הכישלון היחיד זהה בשניהם וקיים לפני השינוי: `plugin_bridge_adapter_test.dart` › "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים". הבדיקה הזו תלויה בהרשאות קבצים, וסביבת הבדיקה רצה כ-root.
- הבדיקה החדשה הועתקה ל-upstream/dev ונכשלה שם (`testFocusEvents` לא ריק), ועוברת בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם. `dart tool/ui_lint_cli.dart` לא מראה הפרות חדשות.

<!-- SUITE -->
