# #7036 — לא מוכן (אין PR)
NEEDS REPORTER: התשובות למייל של 21.12 (otzaria-bot) — בעיקר: מתי הותקנה תעודת השורש/הביניים של אתרוג ב-Windows (certmgr.msc: Trusted Root ו-Intermediate), והאם אוצריא הופעלה מחדש סביב 20:22 ב-8.12. ענף: אין.
מה נבדק עכשיו (מעבר ל-7036s14b): איך כל לקוחות ה-HTTPS של האפליקציה טוענים תעודות ב-Windows, בקוד ה-Dart של Flutter 3.50.1 (dart_revision fa8c1270c3 מ-DEPS של flutter 3.50.1, runtime/bin/security_context_win.cc):
1. עדכון הספרייה, בדיקת עדכוני הספרייה, תוספים (plugin_network_fetch_service/plugin_download_service), עדכון האפליקציה — כולם HttpClient של dart:io על SecurityContext.defaultContext. אין לקוח אחר (אין WinHTTP/Schannel). אז "תוספים מול ספרייה" — אותו מנגנון; ההבדל היחיד הוא שתוסף בתוך WebView2 שמבצע fetch בעצמו עובר דרך Chromium.
2. Dart ב-Windows לא מאמת מול Windows. הוא מעתיק פעם אחת, כשנוצר defaultContext של ה-isolate, את התעודות ממאגרי ROOT/CA/TRUST/MY (משתמש+מחשב) למאגר של BoringSSL (AddCertificatesFromRootStore), ומדלג על תעודות שתוקפן פג.
   מכאן שני הבדלים מוכחים מהקוד מול דפדפן: (א) תעודה שהותקנה ב-Windows אחרי שאוצריא עלתה לא נראית ב-isolate הראשי עד הפעלה מחדש; (ב) אין משיכת ביניים (AIA) — אם המסנן לא שולח את תעודת הביניים והיא לא במאגר CA, מתקבל בדיוק "unable to get local issuer certificate", בזמן שהדפדפן עובד.
3. קובצי ה-PEM בתיקיית התוכנה (assets/ca, kNetfreeCaAssets) נקראים רק בעלייה (loadCerts ב-main.dart) — עריכה שלהם בזמן ריצה לא משפיעה עד הפעלה מחדש. זה מתאים ל"לא עבד, אחרי כמה שעות עבד".
4. אין שינוי בקוד התעודות מאז 0.9.98.3 מלבד faab835dd (#5931, תעודה חסרה לא מפילה עלייה).
מסקנה: אין באג קוד מוכח; ההסבר הסביר (התקנה/עריכה בזמן ריצה, או ביניים חסר) דורש את תשובת המדווח. אם יתברר (ב) — אפשר לשקול לכלול את תעודות אתרוג (החלטת מתחזקים, PEM רשמי). אם (א) — ההמלצה למשתמש: להפעיל מחדש אחרי התקנת תעודה; תיקון אפליקטיבי (רענון ההקשר אחרי CERTIFICATE_VERIFY_FAILED) רק בהחלטת מתחזקים.
אין PR פתוח על #7036.
