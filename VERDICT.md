READY
WINDOWS-CI-CHECK: הצעד "Test compaction and file cleanup on Windows" ב-rust-quality.yml (עכשיו `--lib -- optimize_ compaction`), ובמיוחד compaction_keeps_the_segments_a_searcher_still_holds, compaction_merges_like_optimize ו-dropping_the_engine_in_the_middle_of_a_compaction_keeps_the_index.
מאגר: Otzaria/otzaria_search_engine, בסיס refactor e5b040a (7.6.2, הראש הנוכחי). ענף מקומי feat/compaction-without-engine-lock-7783 @ 7165cac. התיקונים כ-format-patch בענף הזה: 0001 בדיקות, 0002 קוד, 0003 FRB, 0004 תיעוד, 0005 CI. הם גם ב-wip/fix-7783e.
כותרת PR: Compaction that does not hold the engine while it merges (Refs Otzaria/otzaria#7783)
API: beginCompaction()->bool (&mut, קצר), compactionStep()->bool (&self), endCompaction() (&mut, קצר). ‏compaction_pending של האב-טיפוס הוסר, כי begin מחזיר false ולא נוגע בדבר כשאין מה לאחד. ‏optimize לא השתנה, והבחירה (next_compaction) משותפת לשניהם.
מדידה (release, 4 ליבות): ההמתנה הארוכה של חיפוש ירדה מ-888ms ל-125ms (0.88M מסמכים), ומ-3,134ms ל-267ms (2.24M). זמן האיחוד בערך אותו דבר. בשתי הדרכים התוצאה 8 סגמנטים, עם מספר מסמכים זהה.
ההחלטות לבין begin ל-end: כתיבה, commit, optimize ו-openIndexWriter נכשלים מיד עם שגיאה ברורה (בלי המתנה ובלי נעילה הדדית). begin פעמיים: שגיאה. end בלי begin: לא עושה כלום. step בלי begin: שגיאה. אחרי close end לא פותח writer.
בדיקות: 10 חדשות, 100/100 ריצות תחת עומס. fmt ו-clippy (default ו-mock) נקיים. cargo test --all-targets: default 1280/0/42, semantic-mock 1650/0/48 (לפני הבדיקה העשירית, שרצה לבד 100 פעמים).
kill -9 באמצע step נבדק בפועל: 36 סגמנטים ו-880,824 מסמכים נשמרו, וקובץ חלקי אחד נמחק ב-optimize הבא.
FRB: נוצר מחדש ב-2.13.0, ‏cargo-expand 1.0.127 ו-Flutter 3.47.7. יצירה מחדש על הבסיס לא משנה דבר.
התנגשויות: #123 אין. #125: רק קבצי FRB שנוצרו, ומי שממוזג שני מייצר מחדש. #126: רק CHANGELOG.
לא נבדק: Windows (ה-CI יבדוק), שגיאה מוזרקת בתוך step. האפליקציה לא שונתה; השימוש בה דורש החלטה בגלל 89a3260e5 (ראו 7783d).
אין PR. הוא נפתח אחרי QA עצמאי.
