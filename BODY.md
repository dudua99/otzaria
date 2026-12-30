## מה היה חסר
משתמש שכיבה ב-Windows את "אפקטי הנפשה" (הגדרות > נגישות > אפקטים חזותיים) עדיין ראה באוצריא כל אנימציה: חלוניות שנגללות, לשוניות שמחליקות, דיאלוגים שנפתחים. גם "משך הצגת הודעות" (באותו מסך) לא השפיע, והודעות קצרות נסגרו לפני שמשתמש איטי הספיק לקרוא אותן.

## הסיבה
האנימציות באפליקציה כבר עוברות דרך `AppMotion.reduced` / `AppMotion.reducedByPlatform`, אבל ב-Windows שניהם החזירו תמיד false. המנוע של Flutter ל-Windows מעביר מהמערכת רק את הדגל של ניגודיות גבוהה (`flutter_windows_engine.cc`), ולא את `SPI_GETCLIENTAREAANIMATION`. עד עכשיו רק חלון הפתיחה הנייטיב קרא את ההגדרה (`splash_window.cpp`). את משך ההודעות לא קרא אף אחד.

## התיקון
- **runner** (`flutter_window.cpp`): שתי קריאות Win32, `SPI_GETCLIENTAREAANIMATION` ו-`SPI_GETMESSAGEDURATION`, שלוקחות מיקרו-שניות. הן נעשות ב-`OnCreate` ובכל `WM_SETTINGCHANGE`, לפני המנוע. ערוץ `otzaria/system_motion` עונה ל-`read`, ושולח `changed` רק כשאחד הערכים השתנה.
- **Dart**: ב-`lib/theme/system_motion.dart` יש מודול אחד, `SystemMotion`. הוא מאותחל ב-`main` בלי לחכות לתשובה, ובשאר המערכות אינו עושה כלום.
  - `AppMotion.reducedByPlatform` מחזיר גם את הבקשה של Windows.
  - `SystemMotionScope`, בתוך ה-builder של ה-MaterialApp של כל חלון, מוסיף אותה ל-`MediaQuery.disableAnimations`. כך היא מגיעה גם ל-`AppMotion.reduced` וגם לווידג'טים של Flutter עצמו, בשינוי חי ובלי לבנות מחדש את העץ.
  - `UiSnack` לא סוגר הודעה לפני משך ההודעות של Windows, אבל רק כשהמשתמש האריך אותו מעבר לברירת המחדל (5 שניות). בברירת המחדל לא משתנה דבר.
- אין הגדרה חדשה באפליקציה: היא פשוט עוקבת אחרי מה שהמשתמש כבר בחר ב-Windows.

## איך מפעילים ב-Windows
- הגדרות > נגישות > אפקטים חזותיים > "אפקטי הנפשה" כבוי.
- "סגור הודעות לאחר פרק זמן זה" (באותו מסך): כל ערך מעל 5 שניות.

## נמצא ולא שונה
- **סמן הטקסט** (עובי: `SPI_GETCARETWIDTH`, הבהוב: `GetCaretBlinkTime`): `RtlTextField` מנהל את ההבהוב בעצמו (`EditableText.debugDeterministicCursor = true` ב-main). להעביר את שני הערכים פירושו לשנות את ניהול ההבהוב שם, וזה לא שינוי קטן. נשאר כממצא.
- **אנימציות שלא עוברות דרך AppMotion**:
  - `lib/navigation/view/reading_tab_strip.dart:248`: גלילת שורת הלשוניות, `position.animateTo` עם `AppTokens.animFast` ישירות.
  - `lib/tabs/view/pane_drag_handle.dart:268`: `AnimatedOpacity` של ידית הגרירה.
  - כל שאר המופעים של `AnimationController` / `Animated*` / `animateTo` כבר עוברים דרך AppMotion.

## PRs פתוחים שנוגעים באותם קבצים
‏#8342 (main.dart), ‏#8464 (flutter_window.cpp), ‏#8465 (app.dart), ‏#8516 (main.dart, flutter_window.cpp/h), ‏#8536 (flutter_window.cpp). ה-merge-tree מול כל אחד מהם נקי. עם #8536 הייתה התנגשות בגרסה הראשונה, ולכן הבדיקה של WM_SETTINGCHANGE עברה לראש ה-MessageHandler.

## בדיקות
- `test/theme/system_motion_test.dart` (חדש, 6 בדיקות): כיבוי והדלקה חיים, ברירת המחדל לא משנה דבר, משך הודעות 15 שניות, מערכת שאינה Windows, ‏MediaQuery בלי בנייה מחדש של העץ, הפחתה שהמערכת כבר ביקשה נשמרת. ב-dev הקובץ לא מתקמפל: המודול לא קיים.
- 111 קבצי בדיקה שנוגעים ב-AppMotion / UiSnack / app.dart / main.dart (‏`flutter test -j 1`): בענף 1895 עוברות ו-2 מדולגות. ב-dev (110 קבצים, בלי הקובץ החדש) 1889 עוברות ו-2 מדולגות. אין כישלונות.
- `dart analyze` ו-`dart format` נקיים. ‏`tool/ui_lint_cli.dart`: אין הפרות חדשות.
- **Windows אמיתי** (windows-2025, ה-runner האמיתי, ‏integration test זמני שלא נכנס ל-PR): במכונה הזו "אפקטי הנפשה" כבויים כברירת מחדל.
  - בענף: הקריאה הראשונה לקחה 1.8–3.1ms. ‏`AppMotion.reducedByPlatform=true` ו-`MediaQuery.disableAnimations=true`.
  - עם ה-runner של dev: שניהם false.
  - את השינוי החי לא היה אפשר לבדוק שם: גם קריאה טרייה של SPI_GET מיד אחרי SystemParametersInfo(SET) החזירה את הערכים הישנים, גם מתוך התהליך וגם מתהליך PowerShell נפרד. כלומר ה-VM לא החיל את השינוי.
<!-- SUITE -->
