## מה היה חסר
משתמש שכיבה ב-Windows את "אפקטי הנפשה" (הגדרות > נגישות > אפקטים חזותיים) עדיין ראה באוצריא כל אנימציה: חלוניות שנגללות, לשוניות שמחליקות, דיאלוגים שנפתחים. גם "משך הצגת הודעות" (באותו מסך) לא השפיע, והודעות קצרות נסגרו לפני שמשתמש איטי הספיק לקרוא אותן.

## הסיבה
האנימציות באפליקציה כבר עוברות דרך `AppMotion.reduced` / `AppMotion.reducedByPlatform`, אבל ב-Windows שניהם החזירו תמיד false. המנוע של Flutter ל-Windows מעביר מהמערכת רק את הדגל של ניגודיות גבוהה (`flutter_windows_engine.cc`), ולא את `SPI_GETCLIENTAREAANIMATION`. עד עכשיו רק חלון הפתיחה הנייטיב קרא את ההגדרה (`splash_window.cpp`). את משך ההודעות לא קרא אף אחד.

## התיקון
- **runner** (`flutter_window.cpp`): שתי קריאות Win32, `SPI_GETCLIENTAREAANIMATION` ו-`SPI_GETMESSAGEDURATION`, שלוקחות מיקרו-שניות. הן נעשות ב-`OnCreate` ובכל `WM_SETTINGCHANGE`, לפני המנוע. ערוץ `otzaria/system_motion` עונה ל-`read`, ושולח `changed` רק כשאחד הערכים השתנה.
- **Dart**: ב-`lib/theme/system_motion.dart` יש מודול אחד, `SystemMotion`. הוא מאותחל ב-`main` בלי לחכות לתשובה, ובשאר המערכות אינו עושה כלום.
  - `AppMotion.reducedByPlatform` מחזיר גם את הבקשה של Windows.
  - `SystemMotionScope`, בתוך ה-builder של ה-MaterialApp של כל חלון, מוסיף אותה ל-`MediaQuery.disableAnimations`. כך היא מגיעה גם ל-`AppMotion.reduced` וגם לווידג'טים של Flutter עצמו, בשינוי חי ובלי לבנות מחדש את העץ.
  - כל אנימציה של הממשק עוברת דרך `AppMotion`, ולכן נכבית. גם גלילה לשורה בספר (תוכן עניינים, חיפוש בספר, Home/End, הערות, מפרשים, תוספים) קופצת ליעד: `LineScrollController.scrollToLine` מעביר את המשך דרך `AppMotion.controller`. זה מה שכבר נקבע ב-DD-21 (q10 Q12: "גלילה מונפשת קופצת ליעד, בכל המסכים").
  - `UiSnack` לא סוגר הודעה לפני משך ההודעות של Windows, אבל רק כשהמשתמש האריך אותו מעבר לברירת המחדל (5 שניות). בברירת המחדל לא משתנה דבר.
- אין הגדרה חדשה באפליקציה: היא פשוט עוקבת אחרי מה שהמשתמש כבר בחר ב-Windows.

## איך מפעילים ב-Windows
- הגדרות > נגישות > אפקטים חזותיים > "אפקטי הנפשה" כבוי.
- "סגור הודעות לאחר פרק זמן זה" (באותו מסך): כל ערך מעל 5 שניות.

## נמצא ולא שונה
- **סמן הטקסט** (עובי: `SPI_GETCARETWIDTH`, הבהוב: `GetCaretBlinkTime`): `RtlTextField` מנהל את ההבהוב בעצמו (`EditableText.debugDeterministicCursor = true` ב-main). להעביר את שני הערכים פירושו לשנות את ניהול ההבהוב שם, וזה לא שינוי קטן. נשאר כממצא.

