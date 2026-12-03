NOT READY
NEEDS REPORT: בדוח 9be4048f (#6557, Windows) — צילום המסך: איזה טקסט בדיוק ג'יבריש (רק "CTRL + L" באנגלית, או גם התווית בעברית), ורשימת הגופנים/גופן Roboto המותקן אם הדוח כולל; בדוח 86f5ce45 (#6524, Linux) — התגובה השלישית (3.12 12:32) ותשובת המדווח ל-fc-list | grep -i roboto.
- אין צילום/דוח מנהל בענן, ו-#6524 קיבל תגובה חדשה היום (3.12 12:32) שלא ניתן לקרוא כאן (api.github.com וגם דף ה-issue חסומים).
- בדיקת הקוד ב-upstream/dev (0cce7d14b): אין שום שימוש ב-Roboto ב-lib/. ה-Tooltip של סרגל הצד (main_window_screen.dart:2181 ו-NavRailItem דרך 4582) מציג Tooltip רגיל עם ShortcutHelper.formatShortcutForDisplay, בלי fontFamily משלו — יורש מ-ThemeData.
- ThemeData לא קובע fontFamily (app_theme_data.dart:117-131); ב-Windows Typography.material2021 בוחר 'Segoe UI', וה-fallback הוא Segoe UI / Noto Sans Hebrew / Arial. לכן ההשערה במייל הבוט (Roboto פגום במחשב) לא נובעת ישירות מהקוד ב-Windows, ובלי הצילום אי אפשר לקבוע מה מוצג ובאיזה גופן.
- התסמין תלוי סביבה (גופנים מותקנים במחשב המדווח) ושני המדווחים התבקשו לבדוק במחשב — ממתינים לתשובתם. לפי NO GUESSING לא נכתב תיקון.
- לא נדחפה עבודה; אין ענף תיקון.
- המלצה: אם הצילום מראה שרק הטקסט הלטיני משובש ושהמדווח מצא Roboto/גופן סמלים מותקן — לבדוק ב-Windows אמיתי אם Flutter בוחר אותו (למשל דרך fallback של Segoe UI); אחרת לתעד ממצא מהדוח ולהחזיר לתור.
