# #6046 [דיווח מהתוכנה] Leftover semantic search files
filed: 2026-11-25 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

I have 2 folders for semantic search meivin-qa491-onnx and meivin-round2-onnx are they both needed? it seems that the round2 has not been updated recently.
and why doesn't the program delete the old files automatically.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/d5c64241-c0a8-42f3-a4dd-de307940c332)

<!-- app-report: d5c64241-c0a8-42f3-a4dd-de307940c332 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:46:
### אבחון קוד — אבחון והשלמה ממוקדת

נבדק מול `dev@48c441b`, לאחר קריאת הדיווח והתגובות.

**הממצא:** ב-dev meivin-qa491-onnx הוא שם המודל הנוכחי ו-meivin-round2-onnx ברשימת המודלים הישנים. כבר קיים ניקוי אוטומטי לאחר ensureModel, אבל הוא מוחק רק תיקייה שהאפליקציה מזהה כשלה (.otzaria-semantic או סימן בעלות נתמך). תיקייה ישנה בלי סימון, או מסלול שלא הגיע לשלב התקנה מוצלחת, עשויים להישאר. לכן שתי התיקיות אינן בהכרח נדרשות יחד, אך אין להסיק שהנתיב במחשב המדווח בטוח למחיקה רק משמו.

**דרך טיפול:** לבדוק את ספריית המודל שה-backend פתח בפועל ואת סימון הבעלות בתיקייה הישנה. אם מדובר בתיקייה שמורה ללא marker מגרסה ישנה, להוסיף מיגרציה מצומצמת רק לאחר אימות manifest/זהות נכסים מוכרת והצלחת המודל החדש; לא למחוק כל תיקייה בשם דומה. לוודא ניקוי גם בשדרוג של התקנה קיימת ובמסלול עדכון מודל בלבד. להבחין מניקוי דורות vectors שב-PR #6094 — זה אובייקט אחר.

**אימות ורגרסיה:** semantic_legacy_model_cleanup_test כבר מכסה תיקייה בבעלות, תיקייה זרה וכשל הורדה המשמר את הישן. להוסיף מסלול מודל ישן ללא marker עם manifest מאומת, התקנה שכבר מעודכנת, כשל הרשאה/קובץ נעול וביטול. הבדיקות נקראו אך לא הורצו.

**ודאות ומגבלות:** גבוהה למנגנון; לא ידועה לסיבה המדויקת אצל המדווח. לא נבדקה מערכת הקבצים של המדווח; לא נמחק דבר. נדרש marker/manifest כדי לאבחן את המקרה. בדיקות האפליקציה חסומות כאן: נדרש Flutter ≥3.47.9, וה-SDK הזמין 3.47.7.

**ראיות:**
- [semantic_paths.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/models/semantic_paths.dart#L5-L12)
- [semantic_search_repository.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/repository/semantic_search_repository.dart#L1449-L1453)
- [semantic_search_repository.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/repository/semantic_search_repository.dart#L1756-L1765)
- [semantic_data_ownership.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/repository/semantic_data_ownership.dart#L15-L39)
- [semantic_legacy_model_cleanup_test.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/semantic_search/semantic_legacy_model_cleanup_test.dart#L31-L91)

<!-- otzaria-issue-audit:2026-11-28:6046 -->