## תיקון לגרסה הקודמת של התיאור
בגרסה הקודמת נכתב שכל `AnimationController` / `Animated*` / `animateTo` חוץ משניים כבר עוברים דרך AppMotion. זה לא היה נכון. סריקה של כל `animateTo` וכל `duration:` של `Duration` / `Durations.` / `AppTokens.anim` ב-lib מצאה 70 מקומות:
- **21 גלילות לשורה** (`scrollToLine`) עם משך קבוע, 200–450ms: גלילה בתוכן העניינים, בחיפוש בספר, Home/End ומקשי החצים בצורת הדף, קפיצה להערה, תוספים, `tabs_bloc`. תוקנו במקום אחד: `LineScrollController.scrollToLine`.
- **10 מקומות שלא היו מכוסים ותוקנו**: גלילת שורת הלשוניות (`reading_tab_strip.dart`), ידית הגרירה (`pane_drag_handle.dart`), כפתור התפריט בחלונית הכלים (`tools_launcher_panel.dart`), החץ של כפתור מפוצל (`bar_split_button.dart`), גלילת מפרש בצורת הדף (`page_shape_screen.dart`) ובמקלדת (`simple_text_viewer.dart`), וגלילה במקלדת בדיאלוגים (`keyboard_dialog_navigation.dart`). ב-`expandable_card.dart` וב-`app_top_bar.dart` (שני בקרים) המשך כבר תוקן ב-`didChangeDependencies`, ורק הבנאי עבר ל-`AppMotion.controller` כדי שהכלל יוכל לשמור עליהם.
- **13 כבר מכוסים**: בקרי הלשוניות (`animationDuration: AppMotion.tabSwitch`), מגירות הספרייה, הפיכת דף ב-PDF, הסרגל העליון.
- **25 אינם אנימציה**: משך הצגה של הודעה (`UiSnack`), זמן שנמדד, או `Duration.zero`.
בכל תיקון הוחלף רק המשך, בעזרים הקיימים (`AppMotion.duration` / `scroll` / `scrollPosition` / `controller`); לא נוסף עזר חדש. `animateScroll` של `ScrollablePositionedList` לא מקבל אפס, ולכן שם יש `jumpBy` לאותו מרחק.

## שמירה שזה לא יחזור
הכלל UIL-023 (חוסם, `strict`) תופס עכשיו גם טוקן משך שלא עבר דרך AppMotion: `AppTokens.anim*`, `Durations.*` של Flutter ו-`kThemeAnimationDuration`, גם כענף של תנאי (`dragging ? Duration.zero : AppTokens.animFast`). הוא בודק גם את `animateBack`, `animateScroll` ו-`moveTo`. לפני התיקון הכלל מצא בדיוק את עשרת המקומות שלמעלה, ועכשיו אפס. היוצאים מן הכלל, כל אחד עם סיבה:
- `scrollToLine`: הבקר עצמו מעביר את המשך דרך AppMotion.
- `lib/theme/**`: שכבת הטוקנים (כמו קודם).
- משך הצגה של הודעה, timeout, debounce ו-`Future.delayed`: אינם אנימציה.
- הערת `// ui-lint: allow UIL-023 — <סיבה>` לאנימציה שמעבירה מידע (התקדמות); התקרה שלה ב-config היא 0, וכל הערה חדשה מופיעה ב-diff.
ההשלמה נכתבה ב-DD-21 (`DESIGN_DECISIONS.md`).

## מה עוד נבדק (QA)
- **הודעות בלי משך:** ב-`UiSnack` משך null פירושו הודעה שלא נסגרת לבד (רשימת שגיאות). כל הקריאות הציבוריות נותנות משך מפורש (6 / 3 / 5 שניות, 800ms), ולכן כולן מוארכות. הודעת "בודק..." (365 יום) ורשימת שגיאות לא משתנות. אין במערכת הודעות שעוקפות את `UiSnack`.
- **עלייה:** `SystemMotion.init` לא ממתין לתשובה. בצד ה-runner יש שתי קריאות `SystemParametersInfoW(SPI_GET…)` של user32, בלי COM, בלי רישום ובלי קבצים; הסבב כולו נמדד ב-1.8–3.1ms ב-windows-2025. הקריאה מוקדמת כדי שהאנימציות הראשונות אחרי החשיפה כבר יכבדו את ההגדרה. אחרי החשיפה המשתמש היה רואה אותן נעות.
- **בקרי אנימציה:** בקר שנבנה ב-initState לפני שהערך הגיע, או לפני שינוי חי, שומר את המשך שקיבל עד שהוא נבנה מחדש. `forward`/`reverse` מגיעים בכל מקרה למצב הסיום, ולכן שום דבר לא נתקע באמצע. ווידג'טים שקוראים `AppMotion.duration(context)` מתעדכנים מיד דרך MediaQuery.
- **חלון שני:** חלונות נוספים הם views של אותו isolate. הערך סטטי, ו-`SystemMotionScope` עוטף את ה-navigator של כל חלון.
- **שולחן עבודה מרוחק ומכונות וירטואליות:** שם "אפקטי הנפשה" כבוי כברירת מחדל, ולכן באוצריא כמו ב-Windows עצמו: פתיחה וסגירה של חלוניות צד, מעבר לשונית, הפיכת דף ב-PDF, החלקה בין לשוניות, הסתרת סרגלים, תפריטים קופצים, גלילה מונפשת וגלילה לשורה בספר (קפיצה במקום), אנימציית הסיום של שמור וזכור והסיור – מיידיים. תצוגת הגרירה של לשונית ושל חלונית, וחלון הפתיחה הנייטיב, לא משתנים.
- **עם PR #8564 (ערכת ניגודיות):** ההתנגשות היחידה היא ב-`windows/runner/flutter_window.cpp`, במקום שבו נרשמים הערוצים ב-`OnCreate`. הפתרון: להשאיר את שני הבלוקים, `system_motion_channel_` ואחריו `system_colors_channel_`. שאר הקבצים (app.dart, main.dart, flutter_window.h, ‏OnDestroy, ‏MessageHandler) מתמזגים לבד, ו-`dart analyze` על התוצאה נקי. ה-PR נסגר בינתיים בלי מיזוג.

