READY
QA בלתי תלוי של 6988g. חובה בדיקה ב-Windows לפני PR (המתאם על המחשב), לפי התרחיש של 6988g-fix ועוד בדיקה אחת של iframe (למטה).
ענף: fix/plugin-runtime-permission-prompt-6988 @ a1e259092. נוסף קומיט QA אחד מעל 155a193c4, בלי force.
כותרת PR: תיקון issue #6988 — הרשאת פעולה כבויה נשאלת ברגע שהתוסף משתמש בה. Refs #6988.
ממצא שתוקן (a1e259092): ב-Windows, ה-handler החדש otzaria_clipboard_read_text היה פתוח ל-iframes.
- בפורק c5aa84dee, ה-bridge מוזרק לכל המסגרות, כי pluginScriptsForMainFrameOnly=false כברירת מחדל.
- גם הודעות ממסגרות משנה מגיעות ל-handlers. ראו in_app_webview.cpp, FrameCreated → onCallJsHandler(false).
- הגדרות התוסף לא קובעות javaScriptHandlersForMainFrameOnly.
- לכן iframe של צד ג' יכול היה לפתוח את דיאלוג ההרשאה בשם התוסף. אחרי הענקה הוא יכול היה לקרוא את הלוח בלי פוקוס.
- התיקון: ה-handler מקבל JavaScriptHandlerFunctionData, ו-readClipboardText(isMainFrame:) דוחה מסגרת משנה בלי שאלה.
- הערה שגויה בבדיקה ובסקריפט ("ה-bridge קיים רק במסגרת הראשית") תוקנה.
שורש ה-"" שנטען (ClipboardHostImpl::ReadText / IsClipboardPasteAllowed / HasRecentInteraction 5 ש'): עקבי עם המדידה, 4.5 ש' עבד ו-7.5 ש' לא. לא הרצתי Chromium כאן.
מודל ההרשאות נשמר (בבדיקות היחידה): אין קריאה בלי הצהרה + הענקה/אישור; "לא עכשיו" → NotAllowedError בלי שאלה שנייה בסשן; כבויה בידיים → אין שאלה.
נקודה פתוחה (ב-BODY, להחלטת המתחזקים): תוסף שכבר קיבל את ההרשאה יכול לקרוא ל-handler ישירות. כך הוא מדלג על document.hasFocus, ויכול לקרוא את הלוח גם ברקע ובלי לחיצה.
בדיקות repro: 34/34 בענף. על 3d4403c32 לא מתקמפלות (API חדש). הכשל האמיתי הוא ב-Windows בלבד, ולכן אין הוכחת כשל על בסיס מלבד הבדיקה ב-Windows.
test/plugins + plugin_reader_location_keeps_focus_test: ענף 5000/17/1, dev b038fc184 4959/17/1. אותו כישלון בשניהם (plugin_bridge_adapter_test, ריצה כ-root).
dart analyze נקי. dart format נקי על 13 הקבצים של הענף. ui_lint: 50 = 50 ב-dev.
התנגשויות: merge-tree מול upstream/dev b038fc184 נקי. מבין 100 ה-PR הפתוחים, רק #7522 ו-#7405 נוגעים בקבצים, ואין התנגשות.
בדיקה ב-Windows (מעבר לתרחיש 2/8/15 ש' של 6988g-fix):
- בתוסף הפיתוח, iframe (גם srcdoc) קורא ל-window.flutter_inappwebview.callHandler('otzaria_clipboard_read_text').
- מצופה: {ok:false}, בלי דיאלוג, וב"לוג הריצה" של התוסף דחייה "מ-iframe".
- במסגרת הראשית, לחיצה על "הדבק מהלוח" עדיין קוראת את הלוח.
Issue #6988 פתוח, ואין PR. אין הגדרה חדשה. לא נדרשים צילומים חדשים מעבר לתרחיש ב-Windows.
