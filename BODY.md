## סידור שולחנות העבודה בגרירה

ברשימת שולחנות העבודה (בפס הכותרת) השולחנות מוצגים לפי סדר יצירתם, ואין דרך לשנות את הסדר. המתחזקים הסכימו על גרירה ידנית; סדר אוטומטי לפי שימוש לא נכלל כאן (לא הוחלט עליו).

### מה השתנה
- **גרירה:** גוררים שולחן ומשחררים אותו על שולחן אחר, והוא נכנס למקומו. קו בצבע הראשי מסמן איפה ייכנס: מעל השורה, או מתחתיה כשגוררים למטה. בעכבר הגרירה מתחילה מיד; במגע — בלחיצה ארוכה, כדי שהגלילה תמשיך לעבוד. לחיצה רגילה פותחת את השולחן כמו קודם.
- **בלי גרירה:** בתפריט השורה (לחיצה ימנית) נוספו "הזז למעלה" ו"הזז למטה" — אותן מילים ואייקונים כמו ברשימת הספריות המצורפות. בשורה הראשונה "הזז למעלה" מושבת, ובאחרונה "הזז למטה".
- **שמירה:** הסדר נשמר ברשימת השולחנות המשותפת (`mutateWorkspaces`), ולכן עובר לחלונות האחרים, נשמר בגיבוי וחוזר בשחזור, ונשאר אחרי הפעלה מחדש.
- בזמן חיפוש ברשימה אין גרירה ואין "הזז": הסדר המוצג הוא סדר ההתאמה ולא סדר הרשימה.
- בלי הגדרה חדשה. מי שלא גורר לא רואה שום שינוי.

### איך
- `ItemsListView` (`lib/widgets/lists/items_list_view.dart`) קיבל `onReorder` אופציונלי. רק שולחנות העבודה משתמשים בו; ההיסטוריה והסימניות לא השתנו.
- הגרירה של סידור התוספים (`PluginReorderDraggable`) עברה ל-`ReorderDraggable` כללי (`lib/widgets/lists/reorder_draggable.dart`), ושתי הרשימות משתמשות בו. `PluginReorderDraggable` נשאר עם אותו שם ואותה התנהגות.
- אירוע חדש `ReorderWorkspaces(workspaceId, newIndex)` ב-`WorkspaceBloc`. שולחן שנמחק בחלון אחר בזמן הגרירה — אין שינוי; מקום מעבר לסוף — לסוף.

Fixes #8467

## בדיקות
- חדשות: `test/workspaces/bloc/workspace_bloc_test.dart` (הזזה, שמירה ברשימה המשותפת, מזהה שנמחק, מקום מחוץ לטווח) ו-`test/workspaces/workspaces_view_test.dart` (גרירה בעכבר, "הזז למעלה/למטה" בתפריט, אין גרירה ואין "הזז" בזמן חיפוש). נכשלות על dev ועוברות כאן.
- test/workspaces, test/widgets/lists, test/bookmarks, test/history, בדיקות התוספים (plugin_reorder_draggable_test, tools_management_panel_test), a11y_cross_cutting_test, personal_tools_responsive_test, ב-`flutter test -j 1`:
  - הענף: 960 עברו, 0 נכשלו, 1 דולגה.
  - dev aa70ad07f: 956 עברו, 0 נכשלו, 1 דולגה (ההפרש = 4 הבדיקות החדשות).
- `dart analyze` ו-`dart format` נקיים על הקבצים שהשתנו; `dart tool/ui_lint_cli.dart`: 0 הפרות חדשות.
- `git merge-tree` מול 42 ה-PR-ים הפתוחים, כולל #8407 (שגם הוא משנה את `workspaces_view.dart` ואת `items_list_view.dart`): אין התנגשות חדשה.

<!-- SUITE -->

## צילומים מהאפליקציה
אפליקציית Linux אמיתית (build debug) על Xvfb, ממשק בעברית, ספרייה v44, חלון 1280x800. לפני = dev aa70ad07f, אחרי = הענף 320292a86.

- תפריט השורה של "שיעור גמרא", לפני (שמאל) ואחרי (ימין): ![תפריט](https://raw.githubusercontent.com/dudua99/otzaria/7fb090b9c2e68fbd908cbeab4332295386db889d/compare_menu.png)
- אחרי גרירה של "הכנה לשבת" אל "לימוד יומי", לפני (שמאל: בלי שינוי) ואחרי (ימין: "הכנה לשבת" עלה למקומו): ![אחרי שחרור](https://raw.githubusercontent.com/dudua99/otzaria/7fb090b9c2e68fbd908cbeab4332295386db889d/compare_dropped.png)
- בזמן הגרירה, אחרי: [after_dragging.png](https://raw.githubusercontent.com/dudua99/otzaria/7fb090b9c2e68fbd908cbeab4332295386db889d/after_dragging.png); לפני: [before_dragging.png](https://raw.githubusercontent.com/dudua99/otzaria/7fb090b9c2e68fbd908cbeab4332295386db889d/before_dragging.png)
- אחרי הפעלה מחדש של האפליקציה הסדר החדש נשמר: [restart_list.png](https://raw.githubusercontent.com/dudua99/otzaria/7fb090b9c2e68fbd908cbeab4332295386db889d/restart_list.png)
