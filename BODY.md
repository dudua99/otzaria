## test/core/ (חלונות, יומן שגיאות, קישוריות)

## מה השתנה
חמישה קבצי בדיקה ב-test/core/: הוסרו 3 בדיקות כפולות וחוזקו 3 בדיקות שלא היו נכשלות אילו ההתנהגות נשברה. נקראו במלואן 9 קבצים (210 בדיקות): native_incident_context, tab_thumbnail_cache, user_state_corruption_recovery, in_process_tab_drop_close — כולן נשארו; error_log_file, connectivity_status_service, in_process_tab_drop, cross_window_tab_drag, window_persistence — השינויים בטבלה. לא שונה קוד ב-lib/.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | d9555f354 | test/core/error_log_file_test.dart:192 'flushPending בלי רשומות מסתיים מיד' | `ErrorLogFile.flushPending` — 3 קוראים ב-lib (`app_report_collector.dart:207`, `error_log_reader.dart:120`, `window_listener.dart:569`) | השם מבטיח סיום מיידי, אבל הבדיקה רק המתינה ל-flushPending בלי שום expect; גם המתנה של שנייה עברה | אין | חוזקה: רצה ב-fakeAsync ובודקת שה-Future הושלם בלי שעבר זמן. מוטציה: lib/core/error_log_file.dart:201 `if (drain == null) { await Future.delayed(1s); return; }` — הישנה עוברת, החדשה נכשלת |
| 2 | 28d578f4c | test/core/connectivity_status_service_test.dart:447 'אינו ממתין גם כשהבדיקה נמשכת זמן רב' | `ConnectivityStatusService.bootPayload` — plugin_webview_host.dart:997 | bootPayload סינכרונית (מחזירה Map), כך שבדיקה של 30 שניות זהה לבדיקה שלא מסתיימת: אותו מסלול, ובדקה רק isOnline == null | test/core/connectivity_status_service_test.dart:434 'חוזר מיד עם null כשהבדיקה טרם הוכרעה' — אותו קלט, בודקת שלושה שדות | הוסרה — כפילות. מוטציה :103 `isOnline: false` — נכשלות :434 ו-:460 |
| 3 | 3d3c932fc | test/core/windowing/multiview/in_process_tab_drop_test.dart:1113 'חלון אוצריא מחוץ לאזור העבודה (מסך מלא) קולט' | `CrossWindowTabDrag.handleDroppedOutside` / `_outsideWorkArea` — reading_tab_strip וחלונות Dart | הגרירה יצאה מהחלון הראשי אל משבצת 1 — כלומר "שחרור מעל חלון המקור", ושום דבר לא נקלט; נבדק רק שלא נפתח חלון ושלא נרשם ביטול | אין (ההבדל: הראשי מזוהה במשבצת מה-runner, לא ב-HWND) | חוזקה: הגרירה יוצאת מחלון Dart, לראשי רשום יעד, ונבדק שהכרטיסיה נקלטה למקום ההכנסה והוסרה מהמקור. מוטציה: cross_window_tab_drag.dart:632 `_outsideWorkArea => !inWorkArea` — הישנה עוברת, החדשה נכשלת |
| 4 | a7bb8efc7 | test/core/windowing/cross_window_tab_drag_test.dart:237 'שחרור מעל שולחן העבודה פותח חלון והכרטיסיה עוברת' | `handleDroppedOutside` (מסלול פתיחת חלון) | אותו מסלול ואותן שתי בדיקות (חלון נפתח, RemoveTab אחד) | test/core/windowing/cross_window_tab_drag_test.dart:312 'גם הכרטיסיה האחרונה יוצאת לחלון חדש — חלון המקור נשאר על הספרייה' — אותו דבר גם בכרטיסיה אחרונה | הוסרה — כפילות. מוטציה: הסרת removeMovedTabs (:615) — נכשלות :312 ושלוש בדיקות "לחלון חדש" של תיקוני תוסף |
| 5 | a7bb8efc7 | test/core/windowing/cross_window_tab_drag_test.dart:1064 '⚠️ המסירה מקדימה את הקצה ומשאירה נסיעה ללולאת ההזזה' | המסירה המוקדמת למערכת (`_handOffToSystem`, תנאי ב-:291-295) | אותו קלט בדיוק ואותה בדיקה systemDragCalls == 1; הבדיקה השנייה (cursorY > 0) בודקת ערך שהבדיקה עצמה קבעה (20) | :1031 'נסיעה מעלה אל אזור ההתקרבות מוסרת את הגרירה למערכת' (ההסבר עבר אליה כהערה) | הוסרה — כפילות. מוטציה: `&& target.y == 0` בתנאי המסירה — נכשלות :1031 ועוד שלוש בקבוצה |
| 6 | 92a1b3449 | test/core/window_persistence_test.dart:548 'חלון בלי משבצת אינו שומר' | `WindowPersistenceBinding._saveNow` — window_persistence.dart, כל חלון | loadAll נבדק מיד אחרי הטיימר, לפני שהשמירה האסינכרונית יכלה להגיע למסד | אין | חוזקה: חלון שני עם משבצת שומר באותו טיימר, ממתינים לו ול-flushWrites, ונבדק שבמסד רק שורה 2. מוטציה: :514-515,545 `_slot() ?? 1` בלי השמירה מפני null — הישנה עוברת, החדשה נכשלת (Actual: [1, 2]) 3/3 |

## בדיקות
- test/core כולה, בסיס upstream/dev f742cba60 מול הענף: עברו 1537 / דולגו 10 / נכשלו 2 → עברו 1534 / דולגו 10 / נכשלו 2. ההפרש הוא בדיוק 3 הבדיקות שהוסרו. שתי הנכשלות זהות בשני הצדדים (app_paths_test, "תיקיית מסדים מוגנת מכתיבה" — הסביבה רצה כ-root ולכן תיקייה "מוגנת" ניתנת לכתיבה).
- כיסוי (`--coverage test/core`): 17251 שורות מכוסות בבסיס = 17251 בענף, 0 שורות שאבדו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על 5 הקבצים: נקי.
- בדיקה בלתי תלויה: כל שש המוטציות שבטבלה הורצו שוב — בשלוש ההסרות בדיקה שנשארה נכשלת, ובשלושת החיזוקים הבדיקה הישנה עוברת והחדשה נכשלת.
- רק קבצים תחת test/ השתנו; בבדיקות שהוסרו לא היה תג issue.

<!-- SUITE -->
