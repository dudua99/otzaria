אוצריא הולכת אחרי ערכת הניגודיות שנבחרה ב-Windows (בקשת בעל הפרויקט; אין issue).

## מה היה חסר

ב-Windows אפשר לבחור **ערכת ניגודיות** (הגדרות > נגישות > ערכות ניגודיות: Aquatic, Desert, Dusk, Night sky, או ערכה מותאמת, למשל צהוב על שחור). משתמשים עם רגישות בעיניים שלא יכולים לקרוא טקסט לבן על רקע בהיר בוחרים בה, וכל התוכנות במערכת עוברות לצבעים שבחרו.

אוצריא התעלמה מזה. המנוע של Flutter מעביר לאפליקציה רק את הדגל "ערכת ניגודיות פעילה" (`MediaQuery.highContrast`), בלי הצבעים, ו-`MaterialApp` ב-`lib/app.dart` לא קיבל `highContrastTheme`, ולכן האפליקציה נשארה בצבעים שלה.

אין כאן הגדרה חדשה באפליקציה: היא פשוט הולכת אחרי מה שהמשתמש כבר בחר ב-Windows.

## השינוי

- **`lib/theme/windows_contrast_theme.dart`** (חדש): קורא את שמונת צבעי המערכת ב-`GetSysColor` (רקע, טקסט, קישור, טקסט מושבת, בחירה וטקסט הבחירה, כפתור וטקסט הכפתור) ובונה מהם `ColorScheme` ו-`AppSurfaceColors`:
  - כל המשטחים (קריאה, לוחות, סרגל, דיאלוגים, תפריטים) ברקע של Windows, והטקסט, הטקסט המשני והכותרות בכל הרמות בצבע הטקסט של Windows: בדיוק הניגודיות של הערכה.
  - קישורים ופעולה ראשית בצבע הקישור של Windows; שורה נבחרת, לשונית פעילה ותוצאת החיפוש הנוכחית בצבעי הבחירה של Windows; טקסט מושבת ב-GrayText.
  - המשטחים כבר לא נבדלים בגוון, ולכן ביניהם קו דק בצבע הטקסט (אותו מנגנון של `regionBorder` בערכת "לבן"): דיאלוג, תפריט, tooltip.
  - הבהירות (בהיר/כהה) לפי הרקע של הערכה, לא לפי בחירת בהיר/כהה באפליקציה.
- **`lib/app.dart`**: הערכה נמסרת ל-`highContrastTheme` ול-`highContrastDarkTheme`. `MaterialApp` בוחר בה לפי הדגל, וכשהמשתמש מכבה את ערכת הניגודיות חוזרת בדיוק ערכת האפליקציה (צבע, בהיר/כהה) שהייתה.
- **`windows/runner/flutter_window.cpp`**: מעבר בין שתי ערכות ניגודיות (למשל Aquatic ל-Night sky) לא משנה את הדגל של המנוע. ה-runner שולח `otzaria/system_colors` "changed" ב-`WM_SYSCOLORCHANGE`, והאפליקציה קוראת את הצבעים מחדש. ההודעה משודרת לכל החלונות העליונים; כל החלונות (גם חלון שני) באותו isolate.
- **`lib/theme/app_surfaces.dart`**: בערכת הניגודיות כותרות h3–h6 לא מוחלשות לאפור, הקישור לא הופך לאפור כשצבע הקישור לא רווי, ותוצאת החיפוש הנוכחית בצבעי הבחירה של Windows במקום הצהוב הקבוע. הסימון הקבוע (?mark) נשאר רקע שקוף מתחת לטקסט.

ב-macOS, Linux ו-Android אין שינוי: הערכה נבנית רק ב-Windows, וגם שם רק כשהדגל דלוק. כשהאפשרות ב-Windows כבויה אין קריאה ל-`GetSysColor` בכלל.

