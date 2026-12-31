READY
QA עצמאי (עובד 00-A, לא הכותב) של refactor/split32-c @ 49f68f606 (על upstream/dev 7c7efc06c, שעדיין ה-dev העדכני). לא נדחפו commit-ים חדשים: לא נמצא מה לתקן.
כותרת: פיצול קבצים ארוכים (split32c) — העברה בלבד.
1. split_check (scripts/split_check.py upstream/dev HEAD): MISSING code 2 / ADDED code 2 = רק שינוי השם ‎_queueDisk → searchFeedbackQueueDisk (הגדרה + קריאה); MISSING imports 0; שמות ברמה העליונה 52→52. השורות שנוספו: import/export בלבד, ובדקתי כל אחת.
2. ספירת הפניות (lib, test, integration_test, tool, בלי שורות import/export) ל-13 השמות הציבוריים שעברו: זהה בכל שם (למשל TextStorage 70=70, RaisedMarkerOverlay 54=54, RenderRaisedMarkerOverlay 30=30, sameLineAnchorRect 8=8); ‎_queueDisk 2 ב-dev = searchFeedbackQueueDisk 2 בענף. אין שם קובץ במחרוזת, ב-workflows, ב-docs או ב-baseline של ui_lint; אין בדיקה שקוראת את הקבצים כטקסט.
3. flutter analyze על כל הפרויקט: נקי. dart format על 6 הקבצים: נקי. ui_lint: יציאה 0, baseline.json לא השתנה.
4. הסוויטה המלאה: בדקתי בעצמי את ריצות ה-CI בפורק — 53009266673 על ה-SHA המדויק 49f68f606 מול 53003773424 על dev 7c7efc06c: כל ה-jobs הצליחו; רסיסים 0-4 בענף 7962/8243/8042/7954/8366 עברו (34/20/38/12/54 דולגו), dev אותו דבר, חוץ מרסיס 2 ב-dev: 8041 עברו + 1 נכשלה (הבדיקה המקרטעת ב-library_index_life_test). Windows: 4757 עברו, 7 דולגו בשניהם.
   מקומית: 158 הקבצים שמזכירים את הקבצים שנגעו בהם: ענף +3858 ~14 -10 = dev +3858 ~14 -10, אותן נפילות בשמן (קובצי עזר בלי main שנכללו ברשימה, ובדיקות הרשאות שנכשלות כ-root).
merge-tree: נקי מול dev; אף אחד מ-74 ה-PR הפתוחים לא נוגע בקבצים, ואין קונפליקט חדש; נקי גם מול refactor/split31-a..e, split32-a, split32-b, split-join-2912, perf/indexing-3112-b.
עלייה: import חדשים רק בין הקבצים של אותה תיקייה (raised_markers ↔ raised_marker_overlay, search_feedback_queue ↔ search_feedback_disk_queue); אין חבילה כבדה חדשה בנתיב של main.dart. את ההפעלה תחת Xvfb לא חזרתי עליה (הכותב דיווח שהאפליקציה עולה ו-RaisedMarkerOverlay מצויר כמו ב-dev).
שאלות סעיף 8 של QA.md: לא רלוונטיות לשינוי של העברה בלבד (אין החלטה, אין סדר אסינכרוני, אין מאזין חדש).
הערה קטנה (לא חוסמת): ההערה שבראש search_engine_types.dart ("Their JSON, enum names ... do not rename") נשארה רק שם; הטיפוסים שעברו הם קלט של בניית האינדקס ולא נשמרים בכרטיסיות, כך שאין צורך להעתיק אותה.
ענף זמני של הכותב tmp/split32c-probe בפורק — למחוק.
אין צורך בבדיקה ויזואלית מקומית: העברה בלבד.
