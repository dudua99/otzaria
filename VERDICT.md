READY
ענף refactor/split43 @ 0816528f1. הבסיס: 87c617a5b = ‏#8693 @ bcb90552c (לפי jan01 09:35Z) ועליו מיזוג refactor/split42 @ c7d073dfd ומיזוג refactor/func45 @ 7b9492bf3. שני commits של העברה בלבד, commit לכל קובץ חדש. אין PR.
קבצים: daf_source_coverage.dart ‏802→559 (daf_covered_sources 250). ‏scope_tree.dart ‏808→722 (scope_node 95). פירוט ב-TABLE.tsv.
למה אלה: שני הקבצים הארוכים ביותר ב-lib (מעל 800) שאף אחד מ-83 ה-PR הפתוחים לא נוגע בהם, וגם לא הבסיס (‏#8693, ‏split42, ‏func45), ולא ה-wip של func46 / speed67 / speed68 / speed69 שרצים עכשיו.
לא נלקחו: link_preview_overlay (ניסיתי והחזרתי: העברת InlineBookNotePreviewContent מעבירה את רשומת UIL-024 ‏<top> של ה-import של settings_exports לקובץ אחר, וזה אסור לפי 09:35Z), ‏alt_toc_flat_index (part של seforim_repository, ‏split31a מחכה), ‏error_reports_panel (rep8645), ‏file_system_library_provider (מחלקה אחת), ‏app_info_dialog (baseline), ושאר מה שכבר נדחה ב-split42.
part: אין. export show בקובץ הישן לכל שם ציבורי שעבר (8 שמות). אף קורא לא שונה.
שינויי שם (2, שניהם בתוך search/utils): ‏CategoryScopeNode._pruned→CategoryScopeNode.pruned, ‏BookScopeNode._aliasesAt→BookScopeNode.aliasesAt. הם נקראים מ-ScopeTree שנשאר בקובץ הישן.
baseline.json: ‏`git diff` מול dev ‏32216a1b2 ומול הבסיס ריק. אין רשומה לאף אחד מארבעת הקבצים.
הוכחה 1, split_check (87c617a5b מול HEAD): ‏NAMES 27→27, ‏gone 0, ‏new 0. ‏MISSING code 4 = שורות שני שינויי השם; ‏ADDED code 4 = אותן שורות עם השם החדש. ‏MISSING imports 0.
הוכחה 2: ההפניות ל-15 שמות (8 הציבוריים ו-_isValid, ‏_verified, ‏_displayed, ‏_anchoredRuns, ‏requireAnchoredRuns, ‏normalizedTitle, ‏normalizedSubtitle) ב-lib/test/integration_test/tool זהות לפני ואחרי. אין בדיקה שקוראת את הקבצים כטקסט.
הוכחה 3: ‏flutter analyze על כל הפרויקט: No issues found. ‏dart format: 0 שינויים. ‏ui_lint --check: 0 חדשות.
הוכחה 4: ‏207 קבצי בדיקה קשורים (-j 2, כ-root): ענף ‎+5297 ~13 -7, בסיס ‎+5297 ~13 -7, אותם 7 בשני הצדדים (בדיקות הרשאות כתיבה שלא עובדות כ-root). ‏CI של ה-fork (Flutter Tests): ענף 53121304948, בסיס 53121307104 (נדחף כ-tmp/split43-base). כל 18 ה-jobs עוברים בשני הצדדים, ה-shards זהים: ‏7734/19, ‏7769/44, ‏8253/11, ‏8410/82, ‏8553/47. בבסיס library_index_life_test נכשלה פעם ועברה ב-retry. בענף Build (Windows) נתקע בשלב Native report clipboard (בדיקת integration נייטיב) ועבר בהרצה חוזרת (attempt 2).
הוכחה 5: workflow זמני (ענף tmp/split43-run, ריצה 53122572812): ‏flutter build linux --debug ב-bookworm כמו ב-CI, והאפליקציה רצה 80 שניות תחת Xvfb ‏(he_IL, בלי ספרייה): יציאה 124 (עדיין רצה), ‏0 שורות FLUTTER ERROR / EXCEPTION CAUGHT / Unhandled Exception.
הוכחה 6: אין ייבוא חדש כבד. הקבצים החדשים מייבאים רק מה שהקובץ הישן כבר ייבא.
התנגשויות: merge-tree מול 83 ה-PR הפתוחים: 0 חדשות לעומת הבסיס. מול dev ‏32216a1b2: נקי. ‏pubspec.lock לא השתנה.
נמצא בדרך: אין.
ענפים זמניים שלא נמחקו: tmp/split43-base ו-tmp/split43-run. ה-push של המחיקה נקטע כאן (the remote end hung up), כמו ב-split42. צריך למחוק אותם ידנית.
