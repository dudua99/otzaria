READY
QA בלתי תלוי (qa-7385nc2) לענף fix/selection-edge-null-check-7385 @ 8518b958c. לא נדרשו קומיטים נוספים.
כותרת PR: תיקון issue #7385 — הרחבת בחירה במקלדת ממשיכה כשקצה הבחירה מחוץ לתצוגה
Refs #7385 (לא Closes: ה-issue עצמו על מעבר טאבים בשתי אצבעות; מקרה Flutter שנותר מתועד תחת "להחלטת המתחזקים").
כישלון על הבסיס: הבדיקה החדשה הועתקה ל-worktree של upstream/dev ‏7ebeda0f2 ונכשלה בלחיצה 24 עם _TypeError Null check (‏+32 ‏-1). בענף: 33/33.
שורש: 0c54c5daa (27.11) הוסיף קריאה לא מוגנת ל-startGlyphHeight/endGlyphHeight; 491c09ee7 העביר אותה ל-_hitSelectionEdge (גם Shift+ימין/שמאל). אומת ב-git log -S.
התיקון: 7 שורות ב-_hitSelectionEdge, החזרת null כשה-getter של Flutter זורק. ב-Flutter 3.50.1 אין API ציבורי לבדוק אם startSelectionPoint ריק (selectable_region.dart: startGlyphHeight עושה startSelectionPoint!), ולכן on TypeError עקבי עם _selectionEndpoints הקיים בקובץ. שני הקוראים כבר מטפלים ב-null: נעילת הקצה מוותרת ומשאירה ל-Flutter; ב-Shift+ימין/שמאל ההתנהגות זהה למה שהיה לפני 491c09ee7.
סוויטות קשורות (235 קבצים: test/widgets/text + כל בדיקה שמייבאת את הקובץ או את 11 הקבצים שמשתמשים בו), flutter test -j 1: ענף 2977 עברו / 4 דולגו / 0 נכשלו; upstream/dev ‏2976 / 4 / 0. ההפרש = הבדיקה החדשה.
dart analyze ו-dart format --set-exit-if-changed נקיים על שני הקבצים. ui_lint: יציאה 0, אפס הפרות חדשות.
קונפליקטים: merge-tree נקי מול upstream/dev ‏7ebeda0f2; מול 104 ה-PR הפתוחים אין התנגשות חדשה (ב-#3036 אותם 33 קבצים מתנגשים גם מול dev).
RECHECK: ‏#7385 פתוח, אין PR פתוח שמכסה אותו, לא ב-HOLD.
אין שינוי חזותי, אין צורך בצילומים או בבדיקה חזותית מקומית.
