READY
QA בלתי תלוי (testaudit סעיף 4) לענף test/audit-utils-root-ta5-10, ראש c8695e215 (ללא קומיטים חדשים מה-QA).
כותרת PR: בדיקות utils: הסרת כפילויות ב-ref_helper וב-ref_key
הסרות (3): כל אחת נבדקה מול הבדיקה המקבילה:
- 'יעד שלילי' ו'אינדקסים זהים' (ref_helper_test) — closest_toc_entry_index_equivalence_test מריץ יעדים מ--1 ועד maxLine+1 על 2000 עצים אקראיים עם אינדקסים חוזרים מול אורקל; מכסה את שתיהן בחוזקה שווה או גבוהה.
- 'שורת כותרת אינה מקבלת מפתח' (ref_key_test) — שורת fixture זהה (heRef 'ישעיהו', aliases ['ישעיהו'], key null) בלולאת buildLineRefKey.
מוטציות ב-lib (הסוויטה שנותרה, ref_helper+equivalence+ref_key, 104 בדיקות):
- closestTocEntryIndex: null→0 כשאין כותרת — נכשלת.
- מקסימום מצטבר max→min — נכשלות 4.
- buildLineRefKey: `buildRefKey(suffix) ?? suffix` — נכשלת שורת ה-fixture 'ישעיהו'.
- buildLineRefKey שורה 262 (`return null`→`return heRef`) — לא נתפסת; אבל גם הבדיקה שהוסרה לא תופסת אותה (אותו קלט כמו ה-fixture, עובר דרך _suffixAfterTitleAlias). פער קיים גם בבסיס, לא נגרם מה-PR.
טענות "מי משתמש": ref_helper מיובא ב-30 קבצי lib, ref_key ב-8, closestTocEntryIndex נקראת רק ב-toc_navigator_screen.dart:264 — אומת ב-git grep.
בדיקות test/utils (Flutter 3.50.1, כמו CI): ענף 2690 (2644 עברו, 46 דולגו, 0 נכשלו); בסיס 8e7cad385 2693 (2647/46/0). תואם לטענה.
שונו רק קבצים תחת test/; אף קובץ מ-notes/testaudit-openprs.txt; לא הוסרו תגיות issue.
analyze + format (dart 3.50.1) נקיים בראש הענף. הערה: קומיט c8695e215 כולל גם עיצוב-מחדש של בלוק jsonDecode — זהו פלט dart format של 3.50.1 (הקובץ בבסיס עצמו לא עבר format), ולכן חייב להישאר.
merge-tree מול upstream/dev העדכני (1b20b6096) — נקי.
אין החלטות פתוחות; אין שינוי חזותי.
