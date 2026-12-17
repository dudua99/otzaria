NOT READY
SERVER: https://otzaria.org/api/plugins?appVersion=… (קטלוג חנות התוספים) — התשובה נחתכת/נכשלת בצד השרת או בדרך אליו (פרוקסי/CDN/מסנן); אין באג באפליקציה.
ראיות: שלושה דיווחים מ-17.12 מאותה גרסה ציבורית 0.9.98+99803 (שעבדה עד אז): JSON קטוע במיקום 317864, "FormatException: Unfinished UTF-8 octet sequence", ו-"HTTP 503". ה-503 הוא סטטוס של השרת עצמו.
ניסוי מקומי (PluginNetworkFetchService האמיתי של upstream/dev 796a8aa69 מול שרת socket גולמי, הקובץ plugin_fetch_truncation_probe_test.dart בענף הזה):
- Content-Length גדול מהגוף שנשלח → ClientException: Connection closed while receiving data
- chunked בלי chunk מסיים → אותה ClientException
- תשובה בלי אורך (Connection: close) שנחתכה באמצע תו → FormatException: Unfinished UTF-8 octet sequence (בדיוק ההודעה בדיווח השני)
- תשובה בלי אורך שנחתכה בגבול תו / chunked שנסגר "תקין" אחרי חיתוך → 200 עם גוף קטוע, בלי שגיאה (= "Unterminated string in JSON" בדיווח הראשון)
כלומר: כשיש לתעבורה מידע על האורך, אוצריא כבר מדווחת על החיתוך. שתי ההודעות שבדיווחים אפשריות רק כשהשרת (או מתווך) שלח תשובה קצרה שנראית שלמה מבחינת HTTP. אין לאוצריא דרך לזהות את זה בלי לדעת את האורך.
גם בגשר (plugin_bridge_adapter._runPluginNetworkFetchStream + createRpcStream ב-plugin_sdk_scripts.dart) אין מגבלת גודל, אין מטמון של גוף, והפענוח של UTF-8 הוא בזרם (utf8.decoder) ולכן תו שמתפצל בין מקטעים מפוענח נכון. גרסה 0.9.98.3 זהה בנתיב הזה.
לא יכולתי למשוך את הקטלוג עצמו: otzaria.org חסום מהסביבה בענן (proxy 403). יש לבדוק מקומית: curl -sSI ו-curl -s 'https://otzaria.org/api/plugins?appVersion=0.9.98' | wc -c כמה פעמים, ולוודא Content-Length/chunked, גודל וסטטוס, ואת יומני השרת מ-17.12 (503).
הכנתי תיקון אופציונלי לתוסף החנות (Otzaria/otzaria-plugins-store, ציבורי), לא נדחף לשום מקום: otzaria-plugins-store-7716.patch — ניסיון חוזר אחד לקטלוג אחרי 1.5 שניות על 5xx / JSON קטוע / FormatException, וכפתור "נסו שוב" גם בשגיאה שאינה ניתוק. בדיקות החנות (npm test): 29 עוברות, 1 נכשלת — זהה לפני ואחרי התיקון (הכישלון קיים מראש: "ordinary boot uses persistent preference while a user edit wins a late response").
אין שינוי קוד באפליקציה, אין ענף fix, ואין צורך בצילומים.
להחלטת הבעלים: לבדוק את השרת; אם רוצים גם את חיזוק החנות, לפתוח PR ב-otzaria-plugins-store עם הפאץ' (ולהעלות את גרסת התוסף).
