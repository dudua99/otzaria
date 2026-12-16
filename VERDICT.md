READY
WINDOWS-LOCAL-RECHECK: בניית Release ב-Windows/WebView2 עם תוסף "הדבקה מהלוח" (clipboard.read טרם הוחלטה). לחיצה אחת על "הדבק מהלוח" ← "אשר" ← הלחיצה הזו עצמה צריכה לקרוא את הלוח, בלי "Document is not focused". אם עדיין נכשלת: לתקן את ניסוח ה-BODY ("צריך ללחוץ שוב") ולא לשנות את הצילום הרביעי.
QA בלתי תלוי ל-6988f. ענף fix/plugin-runtime-permission-prompt-6988 @ 3d4403c32 — בלי קומיטים חדשים מה-QA.
כותרת PR: תיקון issue #6988 — הרשאת פעולה כבויה נשאלת ברגע שהתוסף משתמש בה. Refs #6988 (כמו ב-6988dq).
כשל על הבסיס: על c1218babf הבדיקות החדשות לא מתקמפלות (אין returnFocus). כשנתתי לשער הישן פרמטר returnFocus שלא נקרא — "אחרי אשר הפוקוס חוזר..." נכשלת (צפוי ask,focus,respond GRANT; בפועל ask,respond GRANT). בענף: 25/25 בקובץ.
שורש: 5dbb23464 החזיר GRANT מיד אחרי הדיאלוג. התיקון בשער עצמו, רק כשהמשתמש אישר עכשיו; כשל פוקוס נבלע ולא הופך לדחייה. אין דרך קצרה יותר.
רגרסיות שבדקתי: PluginWebViewFocus.request עם timeout לכל קריאה — לא יכול להשאיר את ה-deferral פתוח; ב-Windows requestFocusIfNeeded (MoveFocus רק אם הפוקוס לא ב-WebView). requestKeyboardFocus לא זורק סינכרונית. תוסף רקע לא מעביר returnFocus (אין דף גלוי) — נכון. הרשאה שמורה / "לא עכשיו" לא מזיזים פוקוס (בדיקה).
סיכון שלא ניתן לבדוק ב-Linux: אחרי pop של הדיאלוג Flutter מחזיר פוקוס ל-route שמתחת; אם זה מבקש view focus מהמערכת אחרי MoveFocus — הפוקוס יחזור ל-Flutter. לכן הבדיקה ב-Windows חובה.
בדיקות (test/plugins + plugin_reader_location_keeps_focus_test, ‎-j 1): ענף 4991 עברו/17 דולגו/1 נכשלה; בסיס c1218babf 4989/17/1. אותו כשל ידוע (plugin_bridge_adapter_test, ריצה כ-root).
dart analyze + dart format --set-exit-if-changed: נקי על 3 הקבצים. ui_lint: טבלה זהה לבסיס, 0 חדשות.
התנגשויות: merge-tree מול upstream/dev 161265224 נקי. PR-ים ≥7200 שנוגעים בקבצים: #7405, #7456, #7522 — אין התנגשות (לא מול dev ולא מול הענף).
Issue #6988 פתוח לפי notes/in (api/github.com חסומים כאן, לא רועננה). אין הגדרה חדשה. BODY: עודכנו רק שורת ההתנגשויות ושורת ההוכחה.
