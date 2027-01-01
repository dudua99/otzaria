## מה היה שבור
הערה בספר אישי שהקובץ שלו חסר (הועבר, נמחק, או שהכונן מנותק) מוצגת במסך ההערות כ"הספר אינו זמין, והמיקום לא נבדק", ויש לה כפתור למיקום מחדש. כשמקלידים שם מספר שורה, ההזזה הצליחה בלי שום בדיקה:
- ההערה קיבלה את השורה שהוקלדה, בלי טקסט לבדוק מולו.
- כותרת ההערה (displayTitle) התרוקנה, ונשארה ריקה גם אחרי שהקובץ חזר.
- הראיות (evidence) נמחקו. הן מה שמבדיל בין ספרים אישיים באותו שם.

כך ההזזה דרסה את המיקום המאומת שהמערכת שומרת בכוונה בזמן שהספר אינו זמין.

## הסיבה
`_bookForPlace` (‏lib/personal_notes/repository/personal_notes_repository.dart) נועד לדחות קביעת מיקום כשאין טקסט. הוא דחה רק `loadFailed`. קובץ חסר של ספר אישי מחזיר `bookUnavailable` עם תוכן ריק (`_loadSourceBookText`), ולכן `moveNote` המשיך מול ספר ריק. הדחייה נוספה ב-0214a7037 (#8335) רק ל-`loadFailed`. לפני כן כל כישלון קריאה החזיר '' והמשיך.

## התיקון
כל טקסט חסר (`loadFailed` או `bookUnavailable`) נדחה באותה הודעה שכבר קיימת: "לא ניתן לקרוא כעת את טקסט הספר, ולכן מקום ההערה אינו ידוע". המיקום השמור נשאר, וכשהקובץ חוזר ההערה מוצגת במקומה. עוגן PDF (לפי עמוד) לא משתנה.

אותה דחייה חלה על כל מי שמשתמש ב-`_bookForPlace`: יצירת הערה עם שורה, הזזה, מיקום מחדש וקביעת מיקום (גם מתוסף). בכולם, ספר שאינו זמין היה מקבל מספר שורה בלי בדיקה.

הודעת הדחייה: `NotesMessages.noteRepositionFailed` הדפיס את `error.toString()`, ולכן מול `StateError` המשתמש ראה "שינוי מיקום ההערה נכשל: Bad state: לא ניתן לקרוא…". עכשיו מוצג רק הטקסט של השגיאה. זה משפיע גם על מסך ה-PDF, שמשתמש באותה הודעה.

בנוסף, קומיט נפרד של שורה אחת: `test/tzurat_hadaf/daf_selection_actions_test.dart` משתמש ב-`DafBookLayout.pairs`, שהוסר ב-#8577, ולכן הקובץ לא מתקמפל על dev. ההחלפה ל-`cover` נשארת רק עד שיתמזג #8584 או #8690.

תקלה שנכנסה ב-#8335 (אין לה issue).

## בדיקות
- בדיקה חדשה ב-`test/personal_notes/personal_notes_file_backed_book_test.dart`: הזזה כשהקובץ חסר נדחית, וההערה במסד לא משתנה. על dev היא נכשלת (‏+10 -1 בקובץ). בענף: עוברת.
- בדיקה שנייה באותו קובץ: ההודעה שהמשתמש רואה אחרי הדחייה היא "שינוי מיקום ההערה נכשל: לא ניתן לקרוא כעת את טקסט הספר…", בלי "Bad state". לפני התיקון של ההודעה היא נכשלה (‏+12 -1). בענף כל הקובץ עובר (‏+13).
- בדיקות קשורות (`flutter test -j 1`): test/personal_notes, test/book_common/text_anchor, link_anchor_markers_test, test/text_book/utils, simple_text_viewer_notes_sync_test, test/plugins/bridge, test/tzurat_hadaf, pdf_personal_note_viewer_test, script_boundaries_integration_test, backup_import_merge_service_test, remove_punctuation_word_separation_test, workspace_bloc_test, personal_tools_responsive_test, app_tokens_border_widths_test.
  - ענף: ‎+4361 ~11 -1
  - dev ‏1c6c0fe91: ‎+4322 ~11 -2
  - הכישלון המשותף הוא `plugin_bridge_adapter_test` ("כשל באמצע הכתיבה"), בדיקת הרשאות שנכשלת רק כשמריצים כ-root. הכישלון הנוסף ב-dev: `daf_selection_actions_test` לא מתקמפל (37 בדיקות). ‏39 = 37 + שתי הבדיקות החדשות.
- ‏`dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם. ‏`ui_lint`: אין הפרות חדשות.
<!-- SUITE -->
