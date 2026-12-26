READY
QA בלתי תלוי (T3) של prbody/ta1c-g-fix — ענף test/audit-ta1c @ 9b55a6ffc (7 קומיטים, T1). אין קומיטי תיקון.
כותרת: בדיקות ספרי טקסט: הסרת כפולות וחיזוק בדיקות חלשות (גלילה, מפרשים נוספים, סנכרון צורת הדף, הערות במפרש)
1. הסרות ואיחודים (שורות 1,2,5,6,7,8): קראתי כל בדיקה שהוסרה מול המקבילה; כל המוטציות שוחזרו בענף —
   bloc: השידור הראשון רק דרך הטיימר → :203 (+2) נכשלות; התעלמות מתזוזה של שורה אחת → :144 נכשלת.
   page_shape: glideDelta → abs() → :218 נכשלת; shouldRebuildReader משווה טקסט מסומן → 3 בדיקות ב-visible_indices_rebuild_gate_test; שינוי תוכן → false → page_shape_selection_rebuild_test:68; createPersonalNote שולח גם StartCreatingPersonalNote → הבדיקה המאוחדת נכשלת.
   (במצב רגיל shouldDispatchVisibleIndicesNow מחזירה תמיד true, ולכן ההפסקות בין הפרצים בבדיקה שאוחדה לא שינו מסלול.)
2. חיזוקים (3,4): _refresh.add(null) נמחק — הקובץ הישן עובר 17/17, החדש נכשל; targetIndexFor בוחר את הקרוב מבין הקודם והבא — הבדיקה הישנה עוברת, החדשה נכשלת.
3. "מי משתמש היום" נכון; נוסף קורא שחסר ל-shouldRebuildReader (text_book_screen.dart:990) ב-BODY.
4. test/text_book/*.dart + bloc + view/page_shape: בסיס f742cba60 860/0/0 → ענף 854/0/0 (שוחזר בדיוק).
   כיסוי בריצה שלי: 30714 → 30741; 5 שורות אבדו — app_paths.dart:1026-1030 (מכוסות ב-test/core, נבדק ב-lcov) ו-tantivy_data_provider.dart:619 (תזמון). זה מתאים להסבר של T1 שהשורות האלה תלויות בעבודת רקע; המספרים משתנים בין ריצות (אצל T1 35, אצלי 5).
5. analyze/format נקי על 4 הקבצים; merge-tree מול upstream/dev נקי; רק test/; אין תגי issue בשורות שהוסרו; אין PR פתוח שנוגע בקבצים.
