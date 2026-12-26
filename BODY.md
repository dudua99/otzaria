## test/plugins/models

### מה השתנה
קובץ אחד: בדיקה אחת חוזקה. לא הוסרה שום בדיקה.

נקראו במלואן הבדיקות החדשות בשני קבצים: `plugin_search_dialog_item_test` ו-`plugin_search_field_action_test` (הקבוצה «מסנני ספר», 4 בדיקות — כל אחת נכשלת לבד במוטציה משלה, ולכן נשארו).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 457b81555 | `test/plugins/models/plugin_search_dialog_item_test.dart:291` «bookCategories ו-bookUids נבדקים מול היקף החיפוש, יחד עם המצב» | `PluginSearchDialogItem.fromPayload` — קריאת המסנן (`lib/plugins/models/plugin_search_dialog_item.dart:220-225`, ‏`supported: PluginFilterSearchScope.supportedFields`) ו-`isVisibleIn` (‏`:84`) — הפריטים של תוספים בדיאלוג החיפוש | השם מבטיח שגם `bookUids` נבדק, אבל בקלט היה רק `bookCategories`. לכן פריט שדוחה `bookUids` עבר | `test/plugins/services/plugin_extended_validator_startup_test.dart` (בודק שהמאמת מקבל `bookUids` ב-searchDialogItems), `test/plugins/models/plugin_book_filter_test.dart:243` (`bookUids` מול היקף חיפוש, ברמת המסנן בלבד) | חוזקה: נוסף פריט עם `bookUids: ['id:7']`. הוא מוצג בהיקף של הספר `/הלכה/id:7` ולא בהיקף של הקטגוריה `/הלכה`. מוטציה: `:223` ‏`supported` → רק `bookCategories` — הישנה עוברת, החדשה נכשלת |

### בדיקות
- `test/plugins/models` (התיקייה של הקובץ): בבסיס (upstream/dev f742cba60) ‏244 עברו / 0 נכשלו → בענף 244 / 0.
- כיסוי (`--coverage` על התיקייה): 1752 שורות מכוסות בבסיס = 1752 בענף; 0 שורות אבדו.
- המוטציה הורצה ב-worktree נפרד של upstream/dev, והקוד שוחזר אחריה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים. רק `test/` השתנה. אף אחד מ-28 ה-PR הפתוחים לא נוגע בקובץ.

<!-- SUITE -->
