<!-- NOT READY: אין PR. נדרשת בדיקה ב-Windows (ראו VERDICT.md). -->

## ממצאים לגבי #7679 (יציאה ממסך מלא ב-Windows, החלק העליון של החלון חתוך)

**הקוד בצד האפליקציה.** `FullscreenHelper.toggleFullscreen(context, false)` ‏(`lib/utils/ui/fullscreen_helper.dart`) קורא ל-`setFullScreen(false)` ואחריו ל-`setTitleBarStyle(TitleBarStyle.hidden)`. האפליקציה לא שומרת גבולות ולא משחזרת אותם במעבר הזה. מה שקורה לחלון נקבע בקוד הנייטיבי של `window_manager`, בפורק `Otzaria/window_manager` @ `181407ed0`.

**הקוד הנייטיבי** (`packages/window_manager/windows/window_manager.cpp`, ‏`WindowManager::SetFullScreen`):
- **כניסה.** נשמרים `IsZoomed`, הסגנון ו-`GetWindowRect`. אם החלון היה ממוקסם, הוא לא הופך ל-frameless ולא יוצא ממצב מקסום. החלון מוצב על `rcMonitor`, כלומר כל המסך כולל שורת המשימות.
- **יציאה, כשהחלון עדיין `IsZoomed`.** הסגנון מוחזר, המסגרת מתרעננת, ונשלח `SC_MAXIMIZE`. כשהחלון כבר ממוקסם הפקודה הזו לא משנה כלום, ולכן החלון יכול להישאר בגבולות `rcMonitor`.
- **יציאה מחלון רגיל.** משוחזר `g_frame_before_fullscreen`.
- `WM_NCCALCSIZE` במצב `hidden` וממוקסם (`adjustNCCALCSIZE` ב-`window_manager_plugin.cpp`) מחשב את אזור הלקוח לפי `rcWork`.

**השערה, לא מאומתת.** אחרי מסך מלא שהתחיל מחלון ממוקסם, החלון נשאר ממוקסם אבל בגבולות של כל המסך. השילוב עם `adjustNCCALCSIZE` חותך את שורת הכותרת והטאבים בקצה העליון. את זה אפשר לאמת רק ב-Windows.

**בדיקה מקומית ב-Windows 11:**
1. חלון ממוקסם, עיון עם טאב פתוח, "מסך מלא" ואז "צא ממסך מלא".
2. אותו דבר מחלון רגיל.
3. מסך מלא ואז מעבר למסך הספרייה, שגורם ליציאה אוטומטית.

בכל מקרה לרשום את `GetWindowRect` מול `rcWork`, את `IsZoomed`, והאם הכותרת חתוכה.

**אם ההשערה תאומת**, התיקון שייך לפורק `window_manager` ולא לאפליקציה: ביציאה ממסך מלא שהתחיל ממצב ממוקסם, להחזיר את החלון למקסום אמיתי של שטח העבודה. למשל `ShowWindow(SW_RESTORE)` ואז `SW_MAXIMIZE`, או `SetWindowPos` ל-`rcWork`.

**לשאלה של palmoni5** ("למה בכלל יש לחצן מסך מלא במסך מלא?"): במסך מלא הכפתור כבר במצב יציאה, עם הטולטיפ "צא ממסך מלא" והאייקון `full_screen_minimize` (`custom_title_bar.dart`, ‏`_buildFullscreenCaptionButton`). כפתור ההגדלה/שחזור מוסתר במסך מלא (`app_window_caption.dart`). במסך הספרייה כפתור המסך המלא לא מוצג בכלל, וב-Windows מעבר לספרייה יוצא ממסך מלא אוטומטית (`shouldExitFullscreenOnNavigation`). כנראה זה הכפתור ה"מעוגל" שבצילום של המדווח.

קשור: #7494, הטאבים חתוכים למעלה במסך מלא ב-Windows. ייתכן שהשורש משותף.

Refs #7679
