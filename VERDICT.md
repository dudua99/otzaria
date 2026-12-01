NOT READY
NEEDS REPORT: בדוח f9c02dd7-aeef-4168-a4f9-a95dd8cc4a3b — גרסת WebView2 Runtime שזוהתה (getAvailableVersion, null או מספר), שלב היצירה שנכשל (יצירת environment או controller), HRESULT המלא, ערך WEBVIEW2_BROWSER_EXECUTABLE_FOLDER / מדיניות ארגונית אם קיימים, והאם הופיע קודם מסך "WebView2 חסר". גרסת הדוח 0.9.98+99800 — לבדוק אם כבר כוללת את webview2_creation_diagnostics.
סיבה: השגיאה (0x80070002 ביצירת InAppWebView) נוצרת בתוך המימוש הנייטיבי של WebView2 במחשב המדווח ותלויה בהתקנת ה-Runtime שלו; ב-HEAD כבר קיימים בדיקת Runtime לפני פתיחת תוסף ומסך התקנה. בלי נתוני הדוח אי אפשר לקבוע איזה שלב נכשל (ראו ניתוח yom-chadash 28.11). לפי כלל "אין ניחושים" — לא נכתב קוד.
לא נוצר ענף תיקון.
