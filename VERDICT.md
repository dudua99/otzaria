NOT READY
NEEDS REPORT: בדוח d269972e (errors.txt) לחפש רשומה "View window frame (main window)" — השדות clientTop / captionHeight / zoomed / dpi / style מראים אם אחרי היציאה ממסך מלא המסגרת של החלון הראשי לא תאמה (#7011, 73c73bdaf). אם הבנייה המקומית ("-dirty") מלפני 10.12 — הרשומה לא קיימת, ואז רק שאלות למדווח (למטה).

בדיקת קוד על upstream/dev a1ec75174 + window_manager של Otzaria @ 181407ed0. אין תיקון, אין ענף, אין PR (אין דרך לבדוק Windows בענן, ואין ניחושים).
כל דרכי היציאה ממסך מלא באפליקציה עוברות דרך FullscreenHelper.toggleFullscreen(false) (lib/utils/ui/fullscreen_helper.dart): Esc / F11 (keyboard_shortcuts.dart:772,792), כפתור "צא ממסך מלא" (window_fullscreen_top_bar.dart:40, exit_fullscreen_button.dart), כפתור שורת הכותרת (custom_title_bar.dart:429,1085), ניווט לספרייה/מסך אחר (main_window_screen.dart:2468 shouldExitFullscreenOnNavigation), תוספים (plugin_tab_page.dart:862, plugin_bridge_adapter.dart:6204). הסדר תמיד: cubit=false → setFullScreen(false) → setTitleBarStyle(hidden). לא נמצא מסלול שבו מצב Dart (WindowFullscreenCubit / WindowFullscreenTopBarScope) נשאר "מסך מלא" אחרי יציאה.
גם הסימפטום (hit-test במקום הנכון, ריחוף מצייר את ה-X באדום, אבל התמונה מוזזת) מראה שהעץ של Flutter עצמו נכון — כלומר הבעיה היא בהרכבת המשטח/החלון הנייטיבי ולא בפריסה.
מועמדים נייטיביים (מקריאת קוד בלבד, לא מאומתים):
1. window_manager.cpp SetFullScreen(false) כשהחלון היה מוגדל (IsZoomed): אין WM_SIZE עם SIZE_RESTORED, ולכן window_manager_plugin.cpp לא שולח leave-full-screen, לא קורא ForceChildRefresh, ו-last_state נשאר STATE_FULLSCREEN_ENTERED — אירועי maximize/minimize/restore הבאים נבלעים עד SIZE_RESTORED. גם _checkMainFrame של האפליקציה (window_listener.dart:272) לא רץ ביציאה כזו. (המתאם בדק ב-19.12 על 26300@125% שגבולות החלון חוזרים נכון גם ממוגדל — כך שזה לבד לא מסביר.)
2. ForceChildRefresh משתמש ב-GetWindow(GW_CHILD) — הילד הראשון, שאינו בהכרח ה-FLUTTERVIEW.
3. שינוי DPI/מסך בזמן מסך מלא (Win+Shift+חץ, מסך שני): g_frame_before_fullscreen נשמר בקואורדינטות המסך הקודם.
שני הדיווחים (#7881 build 28000, #7679 build 26300) הם מגרסאות Insider של Windows 11 — ייתכן שינוי התנהגות DWM/מסגרת ב-Canary.
שאלות למדווח: (א) קנה מידה (%) ומספר מסכים, והאם החלון היה מוגדל לפני המסך המלא; (ב) איך יצא ממסך מלא (Esc / F11 / הכפתור / מעבר לספרייה) והאם בזמן המסך המלא עבר מסך/שולחן עבודה; (ג) האם הקטנה והגדלה של החלון (או גרירה בקצה) מתקנים את התצוגה.
Refs #7881, #7679, #7494. מומלץ לאחד את הדיון ב-#7679.
