## tabs/
## מה השתנה
קריאה מלאה של `test/tabs/bloc/tabs_bloc_test.dart` (165 בדיקות), שעד עכשיו לא נבדק כי PR פתוח נגע בו. השינוי נוגע בקובץ אחד:
- 4 בדיקות הוסרו כי בדיקות אחרות מריצות את אותו קוד באותו קלט, עם טענות שוות או חזקות יותר (בכל אחת הורצה מוטציה בקוד, והבדיקות שנשארו נכשלות).
- 2 בדיקות חוזקו: הן בדקו תוצאה שלא הייתה משתנה גם כשההתנהגות נשברת.

באף אחת מהבדיקות שהוסרו אין תג issue.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | `ace5dce6c` | `test/tabs/bloc/tabs_bloc_test.dart:816` — «פוקוס על טאב קיים בלי חיפוש אינו משדר UpdateSearchText» | `TabsBloc._propagateSearchToExistingTab` (`lib/tabs/bloc/tabs_bloc.dart:1011`), מ-`OpenOrFocusTab` (13 קוראים ב-`lib/`, למשל פתיחת תוצאת חיפוש בספר שכבר פתוח) | ה-bloc של הטאב הקיים לא היה טעון, ולטאב כזה החיפוש נדחה עד שהוא נטען (`tabs_bloc.dart:1038`) — כך שגם חיפוש ריק שנשלח לא היה נראה בבדיקה | אין | חוזקה: ה-bloc של הטאב הקיים טעון. מוטציה: הסרת `if (incomingTab.searchText.isEmpty) return;` — הבדיקה הישנה עוברת, החדשה נכשלת |
| 2 | `96581ab2d` | `test/tabs/bloc/tabs_bloc_test.dart:1682` — «AddTab בברירת מחדל מוסיף לסוף הרשימה גם כשהטאב הנוכחי באמצע» | `TabsBloc._insertTab` (`tabs_bloc.dart:662`), דרך `_onAddTab`; `OpenOrFocusTab` מוסיף טאב חדש דרך אותו `_onAddTab` (`:732`) | הבדיקה המקבילה מריצה את אותו קלט (שלושה טאבים, הנוכחי באמצע) דרך `OpenOrFocusTab`, שמגיע לאותו קוד, ובודקת אותו דבר (הטאב בסוף, והוא הנוכחי) | `tabs_bloc_test.dart:1738` «OpenOrFocusTab מעביר את insertAdjacent ל-AddTab כשהטאב חדש» | הוסרה — כפילות. מוטציה: ברירת המחדל ב-`_insertTab` מוסיפה סמוך לנוכחי — המקבילה נכשלת (ועוד שלוש בדיקות MRU) |
| 3 | `96581ab2d` | `test/tabs/bloc/tabs_bloc_test.dart:1712` — «AddTab עם insertAdjacent: true מכניס סמוך לטאב הנוכחי» | כנ"ל, הענף של `insertAdjacent` | החצי השני של אותה בדיקה מקבילה: אותו קלט, אותן טענות (הטאב באינדקס 2, והוא הנוכחי) | `tabs_bloc_test.dart:1738` | הוסרה — כפילות. מוטציה: `insertAdjacent` מוסיף לסוף — המקבילה ו-«AddTab ברקע מוסיף אחרי הנוכחי» נכשלות |
| 4 | `96581ab2d` | `test/tabs/bloc/tabs_bloc_test.dart:1920` — «RemapBookPaths ממפה נתיב PDF פתוח בזיכרון» | `TabsBloc._onRemapBookPaths` (`tabs_bloc.dart:519`); באפליקציה האירוע נשלח רק דרך `remapBookPathsAwaitable` (`:508`), מדיאלוג שינוי מיקום הספרייה (`change_location_dialog.dart:594`) | הבדיקה המקבילה מריצה את אותו קלט דרך הקריאה שהאפליקציה משתמשת בה, בודקת את אותו נתיב חדש, ובנוסף שה-Future מסתיים רק אחרי העדכון | `tabs_bloc_test.dart:2054` «remapBookPathsAwaitable ממתין לסיום המיפוי (זיכרון + שמירה)» | הוסרה — כפילות. מוטציה: `remapTabsInMemory` אינו ממפה — המקבילה נכשלת (ועוד חמש) |
| 5 | `96581ab2d` | `test/tabs/bloc/tabs_bloc_test.dart:2954` — «TextBookTab משמר pinpointHighlight ו-section index בעת clone» | `TextBookTab.clone` (`lib/tabs/models/text_tab.dart:464`, דרך `TextReadingSnapshot`), משכפול טאב ומתצוגה מפוצלת | טבלת השכפול והשמירה משכפלת טאב עם `pinpointHighlight` ו-`pinpointHighlightSectionIndex` בארבעה מצבי טעינה ובודקת את שניהם | `test/tabs/models/reading_snapshot_test.dart:55` «טקסט: $phase משמר תוצאות … בשכפול ובשמירה» | הוסרה — כפילות. מוטציה: השכפול מאבד את `pinpointHighlightSectionIndex` — 12 מקרי המקבילה נכשלים |
| 6 | `f057fced1` | `test/tabs/bloc/tabs_bloc_test.dart:3415` — «pinpointHighlight על טאב קיים — מוחל באמצעות pinpointHighlightSectionIndex» | `TabsBloc._propagatePinpointHighlightToExistingTab` (`tabs_bloc.dart:949`), מ-`OpenOrFocusTab` עם הדגשה ממוקדת (קישור לסעיף בספר שכבר פתוח) | השם מבטיח שהשורה נקבעת לפי `pinpointHighlightSectionIndex`, אבל בקלט גם `index` וגם `sectionIndex` היו 8 — קביעה לפי `index` עברה אותה | `tabs_bloc_test.dart:3505` «pinpointHighlight גובר על highlightText» תופסת את אותה מוטציה בקלט אחר | חוזקה: `index` 8 ו-`sectionIndex` 5, השורה המצופה 5. מוטציה: `pinpointHighlightSectionIndex ?? incomingTab.index` ← `incomingTab.index` — הבדיקה הישנה עוברת, החדשה נכשלת |

