READY
QA בלתי תלוי ל-fix/link-raises-window-6956. אין קומיטים חדשים. ראש הענף: 69b44b6555, שני קומיטים מעל upstream/dev ea86a4da06 (קודם בדיקה, אחר כך תיקון). upstream/dev לא התקדם מאז.
כותרת PR: תיקון issue #6956 — קישור מוורד מעלה את אוצריא הפתוחה לחזית. Closes #6956.
- סיבת השורש אומתה: לפי git log -S, ‏466c0a6d56 (ypl, 22.10) הוסיף את `if (!queued_uri) BringWindowToFront(...)`. מאז המופע השני, שוורד הפעיל ולכן מותר לו להעלות חלון, לא מעלה כלום כשהוא מעביר קישור.
- התיקון שורשי וקטן. המופע השני מעלה את חלון אוצריא הגלוי העליון של התהליך (‏EnumWindows ‏+ PickLinkRaiseWindow) ולא את הראשי, כך שהכוונה של 466c0a6d56/7fcbd9194c (המנתב בוחר את היעד) נשמרת. ‏BringWindowToFront(nullptr) לא עושה כלום, ולכן כשהראשי במגש ואין חלון גלוי ההתנהגות זהה ל-dev. ‏running_pid=0 מחזיר nullptr. גם ‎.otzplugin עובר באותו מסלול, וזה בסדר, כי המנתב מעלה את היעד בכל מקרה.
- C++ ‏activation_gate_test, עם הדגלים של ה-CI (‏-std=c++17 -Wall -Wextra -Werror): בענף 20/20 (g++ ו-clang). בבסיס 13/13, והבדיקה החדשה לא מתקמפלת שם.
- Dart (‏cli_command_test, ‏startup_watchdog_test, ‏plugin_webview_rdp_hwnd_test): בענף 23/0/0, בבסיס 23/0/0.
- אין שינוי ב-Dart, ולכן אין צורך ב-analyze או format. ‏main.cpp לא קומפל (אין MSVC בענן), ה-CI של Windows יקמפל אותו. ה-includes הנדרשים (<vector>, ‏<windows.h>) כבר קיימים.
- קונפליקטים (git merge-tree מול 36 PR פתוחים): אין קונפליקט חדש. היוצא מן הכלל הוא #6982, שכבר מתנגש עם dev ב-562 קבצים (add/add, היסטוריה נפרדת). אצלו נוספים שלושה קבצים מאותו סוג (main.cpp, ‏activation_gate.h, ‏activation_gate_test.cpp), והוא יצטרך rebase בכל מקרה.
- הערה: גוף הודעת קומיט התיקון נקטע בסופו. אין force push. ב-squash merge הנוסח לוקחים מה-PR.
- הנחות שנשארו לבדוק ב-Windows: (1) ‏EnumWindows מחזיר את החלונות בסדר Z, וזה המצב בפועל אבל לא מתועד. (2) המופע שוורד הפעיל רשאי לבצע SetForegroundWindow. כך היה לפני 466c0a6d56, וזה מתאים לדיווח שאוצריא נפתחת בחזית כשהיא סגורה.
בדיקה ידנית חובה במחשב עם Windows ו-Word: ארבעת המצבים שב-BODY (חלון אחד; שני חלונות כש-Dart פעיל אחרון; חלון ממוזער; הראשי במגש). אין שינוי ויזואלי.
