NOT READY
NEEDS REPORT: לשלושת דיווחי התיקון שבאישיו (otzaria.org/library/corrections/6aff070d478593343c5c3c75, 6afe341530c1adfdf5dc8fcd, 6af6d5397f5468844ad12e0b) — originalLine, ההצעה, ה-diff שנוצר, גרסת הספרייה וגרסת האתר שטיפלה בהם. בלי זה אי אפשר לדעת אם matchLineLoose הנוכחי כבר מטפל בהם.
האישיו בנוי משני חלקים:
1. דיווח על הערה מתוך הפופאפ (חלק האפליקציה) — כבר תוקן ב-upstream/dev: 2ab8e900c "הערות שוליים: דיווח ישירות מחלונית התצוגה (#5891)" של yom-chadash, מוזג ב-PR #6309 (fcbbd041b, סגור). הקומיט נמצא ב-upstream/dev 58d401138 (נבדק עם merge-base --is-ancestor).
2. תגיות ההערות שמשתנות ב-diff של דיווח התיקון — זו לוגיקה של אתר התיקונים (Otzaria_Website, src/lib/corrections/resolver.js: matchLineLoose) ושל מחולל הספרייה (SeforimLibrary: HearotCompanionMerge / LineNoteIndex), לא של קוד האפליקציה. לפי התגובה של yom-chadash (28.11): האתר הנוכחי כבר משמר את תגיות Git כשהשורה יחידה, ושלושת הדיווחים עצמם נגישים רק למנהלים.
לכן אין שינוי לעשות בריפו של האפליקציה. לא נדחף ענף.
הצעה: לסגור את חלק האפליקציה כ"תוקן ב-#6309", ולהעביר את חלק ה-diff לריפו של האתר עם נתוני הדיווחים.
המשויך (yom-chadash) לא כתב באישיו מאז 28.11, כך שאין עבודה פעילה שחוסמת.