### עלות
קריאה ישירה ב-user32, בלי COM ובלי שום דבר בהפעלה: נקראת רק כשהדגל דלוק, בבניית `App`, והערכה נשמרת עד שהצבעים משתנים. נמדד ב-Windows: 1,000 קריאות של שמונת הצבעים ב-8.7ms, כלומר כ-9 מיקרו-שניות לקריאה.

## איך מפעילים ב-Windows
הגדרות > נגישות > ערכות ניגודיות > בוחרים ערכה > החל (או Alt שמאלי + Shift שמאלי + Print Screen). האפליקציה מתעדכנת מיד, בלי הפעלה מחדש.

## מה לא משתנה
- עמודי PDF נשארים כמו שהם (תוכן המסמך).
- דפים של תוספים (WebView2) עוברים לבד לצבעי המערכת (forced-colors) של Edge.
- צבע שנקבע בתוך ה-HTML של ספר, צבעי אירועי לוח השנה וכפתורי החלון (שחור/לבן לפי הבהירות) לא שונו כאן. כפתורי החלון קריאים בכל חמש הערכות שנבדקו.

## בדיקות
- `test/theme/windows_contrast_theme_test.dart` (חדש, 9 בדיקות): ערכת ניגודיות פעילה, האפליקציה מקבלת את צבעי המערכת גם כשנבחר בה "כהה" (Desert בהיר); כיבוי מחזיר בדיוק את ערכת האפליקציה; במערכת אחרת עם דגל ניגודיות אין שינוי; הודעת `changed` מה-runner בונה מחדש; ולכל אחת מחמש הערכות (Aquatic, Desert, Dusk, Night sky, צהוב על שחור): טקסט, טקסט משני וכל רמות הכותרות בדיוק בניגודיות של Windows, הקישור בצבע הקישור של Windows, התוצאה הנוכחית בצבעי הבחירה, ושורה עם רקע שקוף (סימון, הדגשה זמנית, בחירת טקסט) לפחות 4.5:1.
- הבדיקה נכשלת על dev (הקובץ `windows_contrast_theme.dart` לא קיים שם: האפליקציה לא מגיבה לערכת ניגודיות בכלל).
- `flutter test -j 1` על test/theme, test/design_system, test/widgets/smart_text ועוד 6 קבצים שבודקים כותרות, קישורים והדגשות: **בענף 3603 עברו, 0 נכשלו; ב-dev 3594 עברו, 0 נכשלו** (ההפרש: 9 הבדיקות החדשות).
- QA, טווח רחב יותר: `flutter test -j 1` על 100 קבצים ותיקיות (test/theme, test/design_system, test/widgets/smart_text וכל קובץ בדיקה שמייבא את `app_surfaces.dart` או `app_theme_data.dart`): **בענף 5,097 עברו, 0 נכשלו; ב-dev 5,088 עברו, 0 נכשלו** (ההפרש: 9 הבדיקות החדשות). בשתי ההרצות 5 קבצי עזר שאינם בדיקות (בלי `main`) נטענו בגלל הבחירה ונכשלו בטעינה באותו אופן.
- `flutter analyze` על כל הפרויקט: נקי. `dart format`: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות, ה-baseline לא השתנה.

- **סבב שני:** `test/theme/contrast_pairs_test.dart` (חדש, 240 בדיקות: 48 מקרים × 5 ערכות) נכשל על 3a2c1889f ב-43 מקרים (ערכים בטבלה למטה) ועובר בענף. `test/theme` כולו: 534 עברו.
- סבב שני, `flutter test -j 1` על 234 קבצים (כל בדיקה שמייבאת קובץ ששונה, ו-test/theme, test/design_system): **בענף 6,824 עברו; ב-dev 6,577 עברו, 0 נכשלו** (ההפרש: הבדיקות החדשות). בענף נכשלו בהרצה הזו 2: "אין baseline מת" של ui_lint (תוקן ב-0059c747f: ה-baseline ו-CI_ENFORCEMENT עודכנו, ואחריו `ui_lint_test` ו-`ci_enforcement_catalog_test` עוברים 150/150), ו-`app_fonts_native_families_test` שהתנגש על קובץ ב-/tmp עם הרצת dev המקבילה (לבד: 15/15).
- סבב שני: `dart analyze` ו-`dart format` על כל הקבצים: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.

