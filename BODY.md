## סידור שולחנות העבודה בגרירה

ברשימת שולחנות העבודה (בפס הכותרת) השולחנות מוצגים לפי סדר יצירתם, ואין דרך לשנות את הסדר. המתחזקים הסכימו על גרירה ידנית; סדר אוטומטי לפי שימוש לא נכלל כאן (לא הוחלט עליו).

### מה השתנה
- **גרירה:** גוררים שולחן ומשחררים אותו על שולחן אחר, והוא נכנס למקומו. קו בצבע הראשי מסמן איפה ייכנס: מעל השורה, או מתחתיה כשגוררים למטה. בעכבר הגרירה מתחילה מיד; במגע — בלחיצה ארוכה ואז תזוזה, כדי שהגלילה תמשיך לעבוד. לחיצה ארוכה במגע בלי תזוזה פותחת את תפריט השורה, כמו קודם (כמו ברצועת הכרטיסיות). לחיצה רגילה פותחת את השולחן כמו קודם.
- **בלי גרירה:** בתפריט השורה (לחיצה ימנית) נוספו "הזז למעלה" ו"הזז למטה" — אותן מילים ואייקונים כמו ברשימת הספריות המצורפות. בשורה הראשונה "הזז למעלה" מושבת, ובאחרונה "הזז למטה".
- **שמירה:** הסדר נשמר ברשימת השולחנות המשותפת (`mutateWorkspaces`), ולכן עובר לחלונות האחרים, נשמר בגיבוי וחוזר בשחזור, ונשאר אחרי הפעלה מחדש.
- בזמן חיפוש ברשימה אין גרירה ואין "הזז": הסדר המוצג הוא סדר ההתאמה ולא סדר הרשימה.
- רק שורה מאותה רשימה נכנסת למקום חדש. כרטיסייה או פריט אחר שנגררים מעל רשימת השולחנות (למשל כשהיא מוצמדת לצד) אינם מתקבלים שם, ומתנהגים כמו קודם.
- בלי הגדרה חדשה. מי שלא גורר לא רואה שום שינוי.

### איך
- `ItemsListView` (`lib/widgets/lists/items_list_view.dart`) קיבל `onReorder` אופציונלי. רק שולחנות העבודה משתמשים בו; ההיסטוריה והסימניות לא השתנו.
- הגרירה של סידור התוספים (`PluginReorderDraggable`) עברה ל-`ReorderDraggable` כללי (`lib/widgets/lists/reorder_draggable.dart`), ושתי הרשימות משתמשות בו. `PluginReorderDraggable` נשאר עם אותו שם ואותה התנהגות.
- ל-`ReorderDraggable` נוסף `onMenu` אופציונלי: כשהוא קיים, הלחיצה הארוכה במגע שייכת לגרירה (`ContextMenuLongPressOwner`), תזוזה אחריה גוררת ושחרור במקום פותח את התפריט (`openContextMenuWithin`). זה אותו דפוס של `_HeldTabPress` ברצועת הכרטיסיות. בלי זה התפריט ניצח את הגרירה ובמגע לא הייתה גרירה בכלל. רשימת התוספים לא מעבירה `onMenu` ולא השתנתה.
- מה שנגרר הוא אובייקט פרטי של הרשימה (`_ReorderDrag`), וה-`DragTarget` מקבל רק אותו. קודם `DragTarget<Object>` קיבל כל גרירה, ושחרור כרטיסייה על שורה זרק `TypeError` (`item as Workspace`).
- אירוע חדש `ReorderWorkspaces(workspaceId, newIndex)` ב-`WorkspaceBloc`. שולחן שנמחק בחלון אחר בזמן הגרירה — אין שינוי; מקום מעבר לסוף — לסוף.

Fixes #8467

## בדיקות
- חדשות: `test/workspaces/bloc/workspace_bloc_test.dart` (הזזה, שמירה ברשימה המשותפת, מזהה שנמחק, מקום מחוץ לטווח) ו-`test/workspaces/workspaces_view_test.dart` (גרירה בעכבר, "הזז למעלה/למטה" בתפריט, אין גרירה ואין "הזז" בזמן חיפוש, גרירה במגע מול תפריט בלחיצה ארוכה, כרטיסייה שנגררת על שורה אינה מתקבלת). נכשלות על dev ועוברות כאן.
- test/workspaces, test/widgets/lists, test/bookmarks, test/history, test/navigation, test/design_system/responsive, tools_management_panel_test, plugin_reorder_draggable_test, plugin_bridge_workspace_api_test:
  - הענף: 3,500 עברו, 1 נכשלה, 1 דולגה.
  - dev aa70ad07f: 3,494 עברו, 1 נכשלה, 1 דולגה (ההפרש = 6 הבדיקות החדשות).
  - הבדיקה שנכשלת בשניהם (`checkLibraryIsEmpty באנדרואיד: מסד שאינו קריא`) נכשלת רק כשמריצים כ-root, שם כל קובץ קריא.
- `dart analyze` ו-`dart format` נקיים על הקבצים שהשתנו; `dart tool/ui_lint_cli.dart`: 0 הפרות חדשות.
- `git merge-tree` מול ה-PR-ים הפתוחים, כולל #8407 (שגם הוא משנה את `workspaces_view.dart` ואת `items_list_view.dart`): אין התנגשות חדשה.

<!-- SUITE -->

## צילומים מהאפליקציה
אפליקציית Linux אמיתית (build debug) על Xvfb, ממשק בעברית, ספרייה v44, חלון 1280x800. לפני = dev aa70ad07f, אחרי = הענף 320292a86.

- תפריט השורה של "שיעור גמרא", לפני (שמאל) ואחרי (ימין): ![תפריט](https://raw.githubusercontent.com/dudua99/otzaria/7fb090b9c2e68fbd908cbeab4332295386db889d/compare_menu.png)
- אחרי גרירה של "הכנה לשבת" אל "לימוד יומי", לפני (שמאל: בלי שינוי) ואחרי (ימין: "הכנה לשבת" עלה למקומו): ![אחרי שחרור](https://raw.githubusercontent.com/dudua99/otzaria/7fb090b9c2e68fbd908cbeab4332295386db889d/compare_dropped.png)
- בזמן הגרירה, אחרי: [after_dragging.png](https://raw.githubusercontent.com/dudua99/otzaria/7fb090b9c2e68fbd908cbeab4332295386db889d/after_dragging.png); לפני: [before_dragging.png](https://raw.githubusercontent.com/dudua99/otzaria/7fb090b9c2e68fbd908cbeab4332295386db889d/before_dragging.png)
- אחרי הפעלה מחדש של האפליקציה הסדר החדש נשמר: [restart_list.png](https://raw.githubusercontent.com/dudua99/otzaria/7fb090b9c2e68fbd908cbeab4332295386db889d/restart_list.png)
