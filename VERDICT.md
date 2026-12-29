READY
NEEDS LIBRARY MERGE: dudua99/flutter_inappwebview fix/engine-teardown-messenger-8447 @ 083f5a886 (מעל Otzaria/flutter_inappwebview master 7db7001, ה-pin של dev). PR אל Otzaria/flutter_inappwebview, ואחריו קידום ה-pin באוצריא.
כותרת PR: תיקון Otzaria/otzaria#8447 — אין גישה ל-messenger אחרי שהמנוע ניתק אותו
קומיטים: e3343d6f8 בדיקה (נכשלת: AV 0xc0000005 במנוע אמיתי), 3c5fea1b7 התיקון, 083f5a886 העברת שורת CHANGELOG לסוף הרשימה כדי לא להתנגש עם #92.
שורש: ב-~FlutterWindowsEngine קודם SetEngine(nullptr) ואחר כך Stop() (זהה ב-master של Flutter). ה-plugin מסיר handlers בהורסים של ה-WebViews, ולכן FlutterDesktopMessengerSetCallback ניגש למנוע null.
תיקון: EngineBoundMessenger, אפשרות (ב) FlutterDesktopMessengerIsAvailable, במקום אחד לכל הערוצים (plugin->messenger). אפשרות (א), דגל בהורס של ה-plugin, נדחתה. השינוי במנוע רק מתואר ב-BODY.
שוחזר על Windows אמיתי (runs 52546315597, 52548217513 ב-dudua99/otzaria): בבסיס 9/9 הרצות קרסו (0xC000041D), ומחסנית cdb זהה לדיווח (~CustomPlatformView cc:226). עם התיקון 9/9 יצאו ב-0.
ctest native: commit הבדיקה 107/108 (רק החדשה נכשלת), התיקון 108/108.
התנגשויות: merge-tree נקי מול ה-PRs הפתוחים #92 ו-#93.
לא ידוע מי הורס את החלון אצל המדווח. לא נמצא מסלול DestroyWindow בקוד, וגם לא הומצא אחד. התיקון מכסה כל מסלול שמגיע ל-~FlutterViewController.
ניקוי שנחסם כאן (ה-proxy חוסם מחיקת ענפים), נא למחוק: tmp/crash8447-1798556100 ב-dudua99/otzaria, ו-fix/windows-engine-teardown-8447 (גרסה קודמת שהוחלפה) ב-dudua99/flutter_inappwebview.
אין שינוי חזותי ואין הגדרה חדשה.
