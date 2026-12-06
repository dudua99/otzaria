READY
QA בלתי תלוי לענף fix/narrow-search-preview-6080c, ראש 8d4ccb0a07032cfd554c473456f3a8aedd8035af. לא נוספו קומיטים.
כותרת ה-PR: תיקון issue #6080 — תצוגה מקדימה גם באזור תוצאות צר. Closes #6080. ה-issue פתוח, ואין PR פתוח אחר שמתקן אותו.
ששת הקומיטים הראשונים זהים ל-#6727 (06fffbeef). בדקתי לפי patch-id.
הוכחה שהבדיקות נכשלות לפני התיקון: הרצתי כל קומיט בדיקה לבד ואחרי התיקון שלו.
- הסרגל ב-220: נכשלת ב-b5a1839c5 ועוברת ב-b7ee3d7cd.
- Escape: נכשלת ב-3597c4b27 ועוברת ב-2492a933e.
- בקשה מושהית, בחיפוש הרגיל ובחכם: נכשלת ב-7a7f9e5f3 ועוברת ב-f70d792dc.
- ההתנהגות הבסיסית: נכשלת ב-32109642c ועוברת ב-e0e361f80.
- top_bar_test על lib של dev: 2 בדיקות נכשלות. semantic_results_screen_test על dev: 5 בדיקות נכשלות.
שורש הבעיה אומת: 251cf3375 בנה שני ענפים של resultsBuilder בלי מפתח, ו-01a268c51 מיקם את הסרגל בלי גבול רוחב.
GlobalKey+KeyedSubtree הוא אותו דפוס שכבר קיים ב-AdaptiveSidePane (_mainContentKey). אין עוד משתמשים ב-resultsBuilder.
סוויטות (-j 1, אותן תיקיות כמו אצל המפיק):
- בענף: 6973 עברו, 12 דולגו, 1 נכשלה.
- ב-dev (950b62382): 6951 עברו, 12 דולגו, 1 נכשלה.
- הכשל זהה בשניהם: semantic_models_test, בגלל הרצה כ-root.
analyze ו-format נקיים על 10 הקבצים. ui_lint: אין הפרות חדשות (UIL-021 39/39 בענף וב-dev).
merge-tree נקי מול upstream/dev העדכני (24df50e98).
קונפליקט חדש: מול #6736 (שלנו, dudua99, issue #6716), בקבצים tantivy_full_text_search.dart ו-semantic_search_results_screen.dart.
- #6736 משתמש ב-resultsBuilder וב-key: showPreviewPane ? _resultsKey : null. אחרי 6080c אין resultsBuilder, ו-showPreviewPane נכון גם באזור צר.
- מי שימוזג שני יצטרך התאמה.
החלטות פתוחות:
- הסרגל עובר לשתי שורות (Wrap). זה לא הפתרון המועדף ב-notes/6080c, אבל זה מה ש-Y-PLONI הציע ("לשנות את פריסת הפקדים"). הרכיבים והריווח לא השתנו.
- מעקב: findUniqueBooks ב-external_search_results_section. זה מחוץ להיקף.
צילומים: חסרים צילומים מהאפליקציה האמיתית. צריך להריץ צילומים לפי SHOTS.md לפני פתיחת ה-PR: חלונית ב-220 עם התצוגה פתוחה, לפני ואחרי, ואזור 799 עם תצוגה מוצמדת. הבקשה המפורטת נמצאת ב-BODY.
