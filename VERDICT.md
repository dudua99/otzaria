READY
ענף: perf/reader-font-buildwhen-load-hidden2 @ 62b8b87cc (שלושה commits מעל perf/hidden-tab-font-load-hidden @ c73895501, ענף load-hidden עם QA READY). למזג אחרי load-hidden או לפתוח מולו.
כותרת PR: "ביצועים: שינוי גודל הגופן הכללי לא בונה מחדש את הקורא בטאבי רקע (load-hidden2)". Refs #1692 (שיפור ביצועים, לא תיקון של issue).
- QA בלתי תלוי (worker 00-C). ה-diff נכון: SettingsState הוא Equatable וכל השדות ב-props, ו-copyWith(fontSize) לא משנה אף שדה אחר (נבדק בקוד). shouldRebuildReader בונה את הטאב הגלוי כש-TextBookLoaded.fontSize משתנה. אין קורא של SettingsState.fontSize בזמן בנייה בתוך הקורא (grep מלא ב-lib).
- נמצא ותוקן (‏62b8b87cc, ‏lib +2/-1): הטענה "אין closure ששומר את settingsState" לא הייתה נכונה. אחרי ה-buildWhen, ה-builder של ה-BlocConsumer נשמר כשרק הגופן משתנה (וגם _state של ה-BlocBuilder לא מתעדכן), ולכן LoadContent בענף TextBookInitial קיבל את הגודל הישן. זה הדפוס של #8207. בפועל ה-_pendingFontSizes של ה-bloc מכסה את זה כש-UpdateFontSize הגיע, אבל עכשיו הקריאה חיה. בדיקה חדשה: נכשלת על 80e32f292 (Expected 30, Actual 25.0) ועוברת על הענף.
- בדיקות (128 קבצים: מייבאי text_book_screen / reader_build_policy / per_book_display_settings + כל test/text_book/view, flutter test -j 1, Flutter 3.50.1): ענף סופי 1967 עברו / 0 נכשלו; 80e32f292 ‏1966/0; בסיס c73895501 ‏1965 עברו / 1 נכשלה (בדיקת הספירה החדשה, Expected 0 Actual 1).
- analyze ו-format נקיים על שני הקבצים, ui_lint --check תקין (baseline 0 חדשות).
- התנגשויות: merge-tree נקי מול upstream/dev e34af2750. מול #8318 #8309 #8306 #8156 #7528 #3036 #8320 נקי. ל-#6220 יש אותן התנגשויות כמו מול dev.
- פריט 8 של QA.md: רצף מהיר (גופן למעלה ולמטה) עובר דרך UpdateFontSize ב-TextBookBloc, וה-builder לא קשור לזה. חלון שני: לכל חלון SettingsBloc ו-listener משלו, אין שינוי. עלות לאחרים: רק פחות בנייות, אין קריאות DB. טאב מוסתר שמוצג: מטופל ב-load-hidden (_applyFontDefaultsFromHidden).
- לא מדדתי מחדש באפליקציה האמיתית. השינוי שלי נוגע רק ב-LoadContent הראשון, ולא בנתיב שנמדד. המספרים ב-BODY הם של המחבר.
- אין הגדרה חדשה, אין שינוי pubspec. בדיקה ויזואלית מקומית לא נחוצה.