<!-- SUITE -->

## בדיקה ב-Windows אמיתי
הרצה ב-runner של GitHub על windows-2025 (build debug של ה-runner מהענף, כולל השינוי ב-`flutter_window.cpp`; מנוע Flutter הרשמי 3.50.1 ולא המנוע המתוקן, שהשינויים בו לא נוגעים בערכת ניגודיות). אפליקציית בדיקה ש-`MaterialApp` שלה בנוי כמו ב-`lib/app.dart`; הערכה הוחלפה בזמן ריצה ב-`SystemParametersInfo(SPI_SETHIGHCONTRAST)`, ונמדדו הדגל, הערכה ו**הפיקסלים שצוירו בפועל**:

| מצב | הדגל | צבעי Windows (רקע / טקסט / קישור) | הערכה באפליקציה | הצבע השולט בפיקסלים |
|---|---|---|---|---|
| כבוי | false | — | ערכת האפליקציה FDF7FF / 1D1B20 | FDF7FF 67%, 1D1B20 10% |
| Aquatic | true | 202020 / FFFFFF / 75E9FC | 202020 / FFFFFF / 75E9FC, כהה | 202020 68%, FFFFFF 11% |
| Desert | true | FFFAEF / 3D3D3D / 1C5E75 | FFFAEF / 3D3D3D / 1C5E75, בהיר | FFFAEF 67%, 3D3D3D 10% |
| Dusk | true | 2D3236 / FFFFFF / 70EBDE | 2D3236 / FFFFFF / 70EBDE, כהה | 2D3236 68%, FFFFFF 11% |
| Night sky | true | 000000 / FFFFFF / 8080FF | 000000 / FFFFFF / 8080FF, כהה | 000000 71%, FFFFFF 11% |
| כבוי שוב | false | — | **זהה בדיוק** לערכה שלפני | FDF7FF 67%, 1D1B20 10% |

- כל מעבר הגיע לאפליקציה תוך 0.3–1 שניות, בלי הפעלה מחדש.
- בשלושת המעברים שבין ערכה לערכה הדגל של המנוע נשאר true, והעדכון הגיע רק דרך ההודעה החדשה של ה-runner (`WM_SYSCOLORCHANGE`; המונה עלה 1→2→3→4). `App` תלוי רק בדגל (`MediaQuery.highContrastOf`), ולכן בלי ההודעה לא היה נבנה מחדש במעברים האלה.

## האפליקציה המלאה ב-Windows
הרצה נוספת, בלי קוד בדיקה בתוך האפליקציה: `main.dart` המלא עם ספריית v44, build profile ב-windows-2025, פעם על dev (‏1276864e5) ופעם על הענף. הערכה הוחלפה בזמן ריצה (`SPI_SETHIGHCONTRAST`, ולערכה המותאמת `SetSysColors`).

| בדיקה | dev | הענף |
|---|---|---|
| ערכת האפליקציה בכל חמש הערכות (Aquatic, Desert, Dusk, Night sky, צהוב על שחור) | נשארת בצבעי האפליקציה (FFF8F4 / 201B13) | בדיוק צבעי Windows (רקע / טקסט / קישור) |
| צהוב על שחור: פיקסלים שאינם שחור, צהוב, טורקיז או ירוק (קריאה, הגדרות, חיפוש, דיאלוג, תפריט) | — | אין, מלבד כפתורי החלון ומילוי שורה בפוקוס (ראו למטה) |
| דיאלוג פתוח בזמן ההחלפה | נשאר פתוח | נשאר פתוח |
| מקום הקריאה בזמן ההחלפה ובכיבוי | 1800 → 1800 | 1800 → 1800 |
| כיבוי הניגודיות | — | חוזרת בדיוק ערכת האפליקציה (FFF8F4 / 201B13 / 805610) |
| חלון שני: צבעי הערכה בחלון הראשי ובחלון השני (Night sky, ואז צהוב על שחור, ואז כיבוי) | צבעי האפליקציה בשניהם | שני החלונות עוברים יחד בכל שלב, גם במעבר בין שתי ערכות |
| כשהניגודיות כבויה: בניות מחדש של `MaterialApp` בארבע פעולות רגילות (הגדרות, חזרה לקריאה, גלילה) | 0 | 0 |
| גלילה בספר עם מפרשים, 150 פריימים, build p50 / p90 (µs), ניגודיות כבויה | 1432 / 2191 | 1476 / 2362 |
| אותו דבר ב-Night sky | 1459 / 2259 | 1422 / 2203 |

