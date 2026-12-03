NOT READY
DECISION — החלק שבתחום האפליקציה כבר מוזג; מה שנותר דורש החלטת מתחזקים על חוזה אירוע + מידע מהמדווח, ונמצא מחוץ לריפו הזה.
פריטים בבקשה ובתגובות מול upstream/dev@a61eb1476:
1. מניעת החלפת לשונית בצביטה בלוח מגע מעל תוסף — בוצע: PR #5618 (f6483e542 בדיקה, 5d9539666 תיקון, מיזוג 8567ea30c). TrackpadTabSwipeRecognizer דוחה מחווה כש-|scale-1| מעל הסף (lib/tabs/utils/trackpad_tab_swipe_recognizer.dart:44), והבדיקות ב-test/tabs/reading_screen_move_tab_state_test.dart מכסות זאת.
2. החלקה רגילה באצבע אחת/בלוח מגע ממשיכה להחליף לשונית — בוצע וכוסה באותו PR.
3. הגעת scale של צביטת לוח מגע לזום ה-JS של התוסף (מצב Texture ב-Windows) — חסר, אך לא בריפו הזה: ב-Otzaria/flutter_inappwebview, גם בקומיט הנעול d56dcc4 וגם ב-HEAD של הפורק (3397be7), onPointerPanZoomUpdate ב-custom_platform_view.dart שולח רק panDelta כגלילה ואין שימוש ב-ev.scale (נבדק כעת בקוד).
4. צד הצרכן: לפי ביקורת yom-chadash (28.11) התוסף Yevamos 0.9.2/0.9.3 מחשב זום רק מ-Touch Events, ומאזין wheel שלו מזיז גם עם ctrlKey — כלומר תרגום צביטה ל-Ctrl+wheel במארח לא יספיק בלי שינוי בתוסף (קוד צד שלישי).
שאלות פתוחות לפני מימוש:
א. איזה חוזה העברת זום מהמארח לתוספים: wheel עם ctrlKey (כמו דפדפנים) או אירוע מפורש ייעודי לתוספים? (החלטת מתחזקים; משפיעה על ממשק התוספים)
ב. מהמדווח: הצביטה על המסך (touchscreen) או על משטח המגע, ובאיזה מצב WebView (Texture/HWND)? למסך מגע אין ראיה לפער במארח.
ג. התיקון עצמו שייך לפורק Otzaria/flutter_inappwebview (העברת scale ב-onPointerPanZoomUpdate) + עדכון הצמדה ב-pubspec, ולתוסף Yevamos אם נבחר Ctrl+wheel.
לא נוצר ענף קוד; אין שינוי ויזואלי. מומלץ: להשאיר את ה-issue פתוח עם Refs ל-#5618, או לסגור את החלק של האפליקציה ולפתוח issue בפורק ה-WebView לחלק (3).
