READY
REAL SHOTS NEEDED: לא צולם באפליקציה האמיתית (בניית Linux המלאה עם WPE לא הורצה בריצה הזו); מצבים לצילום ב-BODY.md (הערת REAL SHOTS NEEDED). בדיקת Windows — אצל המתאם.
QA עצמאי לענף של המתאם fix/tap-outside-hit-test-7949 @ 79a2014e3 (בדיקה 234a9cf31, תיקון 79a2014e3) על upstream/dev f4a5074dc. לא נדחפו קומיטים לענף.
כותרת ה-PR: תיקון issue #7949 — לחיצה מחוץ לתפריט פתוח סוגרת אותו. Fixes #7949 (האישו פתוח).
שורש: MouseRegion(opaque: false) ב-MiddleClickAutoScroll מ-25babc85c (6.12) — RenderMouseRegion.hitTest מחזיר super && opaque, ולכן TapRegionSurface מעל העטיפה לא מקבל לחיצות. אומת.
כשל על הבסיס: 2 מ-3 הבדיקות החדשות נכשלות על dev (Expected <1> Actual <0>; פריט ה-MenuAnchor עדיין קיים), השלישית עוברת.
הוכחה במסלול אמיתי (wip/qa-7949 @ 0fa35a97e): SearchDialog תחת MiddleClickAutoScroll כמו ב-app.dart, עכבר, windows — על dev לחיצה על אזור ריק בדיאלוג ועל שדה החיפוש משאירה את תפריט ההיקף פתוח; עם התיקון נסגר והדיאלוג נשאר. (בדיקת הגישוש שלי מ-prbody/7949-fix עברה כי לא כללה את העטיפה.)
1. מה מעל/מאחורי העטיפה: InputModalityScope, MacMenuBar, FrameStatsOverlay, VirtualWindowFrame (DragToResizeArea: הילד ראשון, קצוות השינוי מעליו), AppVirtualWindowFrame — כולם שמים את התוכן ראשון ב-Stack ושכבות מעליו; אין דבר מאחורי העטיפה, ולכן opaque:true לא חוסם כלום. WindowCaptionHitTestScope נמצא בתוך העטיפה — ללא שינוי.
2. מה מתעורר: כל onTapOutside — תפריט ההיקף, MenuAnchor (כ-40 שימושים ב-lib), ו-EditableText בדסקטופ מאבד פוקוס בלחיצת עכבר בחוץ, כמו לפני 6.12. git log מ-6.12: רק 60c4127d6/f99b7b7ed/1848ca741 (#7265) נגעו ב-TapRegion — הקבוצה שלהם כוללת את השדה, ממשיכים לעבוד (938 בדיקות search עברו). TextFieldTapRegion של tab_search_menu (#3485, 5.11) חוזר לפעול כמתוכנן.
3. onExit נשאר (הבדיקה השלישית); המאזין ל-middle-click ול-touch לא השתנה; כל בדיקות middle_click_autoscroll עוברות.
4. opaque:false אחרים (pane_drag_handle, talmud_daf_view, pdf_book_screen ×2): שכבות מקומיות מתחת ל-Material, שמחזיר true בעצמו — לא מסתירים לחיצות בחוץ. adaptive_side_pane.dart כבר מתעד את אותה מלכודת (01bd8cd5c).
5. issues ב-notes/in: רק #7949 (ו-#7265 הסגור). 
סוויטות (flutter test -j 2, 6 תיקיות): ענף 10,569/1/5, dev 10,566/1/5; הכישלון זהה (navigation_repository_test, root קורא קובץ "לא קריא").
analyze/format נקיים; ui_lint יציאה 0. pubspec לא שונה. merge-tree נקי מול dev ומול 37 ה-PR הפתוחים — אין התנגשות חדשה.
