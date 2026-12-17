READY
7690c — מחקר: גרירת כרטיסיות שלנו מול הקוד הגלוי של Chromium (בקשת Y-PLONI ב-#7719). אין שינוי קוד.
מקורות Chromium נקראו בפועל (raw.githubusercontent.com/chromium/chromium/main, 18.12): chrome/browser/ui/views/tabs/dragging/tab_drag_controller.cc, dragging/dragging_tabs_session.cc, tabs/tab.cc, tabs/tab_strip.cc, chrome/browser/ui/accelerator_table.cc. Flutter 3.50.1: gestures/multidrag.dart, events.dart, constants.dart.
הקוד שלנו: upstream/dev 5af2c4187 + ענף #7719 fix/tab-drag-no-activate-7690 @ 286767250 (שורות לפי ראש הענף). cross_window_tab_drag.dart ו-tabs_bloc.dart זהים בין dev לענף.

| התנהגות | Chromium (קובץ:פונקציה) | אצלנו (קובץ:שורה) | פער? | גודל |
|---|---|---|---|---|
| סף תחילת גרירה בעכבר | tab_drag_controller.cc CanStartDrag — kMinimumDragDistance=10 | reading_tab_strip.dart:1077 Draggable רגיל → multidrag.dart _ImmediatePointerState + events.dart computeHitSlop: עכבר = kPrecisePointerHitSlop=1px | כן: גרירה (כולל צילום תצוגה ו-crossWindowDrag.begin) מתחילה בתזוזה של 1px | S |
| Esc מבטל ומחזיר | tab_drag_controller.cc EventTracker::OnEvent (VKEY_ESCAPE→revert) + RevertDrag | אין טיפול ב-Esc ב-reading_tab_strip.dart / cross_window_tab_drag.dart | כן | S–M (תלוי בשורה הבאה) |
| אובדן לכידת עכבר | tab.cc Tab::OnMouseCaptureLost → EndDrag(kCaptureLost) → kCanceled → RevertDrag | reading_tab_strip.dart:1086-1089 onDraggableCanceled → onDroppedOutside → cross_window_tab_drag.dart:547 handleDroppedOutside (במגע יש הבחנה: 1066-1068 touchDrag.canceled) | כן (מקריאת קוד, לא שוחזר): ביטול מצביע אחרי יציאה מהרצועה מטופל כשחרור בחוץ | S |
| הכרטיסיה הנגררת נעשית פעילה | tab.cc OnMousePressed — SelectTab כבר בלחיצה | custom_title_bar.dart:747,1898-1901 בחירה רק בשחרור; tabs_bloc.dart:1866 הנגררת פעילה בסוף הסידור | שונה במכוון (#7690); כרטיסיות שעוברים מעליהן לא נפתחות גם בכרום — זהה אחרי #7719 | — |
| גרירת כמה כרטיסיות נבחרות | tab.cc OnMousePressed (Ctrl/Shift) + dragging_tabs_session.cc MoveAttachedImpl → MoveSelectedTabsTo | reading_tab_strip.dart:1080 data: כרטיסיה אחת; tab_context_menu.dart:111 MoveTab(tab) | כן: יש בחירה מרובה (tabs_state.dart:44) אבל גרירה מזיזה רק אחת | M |
| היסטרזיס מול רעד | dragging_tabs_session.cc MoveAttachedImpl — kHorizontalMoveThreshold=16 DIP | reading_tab_strip.dart:412 _insertIndexFor / 725 insertIndexAt — מתחלף בדיוק באמצע | כן (קוסמטי): רעד סביב האמצע מקפיץ את השכנות | S |
| הנפשת השכנות | dragging_tabs_session.cc LayoutDraggedViewsAt (אנימציית bounds) | reading_tab_strip.dart:659 Transform.translate בלי אנימציה | כן (קוסמטי) | S |
| ניתוק מהרצועה | tab_drag_controller.cc DoesTabStripContain — ±15 אנכי (kVerticalDetachMagnetism), מיידי | reading_tab_strip.dart:41,47,1292 _TearOutGate — 24px לכל צד + 200ms | שונה במכוון (#7121) | — |
| חזרה לרצועה | ContinueDragging/GetDragTargetForPoint | reading_tab_strip.dart:1325 | זהה | — |
| כרטיסיה יחידה / כל הכרטיסיות | tab_drag_controller.cc Drag — is_dragging_all_tabs → RunMoveLoop (החלון זז) | reading_tab_strip.dart:617 draggable רק כשיש >1; #7748 מתיר בחלון משני ורק לחלון קיים; החלון נגרר מהשטח הריק | שונה (החלטת #7123) | M, להחלטה |
| גלילה בקצה | tab_strip.cc (גלילה רק בדגל tab scrolling) | reading_tab_strip.dart:332 רק ברצועה נגללת (אנכית) | זהה בפועל | — |
| שחרור לרצועת חלון אחר במיקום | AttachToNewContext/DragBrowserToNewTabStrip | cross_window_tab_drag.dart:511-521 notifyDragOver→index; in_process_tab_drop.dart:245 | זהה (Windows) | — |
| RTL | מראה של views | reading_tab_strip.dart:405 _flipsForRtl | זהה | — |
| מגע | tab.cc OnGestureEvent — TapDown מתחיל גרירה | requireLongPressToDrag בנייד; כיוון ציר בדסקטופ-מגע (1379) | שונה במכוון | — |
| מקלדת Ctrl+Shift+PgUp/PgDn | chrome/browser/ui/accelerator_table.cc:255-257 IDC_MOVE_TAB_NEXT/PREVIOUS | אין קיצור ואין פריט תפריט | כן, אבל קיצור חדש = מפתח הגדרה חדש (קיצורים ניתנים לעריכה) → OWNER DECISION: new setting | S |

פערים אמיתיים שאפשר לתקן בלי החלטה: סף 10px בעכבר; ביטול מצביע ≠ שחרור בחוץ; Esc (על גבי הקודם); היסטרזיס. בחירה מרובה וכרטיסיה יחידה — להחלטת המתחזקים. קיצור מקלדת — החלטת בעלים (הגדרה חדשה).
BODY.md = טיוטת תגובה ל-PR #7719. אין צילומים (מחקר). אין PR.