- הבדיקה `isContrastScheme` בכל כותרת וקישור לא עולה כלום במדידה: כשהערכה פעילה ה-`ColorScheme` של `Theme.of` הוא אותו אובייקט שנבנה, ולכן ההשוואה נעצרת ב-`identical`; כשהיא כבויה `_activeScheme` הוא null (או סכמה בבהירות אחרת), וההשוואה נעצרת מיד.
- כשהאפשרות כבויה אין קריאה ל-`GetSysColor`: `themeFor` חוזר לפני הקריאה כשהדגל כבוי.
- הערכה הכהה נבנית ב-`AppThemeData.light`; זה בסדר, כי `AppThemeData.dark` היא אותה פונקציה בדיוק, והבהירות נקבעת לפי ה-`ColorScheme`. אין בקוד בדיקה של `AppThemeData.dark` לבד.
- פקדים (בדיאלוג הבדיקה, כל אחד גם מושבת): מתגים, תיבות סימון, כפתורי רדיו, שבבים, מחוון ופס התקדמות נראים בכל הערכות; טבעת הפוקוס של האפליקציה (`AppFocusRing`) בצבע הקישור של Windows.

### מה עוד לא בצבעי Windows (לא חוסם)
- פקד מושבת מצויר ב-38% מצבע הטקסט (ברירת המחדל של Material 3), לא ב-GrayText של Windows: ב-Night sky ‏#616161 על שחור (בערך 3.3:1). לסגור את זה צריך ערכת רכיב לכל פקד; לא נעשה כאן.
- כפתורי החלון בסרגל הכותרת לבנים/אפורים גם בצהוב על שחור.
- מילוי הפוקוס של `ListTile` נסגר בסבב השני (למטה).

## שורה נבחרת: הטקסט בזוג הבחירה של Windows (סבב שני, אחרי סגירת #8564)

המתחזק מצא ש-#8564 לא עמד בעיקר: הערכה ממפה את צבע הבחירה של Windows ל-`secondaryContainer` ואת טקסט הבחירה ל-`onSecondaryContainer`, אבל הרכיבים המשותפים צובעים את מה שעל שורה נבחרת ב-`onSurface`, `onSurfaceVariant` ו-`primary`. בצהוב על שחור: צהוב על צהוב. זה נכון, ונמדד.

### איך נמדד
גלאי חדש (`test/support/contrast_audit.dart`): לכל טקסט ואייקון בעץ הוא קורא את הצבע מה-span, מצייר את העץ שוב **בלי טקסט**, וקורא את הרקע מהפיקסלים שמתחתיו. כך נמדד מה שהמשתמש רואה, גם רקע חצי שקוף מעל משטח אחר, ולא זוג שמחושב מהערכה (בדיוק מה שהוחמץ). סף: 4.5 לטקסט, 3 לאייקון. `test/theme/contrast_pairs_test.dart` מריץ אותו על הרכיבים המשותפים ועל הגוונים בחמש הערכות.

