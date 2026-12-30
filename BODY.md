## מה דווח
#8537: תקיעה של 15.6 שניות ב-Windows, כשלשונית תוסף פתוחה. חוט ה-UI עמד בתוך WebView2:
`EmbeddedBrowserWebViewCore::PostWebMessageAsJsonInternal` ← `base::JSONWriter::Write` ← `base::NumberToString` ← `FastDtoa`, מתוך `flutter_inappwebview_windows_plugin.dll`.

## מה בדקתי
1. **מאיפה זה בא.** ב-flutter_inappwebview המוצמד (Otzaria/flutter_inappwebview ‏7db7001ed) הקורא היחיד ל-`PostWebMessageAsJson` הוא `InAppWebView::settleJavaScriptHandler` (`in_app_webview.cpp:4827`): התשובה של `callHandler`. ‏`JavaScriptBridgeMessage::resolution` שם את ה-JSON של התשובה כמו שהוא בתוך ההודעה (`"v":<json>`), ו-WebView2 קורא וכותב מחדש את כל ה-JSON בחוט ה-UI. זה קורה גם כשהתשובה היא `JavaScriptHandlerJsonResult` (מחרוזת JSON מוכנה): הקיצור הזה חוסך רק את הקידוד ב-Dart, לא את העבודה של WebView2. דף מוסתר מקבל את התשובה בדרך אחרת (`settleScript`, ‏ExecuteScript). אירועים לתוסף (`eventSink`) עוברים ב-`evaluateJavascript`, לא בדרך הזו. כלומר בתקיעה הזו זו תשובת RPC (`otzaria_rpc`) לדף תוסף גלוי.
2. **מדידה אמיתית ב-Windows** (windows-2025, ‏WebView2 158.0.4370.61, אפליקציית Flutter 3.50.1 קטנה עם אותו pin של flutter_inappwebview, `InAppWebView` גלוי). נמדדה תשובה אחת: הפער הגדול ביותר בטיימר של Dart כל 4 ms, וזמן הלוך-חזור לחוט ה-Win32 (`Clipboard.hasStrings`). שני המספרים זהים, כי החוטים מאוחדים.

| JSON | Map (כמו היום) | JavaScriptHandlerJsonResult | מחרוזת JSON אחת + JSON.parse בדף | חלקים של 1 MB |
|---|---|---|---|---|
| מספרים 1 MB | 20 ms | 18 | 18 | 16 |
| מספרים 5 MB | 75 | 74 | 74 | 20 |
| מספרים 20 MB | 288 | 286 | 289 | 20 |
| מספרים 50 MB | 701 | 715 | 731 | 27 |
| טקסט עברי 1 MB | 22 | 26 | 26 | 25 |
| טקסט עברי 5 MB | 112 | 107 | 110 | 41 |
| טקסט עברי 20 MB | 433 | 429 | 456 | 44 |
| טקסט עברי 50 MB | 1076 | 1093 | 1130 | 62 |

(הזמן הכולל ב-JS ל-50 MB: ‏1.5–2.3 שניות. הקידוד ב-Dart של 50 MB מספרים: 663 ms. הנתונים הגולמיים למטה.)

מסקנות:
- תשובה אחת של 50 MB עוצרת את ה-UI לפחות משנייה. כדי להגיע ל-15.6 שניות היה צריך תשובה של מאות MB. בדוח הזיכרון הפרטי היה 436 MB, ותשובה כזו לא נכנסת בזה.
- ה"תיקון" שהציע הטריאז' (`JavaScriptHandlerJsonResult` לכל השיטות) לא מקצר את העצירה: 715 מול 701 ms. גם שליחת ה-JSON כמחרוזת אחת לא עוזרת: 731 ms. רק חלוקה לחלקים מורידה את העצירה, וזה כבר שינוי ב-API של התוסף.
- לכן התקיעה **לא שוחזרה** בגודל סביר, ואין כאן תיקון לסיבה.
3. **שיטות שיכולות להחזיר תשובה גדולה** (מהקוד): `fs.readFile` (קובץ שלם מהמרחב של התוסף, עד 100 MB, וב-base64 עוד שליש), `database.query`/`batchQuery` (עד 5000 שורות), `reader.getFixedPageLayout` (תיבות מילים של עמוד, הרבה מספרים עשרוניים), `reader.getSectionTextMap` (עד 2000), `reader.getFixedPagePages` (עד 500), `search.query` (עד 500). ‏`library.getBookContent` מחולקת לעמודים של 5000 תווים.

