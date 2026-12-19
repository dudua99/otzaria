# #6956: אין PR. שלושת הממצאים של #7001 כבר מטופלים ב-dev

לא נכתב קוד. #7001 נסגר בגלל שלושה ממצאים, וכולם נגעו בקוד ש-#7001 הוסיף ל-runner של Windows. הקוד הזה לא נכנס ל-dev. ב-dev הנוכחי (‏13c2e9f95):

1. **העלאה לפני הניתוב.** המופע השני לא מעלה חלון כשיש קישור בתור. ב-`windows/runner/main.cpp` כתוב `if (!queued_uri) BringWindowToFront(running_window);` (‏7fcbd9194). ההעלאה קורית רק אחרי `ExternalUriRouter.parseUri`. ‏"חלון חדש" לא מעלה חלון קיים (`externalActionRaisesWindow`), וקישור שנדחה לא מעלה כלום.
2. **יעד לפי סדר Z.** אין מועמד ב-runner. היעד נבחר ב-Dart לפי `LastActiveWindow` (`_viewWindowTarget`, ‏466c0a6d5), והוא מעלה את עצמו.
3. **‏`ShowWindow` סינכרוני.** הוחלף ב-`ShowWindowAsync` ב-#7420 (‏3cf25249c), ורק בפתיחה שנייה בלי קישור.

הבעיה המקורית (החלון נשאר מאחורי וורד) לא נמדדה ב-Windows. צריך לבדוק אם ההרשאה מ-`AllowSetForegroundWindow` עדיין בתוקף כשהמנתב קורא ל-`SetForegroundWindow`. שלבי הבדיקה המדויקים כתובים ב-VERDICT.md.

Refs #6956

<!-- SUITE -->
