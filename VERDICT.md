READY
QA נפרד של prbody/split36-fix. ענף: refactor/split36 @ 719ef2d52e, בלי commits חדשים (לא נמצא מה לתקן). אין PR.
כותרת: פיצול קבצים ארוכים: רשימת ההיקף של החיפוש והחיפוש בתוך PDF (split36). אין Fixes/Refs (refactor).
הוכחה 1: ‏split_check.py ‏b9993cfda..719ef2d52: ‏MISSING code 0, ‏MISSING imports 0, ‏ADDED code 0, ‏38 שורות ייבוא/part/export/extension/סוגריים/2 הערות תיעוד. ‏NAMES 12->12, אין שם שנעלם. עברתי על כל 38 השורות: רק import/export show/part/part of, שלוש כותרות extension פרטיות וסוגריהן.
בקבצים הישנים נוספו רק שורות import/export/part (7 ו-4), כל השאר מחיקות.
בדיקה שלי, מעבר לסקריפט: ב-extension שם לא מוסמך נפתר קודם בהיקף הלקסיקלי (רמה עליונה/ייבוא) ורק אחר כך כ-this. בדקתי את כל השמות שבגוף שלושת ה-extensions: אין חבר של ה-State שיש לו שם זהה ברמה העליונה של הספרייה או בייבוא (השם הפרטי היחיד ברמה העליונה, ‏_eraNames, הוא באמת top-level גם ב-dev). ‏widget/context/mounted נפתרים ל-State כמו קודם.
שדות static שעברו (‏_nonWord, ‏_phraseQuotes, ‏_resultSpanKey) עברו עם כל המשתמשים בהם; analyze היה נכשל אחרת.
tear-off: מתודות שנרשמות ב-addListener/removeListener ‏(_onQueryChanged, ‏_onTextSearcherMatchesChanged, ‏_onNavigationQueryChanged) נשארו במחלקה. ה-tear-off היחיד של מתודת extension הוא _onPointer ל-Listener, שם השוויון לא משנה.
אין ב-extensions ‏setState, ‏@override או ‏@visibleForTesting.
הוכחה 2: מספר ההפניות בלי שורות import/export ב-lib/test/integration_test/tool: ‏isWholeLibrarySelection 3=3, ‏searchScopeSummary 5=5, ‏SearchScopeMenuLayout 5=5, ‏SearchResultTile 26=26. אף בדיקה או כלי לא קוראים את הקבצים כטקסט. ה-docs מזכירים רק את נתיבי הקבצים הישנים, שנשארו.
הוכחה 3: ‏flutter analyze על כל הפרויקט: נקי. ‏dart format על 8 הקבצים: נקי. ‏ui_lint: ‏0 חדשות, ‏baseline.json לא השתנה. כל אחד מ-7 ה-commits: ‏dart analyze lib/search lib/pdf_book test/search test/pdf_book נקי (האחרון = ראש הענף).
הוכחה 4 (כל הסוויטה): קראתי בעצמי את הלוגים של ריצות ה-CI של ה-fork. ‏53056296973 על 719ef2d52 בדיוק, ו-53056315040 על dev ‏b9993cfda. לכל shard אותם מספרים בשני הצדדים: 4755/7, 8363/54, 8176/20, 8104/39, 7994/19, 8001/26 (עברו/דולגו), ‏Windows ‏+25 ~16 בשניהם. בענף נכשלה בריצה הראשונה בדיקה אחת, ‏test/empty_library/import_schema_guard_test.dart, ועברה בריצה החוזרת. היא לא קשורה לקבצים (flaky).
מקומית, 327 קבצים (‏test/pdf_book, ‏test/search וכל בדיקה שמייבאת את הקבצים או את search_dialog/pdf_book_screen), ‏flutter test -j 2: ‏dev ‏+3985 ~5 -2, הענף ‏+3985 ~5 -2, אותם שני כשלים (library_index_life_test.dart, תלוי סביבה, גם ב-dev).
התנגשויות: ‏merge-tree מול dev העדכני ca66bd5a2: נקי. מול 77 PRים פתוחים (אחרי מיזוג עם dev העדכני): ‏0 התנגשויות חדשות, ואף PR לא נוגע בקבצים. מול refactor/split34, ‏split35, ‏func35-38, ‏split37, ‏perf/round-0101: נקי.
לא בדקתי: עלייה של האפליקציה תחת Xvfb (הוכחה 5 היא של היוצר, ולא חזרתי עליה).
בדיקה ויזואלית: לא נדרשת (העברת קוד בלבד).
ענף זמני tmp/split36-dev עדיין ב-fork, וצריך למחוק אותו ידנית.