## PRs פתוחים
‏merge-tree מול dev ‏87075345d נקי. מול 35 ה-PRs הפתוחים אין התנגשות חדשה, חוץ מאחת: #8346 (פיצול קבצים, מנה 3) מעביר את `AppTopBarLayout` לקובץ `app_top_bar_layout.dart`, ושורת הבנאי של `_reveal` שהשתנתה כאן נמצאת בקטע שהוא מעביר. הפתרון: אותה שורה (`duration: AppMotion.controller(AppTokens.animFast)`) בקובץ החדש. ‏#8480, #8510, #8460 ו-#8506 לא נוגעים באותם קבצים.

## בדיקות
- `test/theme/system_motion_test.dart` (חדש, 6 בדיקות): כיבוי והדלקה חיים, ברירת המחדל לא משנה דבר, משך הודעות 15 שניות, מערכת שאינה Windows, ‏MediaQuery בלי בנייה מחדש של העץ, הפחתה שהמערכת כבר ביקשה נשמרת. ב-dev הקובץ לא מתקמפל: המודול לא קיים.
- `test/core/ui_snack_system_message_duration_test.dart` (QA, 3 בדיקות): הודעה של 3 שניות נשארת 15 שניות כשזה משך Windows, נסגרת כרגיל במשך ברירת המחדל, והודעה שלא נסגרת לבד לא מקבלת משך. בלי השורה ב-`UiSnack` הבדיקה הראשונה נכשלת.
- `dart analyze` ו-`dart format` נקיים. ‏`tool/ui_lint_cli.dart`: אין הפרות חדשות.
- **Windows אמיתי** (windows-2025, ה-runner האמיתי, ‏integration test זמני שלא נכנס ל-PR): במכונה הזו "אפקטי הנפשה" כבויים כברירת מחדל.
  - בענף: הקריאה הראשונה לקחה 1.8–3.1ms. ‏`AppMotion.reducedByPlatform=true` ו-`MediaQuery.disableAnimations=true`.
  - עם ה-runner של dev: שניהם false.
  - את השינוי החי לא היה אפשר לבדוק שם: גם קריאה טרייה של SPI_GET מיד אחרי SystemParametersInfo(SET) החזירה את הערכים הישנים, גם מתוך התהליך וגם מתהליך PowerShell נפרד. כלומר ה-VM לא החיל את השינוי.
- `test/text_book/view/combined_view/reduced_motion_line_scroll_test.dart` (חדש, 2 בדיקות, תצוגה רגילה ורציפה): שלוש גלילות לשורות בגבהים שונים, קודם עם אנימציה ואחר כך עם הפחתת אנימציות. בהפחתה הגלילה נגמרת בלי שעובר זמן, נוחתת בדיוק באותו מקום (הפרש פחות מ-0.001 מגובה התצוגה), והקוד שאחרי ה-`await` רץ. לפני התיקון נכשלת.
- דוגמאות UIL-023 (`violating_uil_023.dart` / `clean_uil_023.dart`): 7 שורות חדשות שהכלל חייב לתפוס, ו-5 שימושים תקינים שאסור לו לתפוס. לפני התיקון של הכלל נכשלת.
- 307 קבצים: כל מה שמייבא את הקבצים שהשתנו, כל מה שקורא ל-`scrollToLine` / `jumpToLine`, ו-`test/design_system`, `test/theme` (`flutter test -j 1`). בענף 5,503 עוברות ו-6 מדולגות. ב-dev ‏87075345d (304 קבצים, בלי שלושת החדשים) 5,492 עוברות ו-6 מדולגות. ההפרש, 11, הוא הבדיקות החדשות. אין כישלון של בדיקה; ברשימה נכנסו גם 13 קבצי עזר בלי `main` (דוגמאות ui_lint, harness), שנכשלים בטעינה באותו אופן בשני הצדדים.
- `flutter analyze` על כל הפרויקט ו-`dart format` על כל הקבצים שהשתנו: נקיים. ‏`tool/ui_lint_cli.dart`: אין הפרות, UIL-023 ‏0.
- **מה לא נבדק:** השינוי החי של "אפקטי הנפשה" ב-Windows אמיתי לא אושר. ב-runner של GitHub המערכת לא החילה את השינוי (ראו למעלה), ולא היה מכשיר Windows לבדיקה. הקפיצה של הגלילה לשורה נבדקה בבדיקות בלבד.

<!-- SUITE -->
