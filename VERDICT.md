READY
QA בלתי תלוי (testaudit סעיף 4) ל-ta10-8. לא נוספו קומיטים.
ענף: test/audit-uci-ta10-8 @ 50269ead8 (קומיט אחד מעל 04dd3bb51; merge-tree מול upstream/dev הנוכחי 8e7cad385 נקי).
כותרת PR: בדיקות user_content_import: הסרת כפילות
שורת REMOVE אחת: 'סוג קישור שאינו מוכר נפסל בייבוא native' — המקבילה (שורה 406) מריצה את אותו parseNativeLinksJson עם סוג לא מוכר ומצהירה על אותה הודעה + lineNumber + שורה תקינה נקלטת (rows.single) — חזקה יותר. ההבדל היחיד (path_2 "מפרש.txt" מול "ספר") לא נוגע לבדיקת הסוג.
מוטציה: `_nativeConnectionType(...) ?? LinkTypes.commentary` — הבדיקה שנשארה נכשלת.
"מי משתמש היום": git grep מאשר קורא יחיד בייצור user_content_importer.dart:719.
רק test/ השתנה; הקובץ לא ב-testaudit-openprs.txt (שם רק importer/library/lifecycle/links_loader של #7286); תגי issue נשמרו.
בדיקות: ענף 49/0; dev 50/0. analyze/format נקיים.
קונפליקטים: אין קונפליקט חדש מול 57 PRs פתוחים.
