READY
QA בלתי תלוי של prbody/split32b-fix. ענף refactor/split32-b @ 50968ae71 (ללא שינוי, לא נוספו commits), על dev ‏7c7efc06c (dev לא זז).
כותרת PR: פיצול library_bloc.dart, ‏page_shape_settings_panel.dart ו-attached_libraries_repository.dart לקבצים לפי נושא (העברה בלבד). אין issue: זו שורת split, הרכז מאחד ל-PR אחד.
מה בדקתי בעצמי:
1. split_check.py (מ-cloud-notes) הרצה שלי: MISSING code 5, ‏ADDED code 8 = בדיוק חמש שורות הקידומת (AttachedLibrariesRepository._slugHolder/_fromProbe/_nextPriority מתוך ה-extension, ‏_AttachedLibrariesFileOps._deleteDatabaseFiles/_listDatabaseFiles מתוך המחלקה; אחת נשברה לשלוש ב-format) + שורת הקובץ החדש ב-destructive_button_contract_test. שמות ברמה העליונה 13→13 (ב-lib 11→11; המחבר כתב 8→8, כנראה גרסה אחרת של הסקריפט; תיקנתי ב-BODY). קראתי כל שורת ADDED.
2. ספירת הפניות ב-lib+test ל-31 שמות (כל המתודות שעברו + _probe/_commit/_copyDirectory): שוות. הפרשים רק ב-LibraryBloc ‏+2, ‏_PageShapeSettingsPanelState ‏+1 (כותרות extension), ‏AttachedLibrariesRepository ‏+4 (כותרת + 3 קידומות).
3. סמנטיקה: כל ה-emit בקבצי ה-extension הם פרמטר ה-Emitter או אותה קריאה שהייתה במחלקה; אין setState באף extension; on<...>(handler) עם tear-off של מתודת extension תקין; הסטטיות נקראות עם קידומת. אין בדיקה שקוראת את הקבצים כטקסט מלבד destructive_button_contract_test (עודכנה). אין שינוי ב-baseline/workflows/docs.
4. flutter analyze (כל הפרויקט, Flutter 3.50.1): No issues. ‏dart format על 8 הקבצים: 0 שינויים. ‏dart tool/ui_lint_cli.dart --check: תקין, 0 חדשות.
5. החבילה המלאה: קראתי בעצמי את יומני ה-CI בריצות 53003769985 (ענף, אותו sha) ו-53003773424 (dev): כל ה-jobs הצליחו; shards 0-4 ‏7962/34, ‏8243/20, ‏8041/38, ‏7954/12, ‏8366/54 זהים בשניהם; ב-shard 2 של שניהם אותה בדיקה לא יציבה (library_index_life_test) נכשלה ועברה בניסיון החוזר.
6. בדיקות קשורות מקומית (118 קבצים שמייבאים את הקבצים, רשימה משלי): ענף 3384 עברו / 9 דולגו, ‏dev ‏3384 / 9.
7. התנגשויות: merge-tree מול 302 ראשי ה-PR של upstream מ-#8000 שלא מוזגו: אף התנגשות חדשה (8213 ו-8306 כבר מוזגו ב-squash; 8221 מתנגש ב-dev באותם קבצים בדיוק). מול refactor/split31-a..e, ‏dead-3112, ‏dead-3112b, ‏wip/fix-split32a, ‏wip/fix-split32c, ‏wip/fix-func32, ‏wip/fix-dead33: נקי, אין קבצים משותפים.
8. סעיף 8 של QA.md (snapshot/רצפים מהירים/חלון שני/אזהרה=פעולה/עלות/מצב שהשתנה): לא רלוונטי, העברה בלבד בלי שינוי לוגיקה.
לא חזרתי על הפעלת האפליקציה ב-Xvfb (הוכחה 5 של המחבר); הבדיקות הקשורות מכסות את ה-bloc, החלונית והמאגר.
הגדרה חדשה: אין. בדיקה חזותית מקומית: לא נחוצה.
