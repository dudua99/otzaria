## מה השתנה

פיצול של שלושה קבצים ארוכים לקבצים לפי נושא. העברה בלבד: אין שינוי בהתנהגות, אין שינוי שם, ואין קוד חדש.

| קובץ | לפני | אחרי | קבצים חדשים |
|---|---|---|---|
| `lib/library/bloc/library_bloc.dart` | 941 | 526 | `library_bloc_search.dart` (242), `library_bloc_paths.dart` (186) |
| `lib/text_book/view/page_shape/page_shape_settings_panel.dart` | 942 | 800 | `page_shape_commentator_picker.dart` (148) |
| `lib/attached_libraries/repository/attached_libraries_repository.dart` | 989 | 803 | `attached_libraries_file_ops.dart` (195) |

- **מסך הספרייה (LibraryBloc):** חיפוש הספרים (השאילתה, החיפוש ותוצאותיו, ספרי מחבר, הסינון לפי מחבר, קטגוריה, נושאים וסוג התאמה) עבר לקובץ אחד. הטיפול בתיקיות הספרייה (החלפת תיקיית הספרייה ותיקיית HebrewBooks, חילוץ zip, ניקוי ספרים של תיקיות אישיות שהוסרו) עבר לקובץ שני.
- **חלונית ההגדרות של צורת הדף:** בחירת המפרש לכל טור (הרשימה הנפתחת, והקבוצות והמסננים שלה).
- **מסדים מצורפים:** פעולות הקבצים: העתקת קובץ מיובא לתיקייה המנוהלת, החלפת קובץ מסד עם גיבוי ושחזור, ורשימה, העתקה ומחיקה של קובצי מסד.

השיטה: קובץ `part` עם `extension` פרטי, רק למתודות פרטיות. המתודות הציבוריות נשארו במחלקות, כי בבדיקות יש מחלקות שמממשות את `LibraryBloc`. נתיבי הייבוא הציבוריים לא השתנו, ולקבצי ה-part אין ייבוא משלהם.

בחלונית צורת הדף עברו רק המתודות שלא קוראות ל-`setState`. ‏`setState` מוגן (protected), ולכן אסור לקרוא לו מתוך extension. כרטיסי התצוגה והמפרשים קוראים לו, ולכן הם נשארו בקובץ המקורי.

השינויים היחידים בשורות קוד: קריאה למתודה סטטית מתוך extension, או למתודה סטטית של extension מתוך המחלקה, חייבת קידומת. לכן חמש שורות ב-`attached_libraries` מקבלות קידומת: `AttachedLibrariesRepository._slugHolder`, ‏`._fromProbe`, ‏`._nextPriority` בקובץ החדש, ו-`_AttachedLibrariesFileOps._deleteDatabaseFiles`, ‏`._listDatabaseFiles` בקובץ המקורי. ‏`dart format` שבר אחת מהן לשלוש שורות.

הבדיקה `destructive_button_contract_test.dart` קוראת את קוד חלונית צורת הדף כטקסט, ולכן היא סורקת עכשיו גם את הקובץ החדש.

commit אחד לכל קובץ חדש, וכל commit עומד בפני עצמו (analyze של התיקייה נקי אחרי כל אחד).

## בדיקות

- `split_check.py` (השוואת שורות בין dev לענף): שמות ברמה העליונה 13→13 (ב-lib לבד 11→11), אף שם לא נעלם. ‏MISSING code 5: רק חמש שורות הקידומת שלמעלה.
- ספירת ההפניות לכל 28 השמות שעברו, ב-lib וב-test: שוות. ‏`LibraryBloc` ‏315→317 ו-`_PageShapeSettingsPanelState` ‏2→3 (כותרות extension), ‏`AttachedLibrariesRepository` ‏112→116 (כותרת extension ושלוש קידומות).
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי. `dart tool/ui_lint_cli.dart`: אפס הפרות חדשות, ‏baseline.json לא השתנה.
- CI מלא (Flutter Tests) על הענף ועל dev באותו בסיס: הכול עבר בשניהם. ‏shards 0-4 (עברו/דולגו, כפי שמודפס ביומן): ‏7962/34, ‏8243/20, ‏8041/38, ‏7954/12, ‏8366/54 בשניהם. ב-shard 2 של שניהם נכשלה אותה בדיקה לא יציבה שלא קשורה לשינוי (`library_index_life_test`: the books a running build wrote are searched) ועברה בניסיון החוזר. Responsive ‏8504, ‏Goldens ‏34, ‏Windows ‏25/16, ‏Keyed semantic ‏13 בשניהם.
- בדיקות קשורות מקומית (140 קבצים שמייבאים את הקבצים שנגעתי בהם, ו-test/attached_libraries): בענף 3489 עברו ו-16 דולגו, וב-dev אותו דבר בדיוק.
- בדיקה בלתי תלויה מקומית: 118 קובצי הבדיקה שמייבאים את שלושת הקבצים (`flutter test -j 4`): בענף 3384 עברו ו-9 דולגו, וב-dev ‏7c7efc06c אותו דבר בדיוק.
- הפעלת האפליקציה האמיתית ב-Linux על Xvfb, עם ספריית v41: חיפוש "ברכות" במסך הספרייה (174 ספרים, 2 תיקיות), פתיחת ברכות בצורת הדף ופתיחת חלונית ההגדרות עם בחירת המפרשים, והוספה, סריקה והסרה של תיקיית מסדים מצורפים. אפס שגיאות Flutter. הפלט זהה ל-dev.
<!-- SUITE -->
