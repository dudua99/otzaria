READY
WINDOWS-LOCAL-CHECK: כמו ב-prbody/6965k-fix (תרחישים 1–7 עם ההצמדה של dev ‏221e46ed2, ולעומתם dev על אותו מחשב). בנוסף: לאשר ב-log/CDP שהכותרת Sec-Fetch-Dest מגיעה ב-WebResourceRequested של ניווט המסמך, או שהמסלול החלופי לפי NavigationStarting מסמן אותו true. בלי זה הלחיצה תקבל 403 ותציג את דף Edge כמו ב-dev, כלומר בלי נסיגה, אבל גם בלי תיקון.
QA עצמאית ל-prbody/6965k-fix. ענף: fix/plugin-blocked-website-6965k @ 6e50556710b30291e2af90e62506f7300aacf302, על upstream/dev 90016727e. לא נדחפו תיקונים (לא הוכח באג).
כותרת PR: תיקון issue #6965 — ניווט של תוסף לאתר חסום משאיר את דף התוסף ומציג הודעה של אוצריא בחלון שלו. שורת Fixes #6965 מתאימה.
- pubspec.yaml ו-pubspec.lock: ה-diff מול dev ריק. dev מצמיד את Otzaria/flutter_inappwebview ‏221e46ed2, שמוזג. אין fork אישי.
- הספרייה 221e46ed2 נקראה בקוד:
  - main_frame_navigation_tracker.h: ‏true רק ל-Sec-Fetch-Dest=document, או להתאמה יחידה ל-NavigationStarting. ‏iframe מקבל false, ומקרה לא ודאי מקבל null.
  - fetch/XHR ומשאבי משנה מקבלים false.
  - 204 וביטול CDP מסומנים לפי NavigationId, ו-NavigationCompleted שלהם לא מדווח.
  - Linux לא קורא ל-shouldInterceptRequest בכלל. ‏Android משתמש ב-isForMainFrame של המערכת.
- ממצאי הסקירות על #7882, #7405 ו-#7946:
  - אין זיהוי לפי Accept ואין חלון זמן. ההחלטה היא `isForMainFrame != true` ← 403.
  - ההודעה מוצגת בחלון של הלשונית (AppWindowKeys.of), ו-currentAttempt חוסם ניסיונות קודמים.
  - מופע הרקע מקבל 204 רק למסמך העליון שלו, בלי הודעה. אין שינוי בהצמדה.
- נכשל על dev: שני קבצי הבדיקה לא מתקמפלים (אין onBlockedWebsite ואין PluginMessages.websiteBlocked).
- test/plugins -j 1: ענף 5097 עברו / 17 דולגו / 1 נכשלה. ‏dev 90016727e: ‏5087 / 17 / 1.
  - הכישלון זהה בשתיהן: plugin_bridge_adapter "כשל באמצע הכתיבה", כי root בענן. ההפרש של 10 הוא הבדיקות החדשות.
- analyze ו-format נקיים ב-5 קבצי ה-Dart. ‏ui_lint: אפס הפרות חדשות.
- merge-tree:
  - מול dev: נקי.
  - התנגשות חדשה רק מול #7405 ו-#7882, שהם הניסיונות הקודמים הסגורים לאותו issue.
  - #7456, #7521, #7780, #7919 ו-#7946: אין שינוי לעומת dev.
- להחלטת המתחזקים, כמו ב-BODY: עיצוב ההודעה (UiSnack), Android ו-macOS (לא נבדקו), והמקרה הנדיר של מסמך עם true בלי NavigationId, שמציג "שגיאה בטעינת הקובץ" ולא דף Edge.
- הגבלת ההודעה: פעם אחת ב-6 שניות, משותפת לשני השערים. שני אתרים חסומים שונים בתוך 6 שניות יציגו הודעה אחת. נראה סביר.
- נדרשת בדיקה מקומית ב-Windows (שורה 2) לפני ה-PR.
