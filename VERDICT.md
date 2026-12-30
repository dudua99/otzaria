READY
אבחון בלבד (Refs #8537), התקיעה לא שוחזרה. ענף fix/plugin-reply-json-hang-8537 @ 5696cf5cbf5563fd9ef87773eddd6707f68b5dfb על dev 486fd4ace, שני קומיטים (בדיקה ותיקון).
כותרת ל-PR: תיקון issue #8537 — רישום תשובת RPC גדולה לתוסף (מזהה, שיטה, גודל)
1. הקורא היחיד ל-PostWebMessageAsJson ב-flutter_inappwebview ‏7db7001ed הוא settleJavaScriptHandler, כלומר תשובת callHandler (otzaria_rpc) לדף תוסף גלוי. ה-JSON נכנס להודעה כמו שהוא, ו-WebView2 קורא וכותב אותו מחדש. זה קורה גם עם JavaScriptHandlerJsonResult.
2. נמדד ב-windows-2025 (WebView2 158, ‏run 52782063042, טבלה ונתונים גולמיים ב-BODY): תשובה אחת של 50 MB עוצרת את ה-UI ל-0.7 שניות (מספרים) או 1.1 שניות (טקסט). JavaScriptHandlerJsonResult ומחרוזת JSON אחת לא מקצרים את העצירה. רק חלוקה ל-1 MB מקצרת (פחות מ-65 ms). ל-15.6 שניות צריך מאות MB, ובדוח היו 436 MB פרטיים. לכן לא נמצאה סיבה, והטריאז' (JavaScriptHandlerJsonResult) לא היה עוזר.
3. השינוי: PluginBridgeHandler.encodeReply מקודד את התשובה (אותו jsonEncode שרץ עד עכשיו בתוך flutter_inappwebview, פעם אחת), ו-PluginReplySizeLog רושם תשובה מעל 4M תווים פעם אחת לכל תוסף ושיטה: מזהה, שיטה מהקטלוג (אחרת unknown), אורך וזמן קידוד. בלי תוכן. התוסף מקבל בדיוק אותו JSON.
בדיקות: test/plugins בענף 5454/17/1 מול dev 5451/17/1. הכישלון זהה בשניהם (בדיקת הרשאת כתיבה שנכשלת כשרצים כ-root). analyze, format ו-ui_lint נקיים. merge-tree מול 82 PR: אין התנגשות.
NEEDS REPORT: בדוח התקיעה הבא, מ-ErrorLogFile: הרשומה "Large plugin RPC reply" (Plugin/Method/ReplyChars). אם אין רשומה כזו, התשובה הייתה קטנה מ-4M תווים, וצריך לחפש רצף של הרבה תשובות בזו אחר זו.
ענף המדידה הזמני tmp/hang8537-probe נמחק. הקוד של המדידה (main.dart + workflow) נמצא ב-prbody/hang8537-fix.
