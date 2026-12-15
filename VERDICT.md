NOT READY
NEEDS REPORT: דוח חדש באותה חתימה (0xc0000005 flutter_windows.dll+0x1551f, app-signature e7c55b8c…) מגרסה שכוללת את 61f2254e9 (#6850, דיווח קריסה בזמן סגירה) — עם minidump. לבדוק בו: (1) האם הדוח מסומן "קריסה בזמן סגירה" (exitingAt ב-session.lock); (2) מחסנית החוט הקורס מעל FlutterDesktopMessengerSetCallback — איזה מודול קורא לה (flutter_inappwebview_windows / window_manager / runner) ומאיזה destructor או callback; (3) האם ה-engine כבר נהרס (FlutterDesktopMessenger::engine == nullptr). או תשובת המדווח ל-3 השאלות במייל מ-7.12 (פתיחה/סגירה של תוסף? בסגירת התוכנה?).
issue #6842 (SWEEP 14.12 B). פתוח, ללא PR פתוח שמכסה. בדוח המקורי אין errors.txt ואין minidump; רק חתימה.
מה נבדק בקוד (לא ניחוש סיבה — רק מה שאפשר לשלול):
- flutter_windows.cc:443-454 (Flutter 3.50.1): SetCallback עושה FromRef(messenger)->GetEngine()->message_dispatcher() בלי בדיקה ב-release (FML_DCHECK בלבד). קריסה כאן = הרשמה/ביטול handler של ערוץ אחרי שה-engine נותק מה-messenger.
- ~FlutterWindowsEngine מאפס את ה-messenger (SetEngine(nullptr)) לפני Stop(), אבל המסלול הרגיל FlutterDesktopEngineDestroy קורא ל-Stop() לפני delete, כך שמחיקת תוספים ב-Stop() עדיין רואה engine חי. נשאר: קריאה לערוץ מאובייקט שנהרס/מטופל אחרי ה-delete (callback מאוחר, PostTask, destructor סטטי).
- runner (windows/runner/flutter_window.cpp OnDestroy): מאפס את 4 הערוצים לפני flutter_controller_; ל-MethodChannel של ה-client wrapper אין ביטול הרשמה ב-destructor — לא מועמד.
- fork flutter_inappwebview: ב-dev (c5aa84de) ~CustomPlatformView קורא SetMethodCallHandler(nullptr)/SetStreamHandler(nullptr) בלי תנאי — אבל זה נוסף ב-27b212f69 (9.12), אחרי הדוח (7.12, בנייה 0.9.98+99803 עם הפין 4b3ed7333ae2), ולכן לא הסיבה לדוח הזה. אם CustomPlatformView ייהרס אחרי ניתוק ה-engine — זו אותה חתימה; כדאי לשים לב לכך בדוחות חדשים.
- #1224 (סגור) באותו היסט: ICF מקופל, ולכן ההיסט לבדו לא מזהה את המסלול (כפי שכתוב בטריאז').
- אין תיקון ב-dev שאפשר להצביע עליו כסוגר (לא ALREADY FIXED); 61f2254e9 רק מוסיף דיווח.
אין ענף, אין קומיטים, אין push לקוד. אין הגדרה חדשה.