### מה השתנה
- **מקור אחד לזוג:** `AppSurfaces.onSelectedTheme(theme)` בונה בערכת הניגודיות ערכה שבה **כל** זוג הוא צבע הבחירה וטקסט הבחירה של Windows (גם `onSurface`, `onSurfaceVariant`, `primary` והמשטחים). הווידג'ט `OnSelectedRow` מעביר אותה לתוכן שמצויר על רקע הבחירה. בשאר הערכות שניהם מחזירים את הערכה ואת התוכן כמו שהם, בלי שכבה נוספת בעץ.
- הרכיבים שצובעים רקע בחירה עברו אליו: עץ הניווט ותוכן העניינים (`NavTreeTile`), שורות הספרייה (ספר, קטגוריה, "הצג עוד"), תוצאות איתור מקור, תוצאה חיצונית וסרגל "נבחרו", אריחי הכלים והתוספים, רשימת הכרטיסיות, `AppCard` ו-`ResultCardFrame` נבחרים, לשונית ההיסטוריה, תמונת עמוד PDF נבחרת, `StatusChip`, והיעד בעורך התיקון.
- **הכיוון ההפוך:** תווית הסרגל הנבחרת יושבת על רקע החלון ולא על הגלולה, וצבעה היה טקסט הבחירה (ב-Night sky ‏2B2B2B על שחור). עכשיו `AppSurfaces.selectedLabel`: צבע הטקסט בערכת הניגודיות.
- הלשונית הנבחרת (`TabBar`) בטקסט הבחירה.
- **גוון שורה בספר** (סימון ?mark, הדגשה זמנית אחרי מעבר): בשורה נשארים הטקסט והקישורים של הספר, ולכן אי אפשר לצבוע אותה בצבע הבחירה. `WindowsContrastTheme.lineTint`: צבע הקישור באטימות הגבוהה ביותר (עד 30%) שבה גם הטקסט וגם הקישור נשארים 4.5:1, מחושב מהערכה של המשתמש (גם ערכה מותאמת).
- **גוון חצי שקוף של צבע הבחירה** שעליו טקסט הבחירה (כרטיס יום מיוחד בלוח השנה, סיכום הסימון בשמור וזכור, מצב הסנכרון בלוח השנה): בערכת הניגודיות אטום (`AppSurfaces.selectedTint`).
- **מילוי פוקוס המקלדת** (`ThemeData.focusColor`, נשאר פתוח בסבב הקודם): `lineTint`.
- עברתי על כל 43 השימושים הישירים ב-`secondaryContainer` ב-lib. מה שלא שונה כבר מצייר עליו `onSecondaryContainer` (באנרים, צ'יפים, כפתור טוני, קופסאות אייקון, `AppSegmentedControl`), או גוון 40% עם `onSurface` שנמדד קריא בכל הערכות (שורת סעיף בשמור וזכור, יום מיוחד ברשת). `plugin_bridge_adapter` רק מעביר את הצבעים לתוספים.
- ui_lint: שתי שקיפויות מקומיות פחות (UIL-016), ה-baseline ו-CI_ENFORCEMENT עודכנו (490 → 488).

### טבלת הזוגות (הניגודיות הנמוכה ביותר במקום, לפני → אחרי)
לפני = 3a2c1889f.

| מקום ומצב | Aquatic | Desert | Dusk | Night sky | צהוב על שחור |
|---|---|---|---|---|---|
| שורת עץ / תוכן עניינים, נבחרת | 1.46 → 7.89 | 1.44 → 7.00 | 1.91 → 7.33 | 1.78 → 7.96 | 1.00 → 19.56 |
| קטגוריה בעץ, נבחרת | 1.46 → 7.89 | 1.44 → 7.00 | 1.91 → 7.33 | 1.78 → 7.96 | 1.00 → 19.56 |
| פריט בסרגל, נבחר (התווית) | 1.42 → 7.89 | 1.04 → 10.43 | 1.08 → 7.33 | 1.48 → 7.96 | 1.00 → 19.56 |
| כרטיס נבחר (כותרת, פרטים, קישור) | 1.03 → 7.89 | 1.05 → 7.00 | 1.33 → 7.33 | 1.78 → 7.96 | 1.00 → 19.56 |
| תוצאה בתצוגה מקדימה | 1.46 → 7.89 | 1.44 → 7.00 | 1.91 → 7.33 | 1.78 → 7.96 | 1.00 → 19.56 |
| לשונית נבחרת | 1.46 → 7.89 | 1.44 → 7.00 | 1.91 → 7.33 | 1.78 → 7.96 | 1.00 → 19.56 |
| צ'יפ סטטוס (אייקון) | 1.03 → 7.89 | 1.05 → 7.00 | 1.33 → 7.33 | 1.83 → 7.96 | 1.17 → 19.56 |
| שורה מודגשת בספר (טקסט, קישור) | 3.91 → 5.13 | 3.50 → 4.69 | 3.87 → 4.80 | 2.57 → 4.81 | 4.83 → 7.83 |
| שורה מסומנת ?mark (טקסט, קישור) | 5.13 → 5.13 | 4.30 → 4.69 | 4.20 → 4.80 | 4.41 → 4.81 | 7.83 → 7.83 |
| כרטיס יום מיוחד בלוח השנה | 5.00 → 6.83 | 2.15 → 4.91 | 5.00 → 6.48 | 4.87 → 7.00 | 11.97 → 17.93 |

48 מקרים בסך הכול (כל רכיב גם במצב רגיל, `AppIconButton` טוני, `MetaChip` ו-`AppInfoBanner` בכל טון, ו-15 גוונים: ריחוף, פוקוס, גרירה, בחירה מרובה, היום ועוד). 38 היו תקינים גם לפני, ונשארו.

### בערכות הרגילות: אין שינוי, פיקסל בפיקסל
אותם 47 מקרים צוירו ב-5 צבעי ערכה (חום כהה, לבן, קלף, אפור, כחול) בבהיר ובכהה, ב-dev ובענף, והושוו לפי hash של הפיקסלים: **470 מתוך 470 זהים**.

### Windows אמיתי
האפליקציה המלאה (`main.dart`, ספריית v44, build debug) על windows-2025, לפני (3a2c1889f אחרי rebase) ואחרי, עם אותו גלאי בתוך האפליקציה האמיתית: כל הטקסטים והאייקונים שעל המסך, הרקע מהפיקסלים. בכל מצב: "בראשית" בספרייה ומעבר בחיצים, "בראשית א ב" באיתור מקור וחץ, לוח הכלים, לוח ההרחבות.

| מסך (מספר טקסטים) | Night sky לפני | אחרי | צהוב על שחור לפני | אחרי |
|---|---|---|---|---|
| ספרייה (165) | 9 מתחת לסף, הגרוע 1.48 | 1 | 9, הגרוע 1.00 | 1 |
| איתור מקור (120) | 8, הגרוע 1.03 | 2 | 8, הגרוע 1.00 | 2 |
| כלים (118) | 5, הגרוע 1.48 | 1 | 5, הגרוע 1.00 | 1 |
| הרחבות (94) | 2 | 1 | 2 | 1 |
| קריאה (78) | 2 | 1 | 2 | 1 |

כשהניגודיות כבויה המספרים זהים לפני ואחרי.
מה שנשאר פתוח: אייקון אחד בסרגל הניווט נמדד באפליקציה האמיתית בצבע טקסט הבחירה על רקע החלון (1.48 / 1.00), אף שבבדיקת הרכיב (`NavRailItem`) הוא על הגלולה וקריא; ואייקון אחד באיתור מקור על גוון כהה (1.03 / 1.68). כותרת נבחרת בתוכן העניינים לא הייתה על המסך בהרצה הזו, ולכן נבדקה רק ברכיב.

**Night sky, לפני ואחרי:**
ספרייה: ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/before-nightsky-library.png) ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/after-nightsky-library.png)
איתור מקור: ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/before-nightsky-findref.png) ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/after-nightsky-findref.png)
כלים: ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/before-nightsky-tools.png) ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/after-nightsky-tools.png)

