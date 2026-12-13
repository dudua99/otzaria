READY
QA בלתי תלוי (worker 99-U2) ל-7100s13. לא נדרשו קומיטים; הענף לא השתנה.
ענף: fix/commentary-search-snippet-partial-7100 @ a8a036794fd0d81d35f6decaefaf79680da577ef (2 קומיטים על upstream/dev 6f0668b34c — dev לא זז).
כותרת PR: תיקון issue #7100 — קטע תוצאת החיפוש במפרשים סביב ההתאמה גם בתוך מילה.
הוכחת כשל על הבסיס: commentary_search_bloc_test.dart של הענף הועתק ל-upstream/dev — הבדיקה החדשה ("התאמה בתוך מילה בדיבור ארוך: הקטע סביב ההתאמה ולא ראש הדיבור") נכשלת, 11 עוברות; בענף 12/12.
סקירת הקוד: באותו קומיט (a72b28f7b/eb517dcef8, 22.11) הספירה למפרשים הוגדרה partial (‏!isNote || notesPartialWordMatch) והקטע whole-word (‏isNote && notesPartialWordMatch) — אסימטריה שגורמת להתאמה שנספרת בלי עוגן לקטע, ואז buildExcerptText מחזיר את ראש הדיבור. התיקון מאחד את הכלל לספירה, לקטע, ולבחירת התוצאה ב-state; וב-CommentaryContent הקטע מקבל partialWordMatch: true כמו הספירה וההדגשה שם (#1055). להערות אישיות הכלל לא השתנה (notesPartialWordMatch). שורש, +6/-3.
בדיקות (24 קובצי בדיקה שמייבאים את commentary_search_bloc/state, commentary_content או commentary_search*, ‏flutter test -j 1): ענף 292 עברו / 0 / 0; בסיס 291 / 0 / 0 (ההפרש: הבדיקה החדשה).
dart analyze ו-dart format על הקבצים שנגעו — נקיים; ui_lint ללא שינוי מול הבסיס.
קונפליקטים: merge-tree מול dev נקי; מול 52 ה-PR הפתוחים — אין קונפליקט חדש. אין PR פתוח על #7100; ה-issue פתוח.
BODY.md = ה-BODY המלא מ-prbody/7100s-fix (כולל הצילומים האמיתיים qa-shots/7100-real), במקום ה-BODY של 7100s13 שעדיין הכיל REAL SHOTS NEEDED.
ויזואלי: הצילומים כבר קיימים (7100s). לא נדרשת בדיקה נוספת.
