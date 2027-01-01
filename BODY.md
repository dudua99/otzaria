## מה היה שבור
הערה אישית על מילה שהסוגר הפותח שלה כתוב **לפני** תגית עיצוב, למשל `(<b>שלום</b>) עולם`, נשמרה ומסומנת בלי הסוגר הפותח: `שלום)` במקום `(שלום)`. הסוגר הסוגר, שנמצא אחרי `</b>`, כן נשמר, ולכן העוגן יצא לא סימטרי.

## הסיבה
`withAnchorEdges` (‏lib/personal_notes/utils/note_anchor_utils.dart) מחזיר לטווח העוגן את הפיסוק שבקצות הבחירה. בצד הסוגר הוא מדלג על תגית נסגרת שצמודה לסוף המילה, ובצד הפותח לא דילג על תגית נפתחת. הפונקציה נוספה ב-0214a7037 (עיגון טקסט משותף, #8335). הבדיקה עוברת על dev שלפני המיזוג (`da5d68f68^1`), ולכן זו רגרסיה של #8335.

## התיקון
אותו דילוג בכיוון ההפוך: לפני שבודקים את הסימן הפותח, מדלגים אחורה על תגית פותחת (לא `</`) שצמודה לתחילת המילה. טקסט רגיל (`plainText`) לא משתנה.

בנוסף, קומיט נפרד של שורה אחת: `test/tzurat_hadaf/daf_selection_actions_test.dart` משתמש ב-`DafBookLayout.pairs`, שהוסר ב-#8577, ולכן הקובץ לא מתקמפל על dev. ההחלפה ל-`cover` נשארת רק עד שיתמזג #8584 או #8690.

תקלה שנכנסה ב-#8335 (אין לה issue).

## בדיקות
- בדיקה חדשה ב-`test/personal_notes/note_anchor_utils_test.dart`: `(<b>שלום</b>) עולם` ו-`<b>(שלום)</b> עולם`. על dev היא נכשלת (`Actual: שלום)`, ‏+27 -1). בענף: ‏+28.
- בדיקות קשורות (`flutter test -j 1`): test/personal_notes, test/book_common/text_anchor, link_anchor_markers_test, test/text_book/utils, simple_text_viewer_notes_sync_test, test/plugins/bridge, script_boundaries_integration_test, backup_import_merge_service_test, remove_punctuation_word_separation_test, test/tzurat_hadaf.
  - ענף: ‎+4086 ~11 -1
  - dev ‏1c6c0fe91: ‎+4048 ~11 -2
  - הכישלון המשותף הוא `plugin_bridge_adapter_test` ("כשל באמצע הכתיבה"), בדיקת הרשאות שנכשלת רק כשמריצים כ-root. הכישלון הנוסף ב-dev: `daf_selection_actions_test` לא מתקמפל (37 בדיקות, בענף הן עוברות). ‏38 = 37 + הבדיקה החדשה.
- ‏`dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם.
<!-- SUITE -->
