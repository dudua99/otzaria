READY
QA בלתי תלוי ל-7067b. הענף הוא fix/tab-search-tooltip-shortcut-7067 @ 2b2346cf8f, ולא נדחפו אליו קומיטים חדשים.
כותרת ה-PR: תיקון issue #7067 — קיצור חיפוש הכרטיסיות מוצג ב-tooltip של הכפתור. ‏Closes #7067.
הבדיקה החדשה נכשלת עם ה-lib של dev ‏(Found 0 widgets) ועוברת בענף.
סקירת הקוד:
- התיקון זהה ל-_withShortcut שב-text_book_screen.dart:2959: ‏getShortcutValue + formatShortcutForDisplay, וכשהקיצור מבוטל מוצגת התווית לבדה.
- ה-select על SettingsBloc נכתב בדפוס הנולבל שכבר קיים (WorkspaceBloc?, LibraryBloc?), ולכן הכפתור עובד גם בלי provider.
- אין הגדרה חדשה ואין מחרוזת חדשה.
בדיקות (14 קבצים, Linux, Flutter 3.50.1):
- ענף: 701 עברו / 0 נכשלו.
- בסיס: 700 עברו / 1 נכשלה (בדיקת האימות).
analyze ו-format נקיים, ו-ui_lint החזיר rc=0.
merge-tree נקי מול upstream/dev 2e78cbd90, ואין קונפליקט חדש מול ה-PR הפתוחים.
נשאר פתוח: צילום אמיתי של ה-tooltip בריחוף (שינוי חזותי בטקסט בלבד). גם ב-QA הוא לא צולם. ה-BODY ממשיך לסמן REAL SHOTS NEEDED.
