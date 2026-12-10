READY
QA בלתי תלוי לענף fix/links-panel-search-hit-7035-v2 (PR #7045), ראש ab9495bad6c939a16936daa6527c1027a84fa1d3. לא נדחפו קומיטים: לא נמצא מה לתקן.
כותרת PR: תיקון issue #7035 — ניווט החיפוש בקישורים עובר בין ההתאמות שבתוך הקישור. Fixes #7035.
נכשל על הבסיס: links_search_navigation_test.dart על upstream/dev 2e70e5514 עם הבדיקות החדשות — 12 עברו, 3 נכשלו (y=67 / y=-131763 / y=396674, מחוץ לתצוגה). בענף 15/15.
סוויטה קשורה (104 קבצים, -j 1): ענף 1589/0; dev+בדיקות 1586 עברו, 3 נכשלו (רק החדשות).
dart analyze ו-dart format --set-exit-if-changed נקיים בשני הקבצים. ui_lint: 86 בענף ו-86 בבסיס, אף אחת ב-links_list_view.dart.
merge-tree נקי מול upstream/dev. אין התנגשות חדשה מול אף ראש PR שלא מוזג מ-#6700 ואילך.
סקירת הקוד: שורש נכון (רשימת התוצאות נבנתה מקישורים מאז 5273514ab, #4940). אותו מונה (countCommentarySearchMatches על stripHtmlIfNeeded) לספירה ולמיקום, כך שמספר ההתאמה עקבי. isCurrent עוצר ניווט ישן (generation + _currentResult). ההמתנה ל-longLinesBuilt וקפיצה אחת נוספת תואמות את חלונית המפרשים (שם jumpToAsync בלולאה; כאן jumpTo + endOfFrame, שקול כי jumpTo הוא jumpToAsync בלי await).
הערה קטנה בלבד, לא חוסמת: _bodyKeys לא מתנקה, כמו _expanded/_loadedContent (נאמר כבר ב-7035q).
אין הגדרה חדשה. אין החלטות פתוחות. הצילומים האמיתיים כבר קיימים (qa-shots/7035-real2); אין צורך בבדיקה חזותית נוספת.
