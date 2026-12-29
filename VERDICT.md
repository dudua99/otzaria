READY
<!-- REAL SHOTS NEEDED: see the end of BODY.md (the author's states; no change) -->
QA בלתי תלוי ל-prbody/seg8493-fix. לא נדרש שינוי קוד ולא נדחפו commits.
ענף: fix/segmented-label-word-break-8493 @ 7e1782bed (2 commits מעל upstream/dev bcaafd11b: בדיקה, תיקון).
כותרת ה-PR: תיקון issue #8493 — מילה בתווית של בורר צר לא נשברת באמצעה. Fixes #8493 (ה-issue פתוח, ואין PR אחר שמכסה אותו).
הבדיקה נכשלת ב-dev (3 מתוך 15: 298 ו-318 ב-×1.0, 318 ב-×1.15) ועוברת בענף (כל 20 הבדיקות בקובץ). היא בודקת לכל RichText בבורר גם שבירה באמצע מילה וגם קיטוע, ולכן אמינה.
תיקון שורש: ב-_labelFits המדידה הייתה של פריסה צרה. ב-maxLabelLines==1 ההתנהגות שקולה לקודמת (maxIntrinsicWidth > available). ב-2 שורות נבדקת קודם המילה הארוכה (minIntrinsicWidth אחרי פריסה לא חסומה) ואחר כך החריגה מהשורות. 5e73c1b15 / 0b4b59e48 נכונים.
קוראים: _labelFits רץ רק במסלול twoRowsWhenClipped עם 3 אפשרויות ומעלה (SettingsSegmentedTile צר, search_dialog, search_results_export). attached_libraries (maxLabelLines 2 בלי twoRows) והבורר של 2 אפשרויות לא עוברים בקוד שהשתנה.
תאום (מהטריאז'): בבורר של 2 אפשרויות, textOverflows בודק רק didExceedMaxLines. אין לזה מקרה אמיתי: ב-search_dialog maxLabelLines הוא 1, ובספריות המצורפות התוויות הן כמה מילים ברוחב חצי חלונית. לכן לא שיניתי.
עלות: עד שתי פריסות TextPainter לכל תווית במדידה, במקום אחת (4 אפשרויות = עד 8). זה זניח, ורק בבנייה של LayoutBuilder.
בדיקות של Y-PLONI: אין מצב, אין אסינכרוני, אין DB ואין חלון שני. זו מדידת פריסה טהורה.
בדיקות קשורות (60 קבצים, -j 1): בענף 1984 עברו, 2 דולגו, 0 נכשלו. ב-dev 1969/2/0. ההפרש הוא 15 הבדיקות החדשות.
analyze, format (--set-exit-if-changed) ו-ui_lint נקיים (0 חדשות). ה-baseline וה-golden לא השתנו.
קונפליקטים: נקי מול dev bcaafd11b, ואין קונפליקט חדש מול 72 PRs פתוחים.
אין הגדרה חדשה.
בדיקה חזותית: צריך צילומים מהאפליקציה האמיתית (יחידת shots) לפני ה-PR. המצבים מתוארים בהערה בסוף BODY.md.
