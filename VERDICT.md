READY
QA עצמאי של fix/index-size-8533. ראש הענף: 19fa00f31. ‏Refs #8533 (תיקון חלקי: הגידול עצמו במנוע, 007abe70, תלוי בעדכון pin).
כותרת PR: "תיקון issue #8533 — מחיקת קובצי סדר הספרים של האינדקס הישן"

נבדק:
- השמות אומתו במקור המנוע הקודם (otzaria_search_engine 7.6.2 מ-pub.dev): book_order.rs (BOOK_ORDER_FILE, BOOK_NUMBERS_FILE) ו-set_book_order (otzaria_book_order.lock). המנוע החדש (SeforimSearchEngine a4748615) לא משתמש באף אחד מהם.
- הבדיקה של היוצר נכשלת על dev ועוברת בענף.
- נמצא פער ותוקן: מי שכבר הריץ build של dev אחרי #8213 (כמו המדווח) – meta.json ו-.managed.json כבר נמחקו, ולכן התנאי של _foreignIndexFiles לא מתקיים וקובצי הסדר נשארו לתמיד גם עם התיקון. בדיקה 73a298cac (נכשלת לפני), תיקון 08193b025 + 19fa00f31: המחיקה של שלושת השמות ב-removeForeignIndex גם בלי האינדקס. בכוונה לא ב-_foreignIndexFiles, כי lostLibraryIndex (הצעת בנייה בפתיחה) קורא אותה – ההתנהגות שם לא משתנה.
- שאלות סעיף 8: שני חלונות שמוחקים יחד – מחיקת קובץ שכבר נמחק נתפסת ב-catch (debugPrint) כמו קודם. עלות: 3 existsSync בכל פתיחה שבה האינדקס שלנו מוכן. קובץ מוחזק (Windows) – הסימנים של אינדקס ישן נשארים כמו קודם, כך שינסה שוב. תיקייה מותאמת עם קבצים אחרים וסימון אינדקס מוכן מראש – נשארים (בדיקות).
- בדיקות: test/search/seforim/ + startup_auto_reindex + app_paths + release_index_builder_cli: ענף 280/1 דילוג/4 נכשלו; בסיס b7e712da4 ‏278/1/6 (2 = הבדיקות החדשות). 4 הנכשלות זהות: library_index_life ×2 ו-app_paths ×2 בודקות תיקייה מוגנת ב-chmod, שלא חוסם כ-root בקונטיינר. לא קשור לשינוי.
- analyze, format, ui_lint --check נקיים. merge-tree מול upstream/dev נקי; מבין ה-PRs הפתוחים רק #8445 נוגע בקובץ – בלי התנגשות.
- אין שינוי חזותי, אין הגדרה חדשה.