**צהוב על שחור, לפני ואחרי:**
ספרייה: ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/before-yellow-library.png) ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/after-yellow-library.png)
איתור מקור: ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/before-yellow-findref.png) ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/after-yellow-findref.png)
כלים: ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/before-yellow-tools.png) ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/after-yellow-tools.png)

עוד: הרחבות Night sky [לפני](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/before-nightsky-plugins.png) / [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/after-nightsky-plugins.png), קריאה בצהוב [לפני](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/before-yellow-toc.png) / [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c8491ae23dca0047541fd1bbae06761f265ee9f6/after-yellow-toc.png). הלוגים המלאים: `log-before.txt`, `log-after.txt` באותו commit.

## צילומים מהאפליקציה (סבב ראשון)
האפליקציה המלאה (`main.dart`, ספריית v44 עם 8,372 ספרים), build profile על runner של GitHub עם windows-2025, חלון 1028×751. הצילום הוא כל הפיקסלים של חלון האפליקציה (שכבת השורש של התצוגה), בלי המסגרת של Windows. בכל תמונה **משמאל: אחרי (הענף), מימין: לפני (dev)**, באותו מצב של Windows.

**Night sky**

קריאה (בראשית עם רש"י ורמב"ן בתצוגה מפוצלת):
![Night sky, קריאה](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-nightsky-reader.png)

