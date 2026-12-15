READY
QA בלתי תלוי ל-prbody/ta11-7-fix. לא נוספו קומיטים.
ענף: test/audit-core-ta11-7, ראש 3f0030af0c813d44367af8ee2f337e218303984f (קומיט אחד מעל upstream/dev 04dd3bb51, רק test/core/window_persistence_test.dart).
כותרת PR: בדיקות core: חיזוק בדיקת שחזור גבולות חלון בלי גבולות שמורים
מוטציה חוזרה: הסרת await _window.center() במסלול בלי גבולות שמורים. הבדיקה הישנה עוברת (35/35), החדשה נכשלת (Actual ['setSize']).
"מי משתמש": lib/main.dart:733, נכון. אין בדיקה מקבילה למסלול null-bounds (grep 'center' ב-test/), נכון.
בדיקות (window_persistence_test + window_persistence_metadata_test): בענף 41 עברו, 0 נכשלו; בבסיס 41 עברו, 0 נכשלו. גם בריצה לבד (--plain-name) הבדיקה עוברת.
בדיקה נגד תלות בסדר: current אף פעם לא עובר restoreIfAny בקובץ, ולכן _restoredPhysicalBounds תמיד null.
dart analyze נקי. dart format --set-exit-if-changed נקי (0 changed). הקובץ לא ברשימת testaudit-openprs. לא הוסרו תגי issue.
התנגשויות: merge-tree מול upstream/dev 1b20b6096 נקי; אף אחד מ-92 ה-PR הפתוחים לא נוגע בקובץ.
Flutter 3.50.1 (גרסת ה-CI הנוכחית).
אין החלטות פתוחות. אין צורך בבדיקה חזותית.
