NOT READY
WINDOWS-ONLY: בקוד אין נתיב שבו טעינת חנות התוספים מחכה לעדכון הספרייה או לאיחוד האינדקס. הקשר נראה רק ב-WebView2, ולכן אי אפשר לשחזר אותו כאן. פרטים ובדיקה מקומית: למטה וב-BODY.md.
7397r3 (worker 00-C, 16.12). אין ענף, אין קוד. נבדק על upstream/dev 7ebeda0f25.
חדש לעומת 7397s15/7397s15b: קוד החנות נמצא ב-GitHub הציבורי (Otzaria/otzaria-plugins-store @ 2e1d6f3, manifest 2.14.1, כמו אצל המדווח). לכן בדקתי כל קריאה שלה ב-boot מול המטפל במארח:
- index.html, ‏loadPlugins(): מחכה ל-plugin.ready, ואז app.getTheme / app.getLocale / app.getInfo / storage.get, ‏2× (HIDE_INSTALLED, SORT). אחר כך reload(): ‏network.fetchStream ל-otzaria.org/api/plugins ול-store-home, ו-plugin.listInstalled.
- במארח: app.getInfo = PackageInfo בלבד; getTheme/getLocale = Settings בזיכרון; storage.get/set = PluginRegistryRepository.getKV, במסד התוספים (PluginSystemDatabase), קובץ נפרד מ-seforim.db; plugin.listInstalled = _pluginRepo.getAllPlugins, אותו מסד; network.fetchStream = http.Client משלו (PluginNetworkFetchService), בלי תור או שער משותף עם הורדת הספרייה.
- withWindowDependencies מעביר את הדומיינים app/storage/network ישר (plugin_bridge_adapter.dart:718-731). ל-'plugin' הוא מוסיף רק zone.
- onLoadStop (plugin_tab_page.dart:897-994): buildPluginFontFaceCss (גופנים, ‏Isolate.run), PackageInfo, getGrantedPermissionNames (מסד התוספים), pluginBootScript, evaluateJavascript. אין שם DbReadWorker, ‏SqliteDataProvider, ‏LibraryAccessGate, IndexingBloc או מנוע החיפוש.
- LibraryAccessGate סוגר את seforim.db רק לזמן ההחלפה (runExclusive), ולא לאורך כל ההורדה או האיחוד. StartupWorkGate, שמחכה לסוף האינדוקס, דוחה רק את BackgroundSyncInitializer (main_window_screen.dart:1033-1075) ולא שום דבר של התוספים.
- האיחוד עצמו (indexing_repository.dart:1180-1204, _commitIndex ואז index.optimize) רץ ב-Rust דרך FRB. החנות לא קוראת לשום API של otzaria_search_engine.
המסקנה מהקוד: אין המתנה של המארח או של ה-bridge לאיחוד, ולכן אין "תיקון שורש" לכתוב. כל סיבה שאציע (עומס דיסק/CPU על תהליך msedgewebview2, ‏Texture שלא מתעדכן תחת עומס, תשובת otzaria.org איטית) תהיה ניחוש, וזה בדיוק מה שהכלל "בלי ניחושים" אוסר.
למה צריך Windows: ה-WebView וה-Texture של flutter_inappwebview_windows קיימים רק ב-WebView2. כאן (Linux) תוסף נטען דרך WPE, ו-otzaria.org חסום ברשת של הסביבה (403), אז אי אפשר להריץ את החנות עצמה.
WINDOWS-LOCAL-CHECK (build מ-dev, Windows 11, בלי תוסף פעיל בעלייה):
 1. הגדרות > ספרייה > בניית אינדקס מחדש. לחכות ל"מסיים ומאחד את קבצי האינדקס".
 2. להפעיל את חנות התוספים ולפתוח אותה. ב-debug: ‏edge://inspect על ה-WebView.
 3. לרשום: האם LoadingIndicator של המארח מוצג, ומתי הוא יורד (= onLoadStop הסתיים). ב-Console: מתי plugin.ready. ב-Network/בלוג: זמני ה-RPC ‏network.fetchStream. ב-Flutter DevTools: Timeline של ה-UI/raster בזמן האיחוד.
 4. פענוח: מחוון שלא יורד = await ב-onLoadStop (לפי השורה האחרונה בלוג). ‏plugin.ready הגיע אבל fetchStream תקוע = רשת או ה-event sink. הכול הגיע ב-DevTools אבל המסך לבן = Texture/compositor של WebView2 תחת עומס (בעיה של flutter_inappwebview_windows ולא של אוצריא).
אין PR פתוח שמכסה, אין commit ב-dev שמזכיר #7397, ואין החלטת מתחזק.
