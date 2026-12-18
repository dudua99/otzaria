READY
QA בלתי תלוי לענף המאוחד: test/audit-ta13 — ראש e1a4a8484 (לא נוספו קומיטים; אין מה לתקן).
כותרת PR: בדיקות find_ref ו-semantic_search: הסרת כפולות וחיזוק בדיקות שתלויות בסדר ההרצה
הסרות (3 מתוך 3, כולן עם מוטציה): find_ref_debounce — מחיקת בדיקת emit.isDone/generation אחרי ה-debounce ב-find_ref_bloc.dart → 2 בדיקות שנשארו נכשלות (גם המקבילה "כל הקלדה מבטלת…"); restartable→sequential כפי שבגוף ה-PR — נבדק בעקיפין (אותו מסלול). find_ref_open_result — הסרת lastOpened?.index → המקבילה "תוצאת ספר בלבד אינה בוחרת דבר" נכשלת. semantic_model_catalog — הוספת _refreshCatalog() ל-refresh() → 4 נכשלות כולל המקבילה; ביטול שער isOfflineMode → "switching offline…" נכשלת.
חיזוקים (2): initialSearchMode==null→true — הישנה (לבדה) עוברת, החדשה נכשלת; "בלי מצב מבוקש" הישנה נכשלת לבדה, החדשה עוברת. כל הקובץ: 178/0/0 עם teardown החדש.
"מי משתמש היום": FindRefBloc ב-window_scope_providers.dart:201; refresh() ב-semantic_search_bloc.dart:77 ו-semantic_results_source.dart:71; book_open_coordinator נטען מ-9 קבצי lib — אומת.
ספירות שוחזרו: test/find_ref+test/semantic_search עם --coverage — dev a30fecf4d 1954/6/1, ענף 1951/6/1 (הכשל: semantic_models_test "מחיקה שנכשלה באמצע…", root, זהה).
כיסוי: dev 24885, ענף 24884 — שורה אחת (attached_find_ref_worker.dart:337, isolate, ביטול בקשה בתור בזמן release) לא כוסתה בהרצה המלאה; שום קובץ שהשתנה לא מגיע אליה; 7 קבצי הבדיקה של ה-worker הורצו על הענף 3 פעמים — מכוסה בכל השלוש. תזמון, לא אובדן. תוקן הניסוח ב-BODY.md (במקום "0 שורות").
analyze + format נקיים ב-4 הקבצים; רק test/; אין קובץ מרשימת ה-PR-ים הפתוחים; אין תגיות issue בשורות שהוסרו.
dev זז ל-12f37c22c: git merge-tree נקי, אין צורך במיזוג.
