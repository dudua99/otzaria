READY
ענף refactor/split32-b @ 50968ae71, על dev ‏7c7efc06c. ארבעה commits, commit אחד לכל קובץ חדש, וכל אחד עומד בפני עצמו.
כותרת PR: פיצול library_bloc.dart, ‏page_shape_settings_panel.dart ו-attached_libraries_repository.dart לקבצים לפי נושא (העברה בלבד)
הקבצים: library_bloc.dart ‏941→526 (+242, ‏+186), ‏page_shape_settings_panel.dart ‏942→800 (+148), ‏attached_libraries_repository.dart ‏989→803 (+195). הפירוט ב-TABLE.tsv.
בחירת הקבצים: הקבצים החופשיים הארוכים ביותר אחרי אלה של split31a-e ו-split32a. אף אחד מ-73 ה-PRs הפתוחים (31.12 ‏16:40Z, ה-diff של כל PR מול ה-merge-base שלו) לא נוגע בהם. לא לקחתי את calendar_location.dart ‏(960): טבלת נתונים אחת של ערים.
השיטה: part עם extension פרטי, רק למתודות פרטיות. אין שינוי שם. בחלונית צורת הדף עברו רק מתודות שלא קוראות ל-setState (מוגן, אסור מתוך extension).
הוכחות:
1. split_check (‏split_check.txt): names 8→8, אף שם לא נעלם. MISSING code 5 = חמש שורות שקיבלו קידומת (שלוש קריאות לסטטיות של AttachedLibrariesRepository מתוך ה-extension, ושתי קריאות של המחלקה לסטטיות של _AttachedLibrariesFileOps). ADDED code 8 = אותן שורות (אחת נשברה לשלוש ב-dart format) ושורת הקובץ החדש ב-destructive_button_contract_test. השאר: part, ‏part of, כותרות extension, הערות וסוגריים.
2. ספירות ההפניות שוות לכל 28 השמות שעברו. ‏LibraryBloc ‏315→317, ‏_PageShapeSettingsPanelState ‏2→3 (כותרות extension), ‏AttachedLibrariesRepository ‏112→116 (כותרת + 3 קידומות), ‏_AttachedLibrariesFileOps ‏0→3.
3. flutter analyze על כל הפרויקט: נקי. dart format: נקי. ui_lint: אפס הפרות חדשות, ‏baseline.json לא השתנה.
4. CI מלא ב-fork: הענף run 53003769985 (tmp/split32b-probe), ‏dev run 53003773424 (tmp/split32b-dev = 7c7efc06c). שניהם success. shards 0-4 (עברו/דולגו): ‏7968/34, ‏8250/20, ‏8045/38, ‏7968/12, ‏8373/54 בשניהם. Responsive ‏8504, ‏Goldens ‏34, ‏Windows ‏25/16, ‏Keyed ‏13 בשניהם. ב-shard 2 של שניהם נכשלה בריצה הראשונה אותה בדיקה לא יציבה (library_index_life_test "the books a running build wrote are searched") ועברה בניסיון החוזר.
   בדיקות קשורות מקומית (140 קבצים, -j 2): בענף 3489 עברו / 16 דולגו, ב-dev אותו דבר. 6 "כשלי טעינה" בשניהם הם קבצי עזר בלי main שנכנסו לרשימה (library_panel_harness וכו'), לא בדיקות.
5. הפעלת האפליקציה ב-Linux על Xvfb, ספריית v41, בדיקת integration מקומית שלא נכנסת ל-PR: חיפוש בספרייה (174 תוצאות, 2 תיקיות), ברכות בצורת הדף + חלונית ההגדרות (בחירת המפרשים נבנתה), הוספה/סריקה/הסרה של תיקיית מסדים מצורפים. אפס שגיאות Flutter. הפלט זהה בענף וב-dev. (בריצה הראשונה של הענף, על תיקיית נתונים חדשה, הודפסה שורת debug ‏"[LibraryChanges] Bad state" מ-main_window_screen בסוף הבדיקה; בריצה החוזרת היא לא הופיעה. הקוד הזה לא נגע.)
6. אין ייבוא חדש. לקבצי part אין ייבוא משלהם.
התנגשויות: git merge-tree מול 73 ה-PRs הפתוחים: אף התנגשות חדשה לעומת dev. מול refactor/split31-a..e ו-wip/fix-func32: נקי. (ל-split32a עוד אין ענף.)
באג או כפילות שנמצאו בדרך: אין.
