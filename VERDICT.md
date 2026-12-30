READY
המדידה הושלמה. הממצא: ב-Windows ה-view של Flutter לא מקבל 0×0 גם במזעור ממסך מלא. זה סותר את ההנחה של PR #8525.
מה נמדד: Windows אמיתי (GitHub Actions, windows-2025, Flutter 3.50.1, בדיקת integration עם ה-runner ו-window_manager של האפליקציה). אותה בדיקה רצה על הענף fix/layout-swap-5994 @ 483203ac9, על dev (קבצי lib של bcaafd11b) ועוד פעם על הענף. התוצאות זהות בשלוש הריצות.
תרחישים: חלון רגיל + ShowWindow(SW_MINIMIZE); מסך מלא (כמו F11, ‏setFullScreen) ואז ShowWindow(SW_MINIMIZE), ‏WM_SYSCOMMAND SC_MINIMIZE (כמו לחיצה בשורת המשימות), ‏Win+D, ‏windowManager.minimize().
תוצאה במסך מלא + מזעור (3 הדרכים), dev וענף:
- גודל ה-view נשאר 1024×768. לא היה אף שינוי metrics, גם לא רגעי (נרשם כל didChangeMetrics).
- חלון ה-HWND הילד באמת הוקטן ל-0×0 (GetClientRect), כי window_manager לא בולע את SIZE_MINIMIZED במסך מלא וה-runner מזיז את הילד לגודל ה-client.
- המנוע זורק את ה-0×0: Shell::ValidateViewportMetrics (shell/common/shell.cc:167, ‏"If width is zero and the constraints are tight") מחזיר false, ו-OnPlatformViewSetViewportMetrics מתעלם. זהה ב-3.47.7 (0.9.98.3), ב-3.50.1 וב-palmoni5/flutter otzaria-3.50.1-native.2.
- מחזור החיים: inactive ואז hidden, ‏framesEnabled=false. בשחזור: resumed, אותו גודל.
- 0 בניות של ערכת הנושא (SmallWindowBuilder.builder), ‏0 היפוכי צפיפות (AppDensityListener = theme.changed לתוספים), ‏0 בניות של התוכן, ‏0 ‏initState/dispose. זהה ב-dev ובענף.
חלון רגיל + מזעור: ה-view נשאר 1028×749, החלון הילד לא משתנה (window_manager בולע), מחזור החיים inactive בלבד (כמו ב-min30).
windowManager.minimize() במסך מלא: לא עושה כלום (iconic=0).
ביקורת חיובית (מוכיחה שהמונים עובדים): setSize(600×500): ה-view 584×491, בנייה אחת של ערכת הנושא, היפוך צפיפות אחד, 200 dispose + 200 initState; חזרה לגודל רגיל: עוד אחד מכל אחד. זהה ב-dev ובענף.
משמעות ל-#8525: בדרכי המזעור האלה ב-Windows אין מה לתקן, ו-dev כבר לא בונה דבר מחדש. התיקון משפיע רק אם 0×0 מגיע מהמנוע, וב-Windows זה לא קורה (המנוע חוסם 0 עם אילוצים צמודים). המקור של _SelectableAnimatedBuilderState ב-#5994 צריך הסבר אחר (מעבר אמיתי של רוחב/גובה דרך הסף, או מקור שאינו מזעור).
לא נמדד: מכונה עם GPU אמיתי, כמה מסכים או DPI שונים, האפליקציה המלאה עם ספרייה (נמדד עץ שבנוי כמו App: ‏SmallWindowBuilder ‏-> MaterialApp עם AppDensity ‏-> AppDensityListener ‏-> 200 ילדים), התחלה במצב ממוזער.
הבדיקה והזרימה: wip/fs0x0 @ 23e3565b9 (integration_test/fs0x0_probe_windows_test.dart, ‏.github/workflows/tmp_fs0x0.yml). לא ל-PR.
ריצות: 52762550657, ‏52765975883 (עם הביקורת ו-GetClientRect). LOG.txt = שורות FS0X0 של הריצה האחרונה.
ענפים זמניים למחיקה (המחיקה נחסמה כאן): tmp/fs0x0-1798636775, tmp/fs0x0-1798637090, tmp/fs0x0-1798638265, tmp/fs0x0-1798639486.
