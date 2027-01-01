READY
QA עצמאי של prbody/mrg8144-fix: המיזוג של dev אל #8144 (עבור למפרש, #8126). לא נמצאה תקלה, ולא הוספתי commits.
ענף: wip/mrg8144 @ 6c5b52e05b. זה fast-forward של ראש ה-PR (feat/jump-to-commentator-8126 @ 3f217aee9), ו-dev b4e7207779 כבר בתוכו. כותרת ה-PR לא משתנה. Fixes #8126.
המיזוג: ב-splited_view_screen.dart נלקח הקובץ של dev, ונוספה שורה אחת (commentatorJumpRequests). לפני המיזוג חובר הכפתור ב-PR רק במסך הזה. עכשיו ReaderCommentaryPane מעביר אותו רק כש-showSplitView=false. צורת הדף ודף הגמרא לא מעבירים showSplitView, ולכן מקבלים את ברירת המחדל true ונשארים בלי כפתור, כמו קודם. בכל מסך בקר משלו (page_shape, splited_view, talmud_daf), ולכן אין מצב ששני קוראים מגיבים לאותה לחיצה.
הבדיקה החדשה (splited_view_commentator_jump_test): על 507325e49, בלי שינויי הבקר, היא לא מתקמפלת. עם הבקר ובלי החיבור ב-ReaderCommentaryPane וב-splited_view_screen היא נכשלת (Expected: not null, Actual: null). בענף היא עוברת.
בדיקות (-j 2, test/text_book test/widgets/lists test/tzurat_hadaf): בענף 5,195 עברו, 9 דולגו, 0 נכשלו. ב-dev b4e7207779: 5,182 עברו, 9 דולגו, 0 נכשלו. ההפרש (13) הוא הבדיקות החדשות שבתיקיות האלה. test/book_common/utils/commentator_group_builder_test.dart: בענף 18, ב-dev 15. כל 6 קבצי הבדיקה של הענף: 31 עברו.
dart analyze ו-dart format על 17 הקבצים שהענף נוגע בהם: נקיים. ui_lint --check: 0 חדשות. pubspec.lock לא נגע.
merge-tree מול dev החדש b818cdd39: נקי. מול 58 PRs פתוחים (refs/pull/N/merge): אין התנגשות חדשה.
סעיף 8 של QA.md: החלטה מתוך רשימה: אין. רצף מהיר: כל לחיצה מקבלת מזהה חדש מהמונה של scrollToCommentary, וה-listener מטפל בה מיד. חלון שני: כרטיסייה שעוברת חלון מקבלת מסך ובקר חדשים, ולכן אין מצב משותף. אזהרה = פעולה: אין. עלות לאחרים: listener אחד לכל CombinedView, והוא מופעל רק בלחיצה על הכפתור. מצב שהשתנה בזמן סגירה: הבקשה לא חוזרת כשהקורא נבנה מחדש (ValueNotifier מודיע רק על שינוי).
BODY.md: הגוף של המחבר, ועוד שורת QA בסעיף המיזוג ושורת <!-- SUITE -->. לא היה בו.
צילומים: לא צילמתי מחדש. כמו שהמחבר כתב, ייתכן שמסגרת החלונית ב"אחרי" של מפרשים בצד נראית עכשיו אחרת (#8606). רצוי לצלם מחדש באפליקציה אמיתית לפני שמעדכנים את גוף ה-PR.
הצעד הבא אצל המתאם: להעביר את wip/mrg8144 אל ה-PR. ראש ה-PR הוא 3f217aee9, ולכן זה fast-forward בלי force.
