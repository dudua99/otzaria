READY
WINDOWS-CI-CHECK: הצעד "Test compaction and file cleanup on Windows" ב-rust-quality.yml (`--lib -- optimize_ compaction`), במיוחד compaction_keeps_the_segments_a_searcher_still_holds ו-dropping_the_engine_in_the_middle_of_a_compaction_keeps_the_index.
QA בלתי תלוי לתיקוני המנוע של 7783e. לא נמצא באג בקוד, ולא נוספו קומיטים. ערכת התיקונים הסופית היא אותם 0001-0005 (מצורפים) על otzaria_search_engine refactor e5b040a, שהוא עדיין הראש. ראש מקומי 6805377.
כותרת PR: Compaction that does not hold the engine while it merges (Refs Otzaria/otzaria#7783)
ממצא יחיד, תיעוד ולא קוד (BODY תוקן): ה-BODY טען שכתיבה בזמן איחוד "נכשלת מיד, בלי המתנה". דרך FRB זה לא נכון. ‏RustAutoOpaque משתמש ב-tokio::sync::RwLock הוגנת, ולכן קריאה עם &mut שנשלחת בזמן step ממתינה עד סוף הצעד ורק אז נכשלת. כל חיפוש שמגיע אחריה ממתין מאחוריה. באפליקציה יש קריאות &mut שיכולות להגיע באמצע צעד (setEconomyIndexing, disableSemantic, setMagicDictionaryPath). נוסף ל-BODY כלל שילוב: בין begin ל-end לא שולחים &mut, ומחכים בתור עד end. זה לא חוסם את ה-PR למנוע. זה תנאי לשילוב באפליקציה.
נבדק בפועל:
- שגיאה בתוך step: failpoint של tantivy (FieldSerializer::close_term). השגיאה מגיעה ל-step, ‏end מחזיר את ה-writer, אין אובדן, ואיחוד חדש עובד. (מחיקת קבצי סגמנט לא גרמה לשגיאה: המיזוג קורא מהקבצים שכבר פתוחים.)
- מחיקה לפני begin נשמרת. ‏bulk ומיזוגים ברקע לפני begin: תקין. שני מנועים על אותה תיקייה: השני בלי writer (LockBusy), והאיחוד מסתיים. ‏dispose באמצע צעד: אין מצב ביניים, כי ה-drop מחכה לנעילה.
- cargo test --locked --all-targets על הראש הסופי: default 1281/0/42, ‏semantic-mock 1651/0/48. בריצה הראשונה הייתה כשלה ב-perf_manifest (edges_sha256), כי הבנייה המקבילה שלי החליפה את קובץ הבדיקה. בריצה חוזרת עברה.
- fmt נקי. clippy: ב-default 2 אזהרות dead_code שקיימות כבר בבסיס, ב-mock אין.
- עשר בדיקות האיחוד 30/30 ברצף תחת עומס.
- FRB נוצר מחדש בכלים של ה-CI (prebuilt 2.13.0 עם sha256, ‏cargo-expand 1.0.127, ‏Flutter 3.47.7): אין שום diff בחמשת הקבצים שהצעד משווה.
התנגשויות: #123 אין. #125 רק בקבצי FRB שנוצרו (מי שממוזג שני מייצר מחדש). #126 רק CHANGELOG. #124 כבר ממוזג.
לא נבדק: Windows (ה-CI יבדוק). המדידה של ההמתנה לא חזרה על עצמה. האפליקציה לא שונתה.
קבצים: BODY.md (תוקן), 0001-0005 (הסופיים), qa_extra_tests.rs (הבדיקות הנוספות, מקומיות).
