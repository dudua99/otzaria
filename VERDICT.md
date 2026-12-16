READY
WINDOWS-LOCAL-RECHECK: בניית Release ב-Windows/WebView2 עם אותו תוסף פיתוח "הדבקה מהלוח" (clipboard.read לא מאושרת), פרופיל שבו ההרשאה טרם הוחלטה. לחיצה אחת על "הדבק מהלוח" ← "אשר" ← לבדוק שהלחיצה הזו עצמה קוראת את הלוח, בלי "Document is not focused". אם עדיין נכשלת: לא לשנות את הצילום הרביעי, ולתקן את הניסוח ב-BODY ("צריך ללחוץ שוב").
6988f: תיקון הפוקוס אחרי "אשר" (ממצא בדיקת Windows 16.12), על הענף של 6988d, בלי force.
ענף: fix/plugin-runtime-permission-prompt-6988 @ 3d4403c32 (2 קומיטים חדשים מעל c1218babf; 5 מעל upstream/dev 8e7cad385).
- 469f50c7e בדיקה: אחרי "אשר" הפוקוס חוזר לפני ה-GRANT; בלי שאלה / "לא עכשיו" — הפוקוס לא זז. על c1218babf לא מתקמפלת (אין returnFocus).
- 3d4403c32 תיקון: PluginWebViewPermissionGate.respond מקבל returnFocus, ומחכה לו לפני GRANT רק כשהמשתמש אישר עכשיו בדיאלוג. כשל בפוקוס לא הופך אישור לדחייה. בטאב התוסף: PluginRuntimeDispatcher.requestKeyboardFocus (המסלול הקיים; ב-Windows requestFocusIfNeeded — MoveFocus רק אם הפוקוס לא כבר ב-WebView). תוסף רקע: ללא שינוי (אין דף גלוי).
כותרת PR (נושא קומיט התיקון הראשון, כמו קודם): תיקון issue #6988 — הרשאת פעולה כבויה נשאלת ברגע שהתוסף משתמש בה. Refs #6988.
לא אומת כאן ב-Windows: Linux בלבד. ההנחה (לא נבדקה): Chromium בודק שוב פוקוס מסמך כשתשובת ההרשאה מגיעה; MoveFocus לפני התשובה אמור לספק זאת, אבל סדר ה-IPC בין פוקוס לתשובת ההרשאה לא נמדד.
בדיקות (test/plugins + מייבאי plugin_tab_page/השער/הדיאלוג): ענף 4991/17 דולגו/1 נכשלה; c1218babf 4989/17/1. אותו כישלון ידוע (plugin_bridge_adapter_test, root).
dart analyze + dart format --set-exit-if-changed: נקי על 3 הקבצים. ui_lint: זהה לבסיס.
התנגשויות: merge-tree מול upstream/dev 6693398b7 נקי. מבין 105 ה-PR הפתוחים, רק #7522 ו-#7405 נוגעים באותם קבצים — שניהם בלי התנגשות.
BODY: הוחלף REAL SHOTS בצילומי Windows מ-notes/in/6988-win-shots.md (4 תמונות), בלי סעיף "ממצא חשוב"; נוספה שורה שהצילומים נעשו לפני תיקון הפוקוס. טקסט התמונה הרביעית לא שונה עד הבדיקה החוזרת.
Issue #6988 פתוח, אין PR שמכסה אותו. אין הגדרה חדשה.
