READY
#2467 נבנה מחדש על ענף חדש מ-upstream/dev, במקום #6094 (טיוטה בקונפליקט). לא נדחף דבר לענף הישן.
ענף: feat/retire-previous-semantic-generation-2467-v2, ראש 6833a12f5 (3 קומיטים מעל upstream/dev 3c7da6fac: בדיקה, תיקון, התאמת בדיקה קיימת). merge-tree נקי גם מול 37b9a7e8e.
כותרת PR: תיקון issue #2467 — פינוי הדור הקודם של וקטורי החיפוש החכם אחרי פתיחה תקינה. Closes #2467.
מה השתנה לעומת #6094: בלי הצמדת git למנוע (dev כבר על otzaria_search_engine 7.6.0 שמפרסם retirePreviousOpenedSemanticGeneration). השינוי ב-lib קטן בהרבה: 60+/7- במקום כ-180 (בלי _openedEngine, _retirementWarmUp, _retirementPending, _retirementRetry ו-_removingData ב-_open). הפינוי רץ בתוך התחזוקה הקיימת (_compactIfNeeded/_compact), פעם אחת לכל דור בסשן. המנוע עצמו מאמת תחת נעילה שהסשן משרת את הדור החי.
התנהגות שהשתנתה מול #6094: סט תפוס לא מתוזמן מחדש מיד. הניסיון החוזר קורה בסוף העדכון המוצלח הבא או בפתיחה הבאה (כמו האיחוד היום, דרך _scheduleBusyRetry). VectorsBusy קורה רק כשתהליך אחר מתקין או מאחד; בתוך התהליך הכול מסונכרן. גם אחרי התקנה שנכשלה (שביטלה פינוי) הניסיון החוזר הוא בעדכון/פתיחה הבאים.
בדיקות: semantic_retire_previous_test (10 מקרים, 9 נכשלים ב-dev) + 2 בדיקות מתאם.
test/semantic_search: ענף 663/1 נכשל, base 651/1 נכשל (אותו כשל root ב-semantic_models_test).
סוויטה מלאה בענף (על 1fcb7c955): 37791 עברו, 267 דולגו, 19 נכשלו ב-15 קבצים. 14 מהם נכשלים גם ב-base (13 בריצת base מלאה שנעצרה במגבלת זמן אחרי 26614 בדיקות, ו-plugin_bridge_adapter_test בריצה נפרדת). ה-15, semantic_results_source_test, נגרם מהשינוי (בדק calls.last) ותוקן בקומיט 6833a12f5.
analyze ו-format נקיים; ui_lint בלי הפרות ב-lib/semantic_search; אין קונפליקט חדש מול ה-PR הפתוחים. #6094 עצמו חופף כמובן, וצריך לסגור אותו לטובת ה-PR החדש.
אין הגדרה חדשה. אין שינוי חזותי.