## מה השינוי
רק מה שחסר בדוח: איזה תוסף, איזו שיטה ומה גודל התשובה.
- `PluginBridgeHandler.encodeReply`: התשובה של `otzaria_rpc` מקודדת ל-JSON כאן, באותו `jsonEncode` שרץ עד עכשיו בתוך flutter_inappwebview (`JavaScriptHandlerJsonResult.encode`), ונשלחת כ-`JavaScriptHandlerJsonResult`, שעובר בלי שינוי בכל הפלטפורמות. הקידוד רץ פעם אחת, כמו קודם, והתוסף מקבל בדיוק אותו JSON (נבדק: null, מספרים גדולים, ‎-0.0, ‏U+2028, ‏`</script>`, עברית).
- `PluginReplySizeLog`: תשובה מעל 4M תווים נרשמת ב-ErrorLogFile ("Large plugin RPC reply") פעם אחת לכל תוסף ושיטה (עד 20 בהפעלה): מזהה התוסף, שם השיטה (רק שם מהקטלוג, אחרת `unknown`), אורך ה-JSON וזמן הקידוד. בלי תוכן ובלי פרמטרים.

כשיהיה דוח עם הרשומה הזו, יהיה אפשר לדעת איזו שיטה ומאיזה גודל, ולתקן אותה (חלוקה לעמודים או מגבלה).

Refs #8537 (נשאר: הסיבה עצמה, אחרי דוח עם הרשומה החדשה)

## בדיקות
- `test/plugins/bridge/plugin_reply_size_log_test.dart` (חדש, 5 בדיקות): ה-JSON שהדף מקבל זהה ל-`jsonEncode` של התשובה; `JavaScriptHandlerJsonResult` עובר בלי שינוי; תשובה גדולה נרשמת פעם אחת לכל תוסף ושיטה, בלי תוכן; שם שיטה שלא בקטלוג נרשם כ-`unknown`; תשובה רגילה לא נרשמת. בבדיקה עצמאית נוספו: ערך שאינו JSON נכשל באותה שגיאה (`JsonUnsupportedObjectError`) שהחבילה הייתה זורקת, ובתוך אותו try שדוחה את ה-Promise בדף; בקשה בלי שיטה (null, לא Map, Map ריק) נרשמת כ-`unknown`; לכל היותר 20 רשומות בהפעלה. ב-dev לא מתקמפל (אין `encodeReply`).
- כל `test/plugins` (327 קבצים, כולל כל מי שמייבא את `plugin_bridge_handler.dart`), `flutter test -j 1`: בענף (`63f0debe1`) 5456 עברו, 17 דולגו, 1 נכשלה; ב-dev (486fd4ace) 5451 עברו, 17 דולגו, 1 נכשלה. ההפרש הוא 5 הבדיקות החדשות. הכישלון זהה בשניהם: `plugin_bridge_adapter_test.dart` "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים", שנכשל כי המכונה רצה כ-root ותיקייה בלי הרשאת כתיבה לא חוסמת אותו.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם. `dart tool/ui_lint_cli.dart` יוצא 0, בלי הפרות חדשות.
- `git merge-tree` מול upstream/dev העדכני (`1276864e5`): נקי. מול 80 ה-PR הפתוחים: אין התנגשות חדשה.

<!-- SUITE -->

<details><summary>נתוני המדידה הגולמיים (windows-2025)</summary>

