NOT READY
כבר ממומש ב-upstream/dev — אין מה לתקן (issue #6019, הצעה: פתיחת כרטיסיות הצד בריחוף עכבר כמו בכרום).
ראיה: הקומיט 1288e6009 (7.11.2026, ‏#4092 "float collapsed reading tabs on hover") הוסיף ל-lib/navigation/view/reading_tabs_side_panel.dart
MouseRegion שמרחיב את העמודה המכווצת בריחוף עכבר (אחרי השהיה AppTokens.animNormal), מציג אותה צפה מעל התוכן בלי להזיז אותו,
ולחיצה על כפתור ההרחבה נועצת את ההעדפה. ההרחבה מכוונת רק ל-PointerDeviceKind.mouse (לא מגע/trackpad).
אימות אמיתי: test/navigation/reading_tabs_side_panel_hover_test.dart על upstream/dev 9f63ecafc — ‏20 עברו, 0 נכשלו, 0 דולגו (Flutter 3.47.9).
תואם לבדיקה הטכנית של yom-chadash בשרשור (28.11, dev@48c441b8c).
מספר הגרסה ב-pubspec לא השתנה (0.9.98+99803 גם בדיווח וגם ב-dev), לכן אי אפשר לדעת מהטקסט אם הבנייה של המדווח כללה את #4092.
המלצה: לסגור את ה-issue כ"ממומש ב-#4092" (או לבקש מהמדווח לאשר בבנייה עדכנית). לא נוצר ענף תיקון ולא נדחף קוד.
אין הגדרה חדשה; אין קונפליקטים (אין שינוי).