הגדרות:
![Night sky, הגדרות](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-nightsky-settings.png)

חיפוש:
![Night sky, חיפוש](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-nightsky-search.png)

דיאלוג עם פקדים (מתגים, תיבות סימון, כפתורי רדיו, שבבים, מחוון, פס התקדמות, שדה טקסט; כל אחד גם מושבת) ותפריט:
![Night sky, דיאלוג](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-nightsky-dialog.png)
![Night sky, תפריט](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-nightsky-menu.png)

**ערכה מותאמת: צהוב על שחור** (Night sky ואחריו צבעי מערכת מותאמים ב-`SetSysColors`, כמו ערכה מותאמת בהגדרות של Windows: רקע שחור, טקסט צהוב, קישור טורקיז, מושבת ירוק, בחירה צהובה עם טקסט שחור)

![צהוב על שחור, קריאה](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-yellow-reader.png)
![צהוב על שחור, הגדרות](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-yellow-settings.png)
![צהוב על שחור, חיפוש](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-yellow-search.png)
![צהוב על שחור, דיאלוג](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-yellow-dialog.png)
![צהוב על שחור, תפריט](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-yellow-menu.png)

שאר הערכות (קריאה, אחרי): [Aquatic](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/after-hc-HighContrastBlack-reader.png), [Desert](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/after-hc-HighContrastWhite-reader.png), [Dusk](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/after-hc-HighContrast1-reader.png), [Night sky](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/after-hc-HighContrast2-reader.png). כשהניגודיות כבויה: [לפני](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/before-off-reader.png), [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/after-off-reader.png), ואחרי כיבוי חוזר [אחרי](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/after-offagain-reader.png).

**חלון שני** (חלון Dart אמיתי שנפתח ב-`WindowOpener.openEmptyWindow()`, build debug בלי ספרייה): [Night sky](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-second-window-nightsky.png), [צהוב על שחור](https://raw.githubusercontent.com/dudua99/otzaria/956994ecd3e6654dac430e32a4a6b39ac88b5de4/sbs-second-window-yellow.png) (משמאל אחרי, מימין לפני).

## PRs פתוחים שנוגעים באותם קבצים
- #8516 (runner, ערוץ מקלדת המגע), #8536 (runner, WM_SIZE), #8464 (runner): נוגעים ב-`flutter_window.cpp`/`.h`, מתמזגים בלי התנגשות.
- #8392, #8545 (`app_surfaces.dart`, `app_theme_data.dart`), #8465 (`lib/app.dart`): מתמזגים בלי התנגשות.
- #7623 (`app_surfaces.dart`): מתנגש כבר עם dev, לא התנגשות חדשה.
