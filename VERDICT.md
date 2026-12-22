LIBRARY-PATCH
LIBRARY: Otzaria/SeforimLibrary (branch otzaria, base dce4662) — קישורים מבסיס שהוצהר ב-ForDB (book_base_texts.csv, #225) נשארים baseProvenance 0, ולכן האפליקציה לא מקשרת את ציוני הסעיף בחוות דעת. OWNER OK NEEDED לפני PR לספרייה.

נבדק בנתונים אמיתיים (ספרייה v44-20261218123905):
- שו"ע יו"ד (383) → חוות דעת חדושים (5966): 1,181 קישורי COMMENTARY, כולם baseProvenance 0; → חוות דעת ביאורים (7919): 697, כולם 0. book_base_text מצהיר 383 כבסיס של שניהם (#225), ויש להם מבנה Seifim (574/496 עלים). כל שאר מפרשי שו"ע יו"ד (ש"ך 3855, ט"ז 3841, פתחי תשובה 3870, באר הגולה 3845 ועוד) — baseProvenance 2.
- באפליקציה (section_source_links.dart, #6296) תווית סעיף מקושרת רק מקישור SOURCE וירטואלי עם baseProvenance 2. זה כלל מכוון; הצוות כתב ב-#6695/#7315 שהקישורים באים מנתוני הספרייה. לכן אין שינוי באפליקציה.
- המקור: BookBaseTexts.kt applyBookBaseTexts כותב רק book_base_text; קישורי אוצריא נכתבים ב-appendOtzariaLinks עם 0, ו-computeBaseProvenance רץ רק על קישורי ספריא. lib7315r (PR_BODY שורה 55) כבר ציין שזה שינוי נפרד שחסר.

הפאץ' (2 קומיטים בקבצים 0001/0002; dudua99, בלי חתימת DCO — לבדוק אם ה-CI של SeforimLibrary דורש):
1. b57e50e test: BookBaseTextsTest — קישורים מבסיס שהוצהר ב-ForDB מקבלים 2, קישור מספר אחר נשאר 0, הרצה חוזרת לא משנה. לפני התיקון: 6 בדיקות, 1 נכשלה (expected {1=[2,2,2],4=[0]} but was {1=[0,0,0],4=[0]}).
2. 8189ea5 fix: אחרי הצהרת זוג (חדשה או קיימת) — UPDATE link SET baseProvenance = 2 WHERE sourceBookId = base AND targetBookId = book AND baseProvenance != 2 (לפי זוג הספרים, כמו computeBaseProvenance).
בדיקות: :sefariasqlite:jvmTest מלא — 1,386 עברו, 0 נכשלו, 0 דולגו (עם מעקפי בנייה מקומיים בלבד: local_workarounds.diff של lib7315r + stub ל-androidx.compose.runtime.Stable, כי dl.google.com חסום; לא בקומיטים).
מסלול האפליקציה (upstream/dev f4a5074dc, declaredSectionSourceForLine דרך TextBookRepository.getBookLinksInRange, בדיקה ב-wip/7850 @ 6a1c1e987): לפני — 0 שורות עם בסיס מוצהר ב-5966/7919. אחרי (אותו UPDATE על עותק מקומי של v44): 1,181/1,181 ו-697/697 שורות נפתרות למקור יחיד בשו"ע יו"ד; דוגמאות: חדושים שורות 4–12 → סט, א. ביקורת 3870 ללא שינוי (2,534 / 2,488).
לא נבדק: טעינת הסמנים עצמם (getInlineSectionMarksByLineIndex) — בסביבת flutter test חסר libzstandard_linux_plugin.so לתוכן הדחוס; ולא נבנתה ספרייה מלאה/דלתא (צפוי: upsert_link של 1,878 שורות, baseProvenance 0→2 בלבד, ועוד מה שהצמצום של #7315 יעשה להם — כולם בעלי קישור יחיד לשורה כאן).
הערה: אם seedAllMetadata ירוץ שוב אחרי הצמצום (DeclaredBaseSeifNarrowing) הוא יחזיר 2 — בצינור הרגיל הוא רץ לפני synthesizeSeifimAltToc.
