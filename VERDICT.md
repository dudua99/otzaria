NOT READY
MAINTAINER DECISION: לאשר גישת רשת (5 קידומות תחת https://beis-hamidrash.pages.dev/api/...) לתוסף צד-שלישי org.beishamidrash.study?
סיבה: #7328 אינו באג אלא בקשת אישור. plugin_network_allowlist.txt נמשך בזמן ריצה מ-dev, ולכן כל שורה שנוספת נכנסת לתוקף מיד אצל כל המשתמשים בכל גרסה (ראו כותרת הקובץ) — החלטת אמון/אבטחה של המתחזקים, לא של עובד.
RECHECK (15.12 20:30Z): ה-issue פתוח, אין תגובות, אין PR פתוח שמכסה אותו (search is:pr beis-hamidrash / 7328 — ריק), ואין "beis" בקובץ ב-upstream/dev 1b20b6096.
תקדים: תוספות דומות מוזגו ע"י המתחזקים (06e0c6892, 5648e685d Y-PLONI; e296f1a30, 1a6063ad6, 311cd7387 בקשות תורמים).
הבקשה עומדת בכללי הפורמט של הקובץ: scheme מלא, בלי / סופי, קידומות מצומצמות (לא כל הדומיין). התוסף מצהיר שהוא משתמש ב-GET אנונימי בלבד דרך network.fetchStream; לא נבדק קוד התוסף (search-maker/beis-hamidrash PR 9) — מומלץ שהמתחזק יעבור עליו לפני אישור.
אם מאושר — הטלאי המוכן (קומיט יחיד, אין קוד/בדיקה נוספים; קובץ ה-.g.dart מחולל ב-CI):
--- a/plugin_network_allowlist.txt (בסוף הקובץ)
+
+# בית המדרש הערוך — תוסף org.beishamidrash.study (#7328)
+https://beis-hamidrash.pages.dev/api/community/search
+https://beis-hamidrash.pages.dev/api/study/directory
+https://beis-hamidrash.pages.dev/api/study/tree
+https://beis-hamidrash.pages.dev/api/study/activity
+https://beis-hamidrash.pages.dev/api/branch
לא נוצר ענף ולא נדחף קוד.