```
flutter merged threads? platform="Windows Server 2025 Datacenter" 10.0 (Build 26100)
data num1 json=1016742 chars gen=2ms dartEncode=11ms dartEncodeAsString=2ms
RESULT shape=num mb=1 kind=map js=45ms jsParse=0ms ok=true maxDartGap=20ms maxPlatformRoundTrip=20ms wall=46ms error=null
RESULT shape=num mb=1 kind=json js=28ms jsParse=0ms ok=true maxDartGap=18ms maxPlatformRoundTrip=0ms wall=28ms error=null
RESULT shape=num mb=1 kind=string js=28ms jsParse=2ms ok=true maxDartGap=18ms maxPlatformRoundTrip=0ms wall=29ms error=null
RESULT shape=num mb=1 kind=chunks js=33ms jsParse=2ms ok=true maxDartGap=16ms maxPlatformRoundTrip=16ms wall=33ms error=null
data num5 json=5082772 chars gen=6ms dartEncode=76ms dartEncodeAsString=12ms
RESULT shape=num mb=5 kind=map js=201ms jsParse=0ms ok=true maxDartGap=75ms maxPlatformRoundTrip=76ms wall=202ms error=null
RESULT shape=num mb=5 kind=json js=135ms jsParse=0ms ok=true maxDartGap=74ms maxPlatformRoundTrip=75ms wall=135ms error=null
RESULT shape=num mb=5 kind=string js=135ms jsParse=8ms ok=true maxDartGap=74ms maxPlatformRoundTrip=74ms wall=136ms error=null
RESULT shape=num mb=5 kind=chunks js=154ms jsParse=10ms ok=true maxDartGap=20ms maxPlatformRoundTrip=21ms wall=155ms error=null
data num20 json=20332254 chars gen=54ms dartEncode=256ms dartEncodeAsString=57ms
RESULT shape=num mb=20 kind=map js=805ms jsParse=0ms ok=true maxDartGap=288ms maxPlatformRoundTrip=288ms wall=805ms error=null
RESULT shape=num mb=20 kind=json js=539ms jsParse=0ms ok=true maxDartGap=286ms maxPlatformRoundTrip=286ms wall=539ms error=null
RESULT shape=num mb=20 kind=string js=553ms jsParse=34ms ok=true maxDartGap=289ms maxPlatformRoundTrip=290ms wall=554ms error=null
RESULT shape=num mb=20 kind=chunks js=605ms jsParse=40ms ok=true maxDartGap=20ms maxPlatformRoundTrip=19ms wall=605ms error=null
data num50 json=50830859 chars gen=146ms dartEncode=663ms dartEncodeAsString=120ms
RESULT shape=num mb=50 kind=map js=2149ms jsParse=0ms ok=true maxDartGap=701ms maxPlatformRoundTrip=701ms wall=2150ms error=null
RESULT shape=num mb=50 kind=json js=1521ms jsParse=0ms ok=true maxDartGap=715ms maxPlatformRoundTrip=715ms wall=1522ms error=null
RESULT shape=num mb=50 kind=string js=1545ms jsParse=94ms ok=true maxDartGap=731ms maxPlatformRoundTrip=732ms wall=1545ms error=null
RESULT shape=num mb=50 kind=chunks js=1512ms jsParse=111ms ok=true maxDartGap=27ms maxPlatformRoundTrip=27ms wall=1513ms error=null
data text1 json=554638 chars gen=5ms dartEncode=2ms dartEncodeAsString=4ms
RESULT shape=text mb=1 kind=map js=38ms jsParse=0ms ok=true maxDartGap=22ms maxPlatformRoundTrip=22ms wall=38ms error=null
RESULT shape=text mb=1 kind=json js=35ms jsParse=0ms ok=true maxDartGap=26ms maxPlatformRoundTrip=0ms wall=35ms error=null
RESULT shape=text mb=1 kind=string js=36ms jsParse=0ms ok=true maxDartGap=26ms maxPlatformRoundTrip=0ms wall=37ms error=null
RESULT shape=text mb=1 kind=chunks js=44ms jsParse=0ms ok=true maxDartGap=25ms maxPlatformRoundTrip=25ms wall=44ms error=null
data text5 json=2779828 chars gen=29ms dartEncode=18ms dartEncodeAsString=20ms
RESULT shape=text mb=5 kind=map js=190ms jsParse=0ms ok=true maxDartGap=112ms maxPlatformRoundTrip=112ms wall=191ms error=null
RESULT shape=text mb=5 kind=json js=170ms jsParse=0ms ok=true maxDartGap=107ms maxPlatformRoundTrip=107ms wall=171ms error=null
RESULT shape=text mb=5 kind=string js=177ms jsParse=1ms ok=true maxDartGap=110ms maxPlatformRoundTrip=110ms wall=177ms error=null
RESULT shape=text mb=5 kind=chunks js=203ms jsParse=2ms ok=true maxDartGap=41ms maxPlatformRoundTrip=55ms wall=203ms error=null
data text20 json=11152895 chars gen=98ms dartEncode=55ms dartEncodeAsString=95ms
RESULT shape=text mb=20 kind=map js=777ms jsParse=0ms ok=true maxDartGap=433ms maxPlatformRoundTrip=433ms wall=778ms error=null
RESULT shape=text mb=20 kind=json js=717ms jsParse=0ms ok=true maxDartGap=429ms maxPlatformRoundTrip=429ms wall=717ms error=null
RESULT shape=text mb=20 kind=string js=785ms jsParse=7ms ok=true maxDartGap=456ms maxPlatformRoundTrip=457ms wall=786ms error=null
RESULT shape=text mb=20 kind=chunks js=824ms jsParse=7ms ok=true maxDartGap=44ms maxPlatformRoundTrip=55ms wall=825ms error=null
data text50 json=27929395 chars gen=291ms dartEncode=179ms dartEncodeAsString=236ms
RESULT shape=text mb=50 kind=map js=2196ms jsParse=0ms ok=true maxDartGap=1076ms maxPlatformRoundTrip=1076ms wall=2197ms error=null
RESULT shape=text mb=50 kind=json js=2091ms jsParse=0ms ok=true maxDartGap=1093ms maxPlatformRoundTrip=1094ms wall=2091ms error=null
RESULT shape=text mb=50 kind=string js=2129ms jsParse=35ms ok=true maxDartGap=1130ms maxPlatformRoundTrip=1130ms wall=2130ms error=null
RESULT shape=text mb=50 kind=chunks js=2297ms jsParse=40ms ok=true maxDartGap=62ms maxPlatformRoundTrip=64ms wall=2298ms error=null
FINISHED
158.0.4370.61
```
</details>