### מה נשאר ולמה (דוגמאות)
- «סגירת הטאב הפעיל באמצע מעבירה לטאב שהוצג לפניו» ו-«סגירת הפעיל חוזרת לטאב שהוצג לפניו ולא לשכן» — הראשונה בודקת את הטאב הפעיל באמצע, השנייה בקצה.
- «navigateToPositionIfReused ממקד טאב קיים של אותו ספר גם בכותרת אחרת» והקבוצה «טאב פתוח באותה כותרת עם יעד בשורה אחרת» (#2587) — כותרת שונה מול כותרת זהה; כל אחת נכשלת במוטציה אחרת.
- «פירוק תצוגה מפוצלת מחזיר את אותן חלוניות לרשימה» ו-«פירוק מחזיר את החלוניות במקום הטאב המפוצל» — רק הראשונה בודקת שהחלוניות לא שוחררו, רק השנייה את המקום ברשימה.

## בדיקות
- `test/tabs/` כולה, Flutter 3.50.1 על Linux, בסיס upstream/dev ‏`e34af2750` מול הענף:
  - בסיס: 1030 עברו, 0 דולגו, 0 נכשלו.
  - ענף: 1026 עברו, 0 דולגו, 0 נכשלו.
  - ההפרש (‎-4) הוא ארבע הבדיקות שהוסרו (החיזוק האחרון, בשורה 6, אינו משנה את המספר; `tabs_bloc_test.dart` אחריו: 161 עברו).
- כיסוי: `tabs_bloc_test.dart` עם `--coverage`, הקובץ מ-dev מול הקובץ בענף — אותן 4977 שורות מכוסות ב-`lib/`, אף שורה לא אבדה.
- כל המוטציות בטבלה הורצו בעותק נפרד של הקוד.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ: נקי.
- `git diff --stat upstream/dev...HEAD`: רק `test/tabs/bloc/tabs_bloc_test.dart` (6 שורות נוספו, 104 הוסרו); אף אחד מ-56 ה-PR הפתוחים (27.12) לא נוגע בו.

<!-- SUITE -->
