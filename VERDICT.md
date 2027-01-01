READY
QA בלתי תלוי של speed46. לא נדרשו קומיטים נוספים.
ענף: perf/libfilter-0101 @ 417d626ae (על dev ‏8060ec21e; ‏dev הנוכחי 23f98fdfd — merge-tree נקי, אין צורך במיזוג).
כותרת PR: ביצועים: חלונית המפרשים של PDF נבנית מחדש רק כשהקטלוג משתנה, לא בכל אות בסינון הספרייה
Refs: בלי issue (שורת ביצועים speed46).
הוכחה: הבדיקה החדשה נכשלת על dev (Expected 0, Actual 5) ועוברת בענף.
בדיקות -j 1 ‏test/pdf_book + test/personal_notes: ענף 2444/2/0, ‏dev 2443/2/0.
analyze / format / ui_lint --check: נקיים. מול 73 PR פתוחים: אין התנגשות חדשה.
מה בדקתי בקוד:
- context.select נקרא ישירות מתוך build (‏_buildNotesView נקרא ב-build של הפאנל), לא בתוך builder — אין assert של provider.
- ההשוואה של select היא DeepCollectionEquality; ל-Library/Category אין operator == ולכן זו השוואת זהות: קטלוג חדש = בנייה אחת (יש בדיקה).
- כל בנייה של קטלוג (טעינה, רענון, הסתרה, HebrewBooks) יוצרת אובייקט Library חדש או מחזירה את אותו מופע; LibraryState הוא Equatable שמשווה library בזהות, כך שגם ב-dev שינוי במקום באותו מופע לא הגיע לפאנל באופן אמין. אין מקרה שבו המשתמש מאבד עדכון.
- אותו דפוס (select על LibraryBloc?) כבר קיים ב-4 מקומות (text_book_search_screen, search_dialog, reader_plugin_toolbar_actions, pdf_search_screen).
- מצב מסך מלא לא קורא ל-_buildNotesView, אין שינוי שם.
- ספק חסר (LibraryBloc לא קיים): select עם טיפוס nullable מחזיר null, כמו watch.
סעיף 8: אין החלטה שמוסקת מרשימה, אין רצף מהיר, אין חלון שני שמושפע (כל חלון עם bloc משלו), אין אזהרה/מחיקה; עלות לאחרים — רק פחות בניות.
בלי הגדרה חדשה, בלי שינוי חזותי. אין צורך בבדיקה חזותית.
