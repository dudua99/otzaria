## מדידה ב-Windows: מסך מלא ואז מזעור (בשביל PR #8525)

Windows אמיתי (GitHub Actions, windows-2025, Flutter 3.50.1), בדיקת integration שרצה עם ה-runner ועם window_manager של האפליקציה. מזעור דרך Win32 (ShowWindow, ‏WM_SYSCOMMAND) ודרך Win+D. אותה בדיקה על dev (bcaafd11b) ועל fix/layout-swap-5994 @ 483203ac9.

| תרחיש | גודל ה-view (dev / ענף) | HWND ילד | מחזור חיים | בניות ערכת נושא | theme.changed (היפוך צפיפות) | dispose |
|---|---|---|---|---|---|---|
| חלון רגיל, SW_MINIMIZE | 1028×749 / 1028×749 | 1028×749 | inactive | 0 / 0 | 0 / 0 | 0 / 0 |
| מסך מלא, SW_MINIMIZE | 1024×768 / 1024×768 | 0×0 | hidden, ‏framesEnabled=false | 0 / 0 | 0 / 0 | 0 / 0 |
| מסך מלא, SC_MINIMIZE (שורת המשימות) | 1024×768 / 1024×768 | 0×0 | hidden | 0 / 0 | 0 / 0 | 0 / 0 |
| מסך מלא, Win+D | 1024×768 / 1024×768 | 0×0 | hidden | 0 / 0 | 0 / 0 | 0 / 0 |
| מסך מלא, windowManager.minimize() | לא ממוזער (iconic=0) | | resumed | 0 / 0 | 0 / 0 | 0 / 0 |
| ביקורת: setSize(600×500) ובחזרה | 584×491 ואז 1028×779 | | resumed | 2 / 2 | 2 / 2 | 400 / 400 |

- ה-view לא מקבל 0×0 בשום תרחיש, גם לא לרגע (כל didChangeMetrics נרשם).
- במסך מלא window_manager לא בולע את SIZE_MINIMIZED, וה-runner באמת מקטין את חלון ה-HWND של Flutter ל-0×0. המנוע זורק את הגודל הזה: `Shell::ValidateViewportMetrics` ב-shell/common/shell.cc (שורה 167, רוחב 0 עם אילוצים צמודים = metrics לא תקינים) ו-`OnPlatformViewSetViewportMetrics` מתעלם. אותו קוד ב-3.47.7, ב-3.50.1 וב-otzaria-3.50.1-native.2.
- מה שכן מגיע: `WM_SIZE` של 0×0 מסמן את ה-view מוסתר (flutter_window.cc:607), ולכן מחזור החיים hidden והפריימים נעצרים.
- התוצאה זהה ב-dev ובענף, בשלוש ריצות.

לא נמדד: GPU אמיתי, כמה מסכים / DPI, האפליקציה המלאה עם ספרייה, התחלה במצב ממוזער.
