## מה היה שבור

קריסה (Otzaria/otzaria#8447) כשה-view controller של Flutter נהרס בזמן שיש WebView חי. ה-runner הורס את ה-controller ב-WM_DESTROY, ומה שקורה אז:

```
FlutterDesktopMessengerSetCallback            <- GetEngine() == nullptr
BinaryMessengerImpl::SetMessageHandler
MethodChannel::SetMethodCallHandler(nullptr)
CustomPlatformView::~CustomPlatformView       (custom_platform_view.cc:226)
InAppWebViewManager / ~FlutterInappwebviewWindowsPlugin
FlutterWindowsEngine::Stop()                  (קריאות ההריסה של ה-registrar)
~FlutterWindowsEngine                         (messenger_->SetEngine(nullptr) קודם)
FlutterDesktopViewControllerDestroy <- ~FlutterViewController
```

## סיבת השורש

ב-`~FlutterWindowsEngine` המנוע מנתק את ה-messenger (`messenger_->SetEngine(nullptr)`) ורק אחר כך קורא ל-`Stop()`, שמריץ את קריאות ההריסה של ה-plugins. כך זה גם ב-master של Flutter היום (`flutter_windows_engine.cc`). ה-plugin הורס אז את ה-WebViews, וכל אחד מהם מסיר את ה-handlers של הערוצים שלו: `CustomPlatformView`, `FindInteractionChannelDelegate`, `PrintJobChannelDelegate`, `WebMessageChannel`/`WebMessageListener`, התראות web, in_app_browser ו-headless. ה-C API ניגש אז ל-`GetEngine()->message_dispatcher()` על מנוע null. זו לא רגרסיה של commit מסוים: ההסרה בהורס והסדר במנוע קיימים כך מההתחלה. ה-API של Flutter מסמן את החוזה רק ב-`FML_DCHECK(FlutterDesktopMessengerIsAvailable(...))`, ולכן ב-release זה קורס בשקט.

## התיקון

`EngineBoundMessenger` (קובץ חדש `types/engine_bound_messenger.*`) עוטף את ה-messenger של ה-registrar ומעביר `Send`/`SetMessageHandler` רק כל עוד `FlutterDesktopMessengerIsAvailable`. ה-plugin מקבל את ה-messenger של ה-C API מפונקציית הרישום (`FlutterInappwebviewWindowsPluginCApiRegisterWithRegistrar`), וכל הערוצים שלו עוברים דרך `plugin->messenger` במקום `plugin->registrar->messenger()`. כשהמנוע כבר נותק אין handlers להסיר ואין למי לשלוח, אז הקריאה נזרקת. סגירה רגילה של WebView בזמן שהמנוע רץ עדיין מסירה את ה-handler.

נבחנו שתי אפשרויות:
- (א) דגל "בהריסה" בתחילת `~FlutterInappwebviewWindowsPlugin`: דורש להעביר את הדגל לכל delegate (לחלקם אין מצביע ל-plugin), ומבוסס על סדר ולא על מצב המנוע.
- (ב) `FlutterDesktopMessengerIsAvailable`: בודק בדיוק את התנאי שה-C API דורש. נבחרה (ב), במקום אחד שמכסה את כל הערוצים, כולל `EventSink` ו-`SetStreamHandler(nullptr)` של `CustomPlatformView`.

אפשרות במנוע עצמו (palmoni5/flutter): להחליף את הסדר ב-`~FlutterWindowsEngine` (קודם `Stop()` ואחר כך `SetEngine(nullptr)`). זה לא נעשה כאן: ב-upstream הסדר עדיין כך והחוזה שלו הוא שהקורא בודק זמינות, ושינוי כזה היה נשאר תיקון של הפורק בלבד. לא בדקתי אם יש issue פתוח על כך ב-flutter/flutter.

לא ידוע מי הרס את החלון אצל המדווח: הסגירה הרגילה של אוצריא מסתירה את החלון ומסתיימת ב-TerminateProcess/exit(0). כל DestroyWindow על החלון הראשי מגיע ל-`FlutterWindow::OnDestroy`, שמאפס את ה-controller. לא נמצא מסלול כזה בקוד, וגם לא הומצא אחד. התיקון סוגר את הקריסה בכל מסלול שהורס את ה-controller.

Fixes Otzaria/otzaria#8447

## בדיקות

**בדיקה קבועה** `windows/test/engine_teardown_test.cpp` (רצה ב-ctest של "Windows WebView checks"):
- `EngineTeardown.ViewControllerDestroyWithLiveChannel`: מנוע אמיתי מה-bundle של ה-example, plugin שמחזיק ערוץ ומסיר אותו בהורס, ואז `FlutterDesktopViewControllerDestroy` כמו ה-runner ב-WM_DESTROY.
- `EngineBoundMessenger.ForwardsWhileTheEngineRuns`: סגירה רגילה עדיין מסירה את ה-handler.
- `EngineBoundMessenger.DropsCallsOnceTheEngineIsGone`.

**הרצה על Windows אמיתי** (windows-2025, Flutter 3.44.9, workflow זמני, run 52546315597 ו-52548217513):
- ctest מלא על commit הבדיקה בלבד: 107/108 עוברות. נכשלת רק החדשה: `SEH exception with code 0xc0000005`.
- ctest מלא עם התיקון: 108/108 עוברות.
- אפליקציית Flutter מינימלית עם InAppWebView חי, ו-WM_CLOSE לחלון אחרי onLoadStop (ה-runner של התבנית הורס את החלון ומאפס את ה-controller). 3 הרצות לכל מצב:

| מצב | בסיס 7db7001 | עם התיקון |
|---|---|---|
| WebView בלבד | 3/3 קורס, 0xC000041D | 3/3 יציאה 0 |
| עם WebMessageListener | 3/3 קורס, 0xC000041D | 3/3 יציאה 0 |
| createWebMessageChannel (החזיר null בשלב הזה) | 3/3 קורס | 3/3 יציאה 0 |

ב-cdb על הבסיס: `flutter_windows!FlutterDesktopMessengerSetCallback+0x26` ← `BinaryMessengerImpl::SetMessageHandler` ← `CustomPlatformView::~CustomPlatformView` (custom_platform_view.cc:226) ← `~FlutterInappwebviewWindowsPlugin` ← `FlutterDesktopViewControllerDestroy` ← `~FlutterViewController`. זו אותה מחסנית כמו בדיווח. עם התיקון לא הייתה הפרת גישה.

**בדיקת QA עצמאית** (windows-2025, ‏Flutter 3.50.1 כמו באוצריא, אפליקציה מינימלית ו-WM_CLOSE לחלון אחרי onLoadStop, 3 הרצות לכל מצב, run 52556446442, 52556637509, 52558412419):

| מצב | בסיס 7db7001 | עם התיקון 083f5a886 |
|---|---|---|
| WebView בלבד | 3/3 קורס, 0xC000041D | 3/3 יציאה 0 |
| WebView בלבד, מצב HWND (`FLUTTER_INAPPWEBVIEW_WINDOWS_FORCE_HWND=1`) | 3/3 קורס, 0xC000041D | 3/3 יציאה 0 |
| עם WebMessageListener | 3/3 קורס, 0xC000041D | 3/3 יציאה 0 |
| HeadlessInAppWebView חי | 3/3 קורס, 0xC000041D | 3/3 יציאה 0 |
| סגירה רגילה של WebView, ואחריה WebView חדש (texture ו-HWND) | 3/3 קורס בסגירת החלון | 3/3 יציאה 0 |

בסגירה רגילה של WebView בזמן שהמנוע רץ, ה-handler של הערוץ `com.pichillilorenzo/flutter_inappwebview_<id>` עדיין מוסר: לפני הסגירה קריאה ישירה לערוץ עונה, ואחריה היא מחזירה MissingPluginException. כך גם בבסיס וגם בתיקון, ו-WebView חדש שנפתח אחר כך עונה כרגיל.

ב-cdb על הבסיס עם Flutter 3.50.1 התקבלה אותה מחסנית: `FlutterDesktopMessengerSetCallback+0x26` ← `BinaryMessengerImpl::SetMessageHandler` ← `MethodChannel::SetMethodCallHandler` ← `CustomPlatformView::~CustomPlatformView` (custom_platform_view.cc:226).

ctest native עם Flutter 3.50.1: commit הבדיקה (e3343d6f8) 107/108, ונכשלת רק `engine_teardown_test` (‏SEH 0xc0000005). עם התיקון 108/108.

<!-- SUITE -->
