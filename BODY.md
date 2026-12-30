# crash8338: קריסת המנוע כשהסמן נמצא באמצע אמוג'י בשדה טקסט מימין לשמאל (#8338)

**סיבה, מוכחת (לא השערה):** בשדה טקסט מימין לשמאל, לחיצה בין אמוג'ים יכולה להציב את הסמן *בין שני החצאים* של אמוג'י אחד (זוג surrogates ב-UTF-16). זה באג פתוח ב-Flutter: flutter/flutter#181759. המסגרת שולחת למנוע `setEditingState` עם הסמן הזה, והמנוע מקבל אותו. התו הבא שמוקלד נכנס בין החצאים, ונשאר חצי אמוג'י בודד. מיד אחר כך `TextInputPlugin::TextHook` → `SendStateUpdate` → `TextInputModel::GetText` → `fml::Utf16ToUtf8` ממיר עם `std::wstring_convert`, שזורק `range_error` ("bad conversion") על חצי בודד. במנוע זה סוגר את התהליך (ב-Windows: 0xc0000409). זה בדיוק מה שנמצא ב-minidump: ההמרה נכשלה אחרי F0 בודד שבא אחרי אמוג'י עם גוון עור.

הדיווח השני ("ניסיתי לערוך דיווח שמור, פעם שנייה בדקה וחצי") מתאים: שדות דיאלוג הדיווח הם שדות RTL, והלחיצה באותו מקום משחזרת את הקריסה כל פעם.

## מה נבדק
1. **המסגרת (Flutter 3.50.1, הגופנים האמיתיים Rubik + Noto Color Emoji):** `TextPainter.getPositionForOffset` ב-RTL מחזיר מיקומים שנמצאים באמצע זוג. למשל בטקסט "מילים עבריות + 👏🏻😀" (15 יחידות) מתקבלים 10 ו-14. ב-LTR עם טקסט לטיני: אף פעם. (`probe/probe_test.dart`)
2. **TextField אמיתי בבדיקת widget, `TargetPlatform.windows`:** לחיצה במקום הזה שולחת למנוע `TextInput.setEditingState` עם base=14 extent=14 len=15, כלומר בתוך האמוג'י האחרון. (`probe/tap_test.dart`)
3. **הקוד של המנוע עצמו** (`TextInputModel` + `fml/string_conversion` מהמקור, מקומפלים מקומית): `SetText` עם סמן 14 מתקבל, `AddText("x")`, ואז `GetText` זורק `wstring_convert::to_bytes` והתהליך מת. עם סמן 13: תקין. (`harness/repro.cc`)
4. **אפליקציה אמיתית, מקצה לקצה:** אפליקציית Flutter 3.50.1 רגילה ל-Linux (מנוע stock, אותו קוד משותף `shell/platform/common` ו-`fml`), תחת Xvfb: לחיצת עכבר אמיתית (xdotool) על המקום שנמצא בתוך האמוג'י, ואחריה הקלדת `x`. התוצאה: `Aborted`, exit 134, `range_error was thrown in -fno-exceptions mode with message "wstring_convert: to_bytes error"`. (`rtlapp/`)
5. **המנוע של dev:** הקבצים `text_input_model.cc`, `string_conversion.cc` ושני קובצי הבדיקות זהים לחלוטין ב-palmoni5/flutter 6d5933cd (המקור של otzaria-3.50.1-native.2) וב-flutter master. גם ב-stock 3.47.7 (גרסת המדווח) המסלול זהה. אף אחד מהפאצ'ים 080/090/100/110 לא נוגע בזה, כלומר **הבאג קיים גם ב-dev**.
6. **ההשערה של מקש מוחזק / WM_CHAR נבדקה ונפסלה:** `KeyboardManager` שומר חצי גבוה ומחכה לחצי הנמוך, ו-`EncodeUtf16` דוחה surrogate בודד. לכן מסלול המקלדת לא מכניס חצי בודד. גם מ-Dart לא מגיע חצי בודד בטקסט: `jsonEncode` כותב אותו כ-`\ud83d`, ו-rapidjson דוחה את ההודעה. המסלול היחיד שנשאר הוא **הסמן**, והוא הוכח למעלה.
7. **הצד שלנו (lib/):** אין formatter או controller שחותך זוג. `TextInputFormatter`-ים שלנו (`HardBreakInputFormatter`, `CleanSpaceFormatterAdapter`, `_validate` של תיקון תוסף) לא חותכים זוג, וכל 15 ההצבות של `TextSelection.collapsed` בקוד נגזרות מאורך מחרוזת או מקצה של בחירה. מקור הסמן הוא בדיקת הפגיעה של המסגרת, ולכן אין תיקון באפליקציה.

## התיקון (במנוע, `crash8338-engine.patch`)
- `fml/string_conversion.cc`: ‏`Utf16ToUtf8` / `Utf8ToUtf16` בלי `std::wstring_convert`. חצי surrogate בודד, או רצף UTF-8 לא תקין, הופך ל-U+FFFD (לפי "maximal subparts" של Unicode/WHATWG) ולא זורק. ההמרה גם עובדת על כל אורך ה-view ולא עד ה-NUL הראשון (הקוד הישן קרא את `string.data()` כמחרוזת שמסתיימת ב-NUL). הקוד שעוקף את שגיאת הקישור ב-Windows (`codecvt::id`) נשאר במקום, כדי לא לשבור מקומות אחרים שמשתמשים ב-codecvt.
- `shell/platform/common/text_input_model.cc`: ‏`SetText` ו-`SetSelection` מוציאים סמן מאמצע זוג לתחילת הזוג. בחירה שקצה שלה באמצע זוג מורחבת החוצה, כך שהזוג נבחר כולו. כך הזוג נשאר יחידה אחת, והתו המוקלד נכנס לפניו. `SetComposingRange` (מסלול IME, לא נקרא מ-Dart) לא שונה: בדיקה קיימת של המנוע (`DeleteSurroundingGuardStopsAtComposingStart`) בונה בכוונה טווח כזה.

## בדיקות
<!-- SUITE -->
- 12 בדיקות gtest חדשות (8 ב-`string_conversion_unittests.cc`, 4 ב-`text_input_model_unittests.cc`; שתיים מהן, של זוג תקין, עוברות גם לפני). **לפני התיקון: 10 נכשלות, אחרי: 185 מתוך 185 עוברות** (כל הבדיקות של שני הקבצים, כולל הקיימות). ההרצה נעשתה מקומית עם googletest (`harness/build.sh`). בנייה מלאה של המנוע לא נעשתה כאן.
- fuzz: ‏40,000 קלטים אקראיים (UTF-8 ו-UTF-16 עם רצפים שבורים) הושוו לפענוח של Python (`errors='replace'`): 0 הבדלים.
- **לא נבדק:** אפליקציה עם המנוע המתוקן ב-Windows (צריך בנייה של המנוע). שלבי הבדיקה המקומית נמצאים בשורה 2 של VERDICT.md.

## בדיקה עצמאית (QA)
- **בדיקות המנוע של המפיק:** נבנו מחדש מהמקור של palmoni5/flutter 6d5933cd, עם ASan. לפני הפאצ': 10 נכשלות ו-175 עוברות. אחרי: 185 מתוך 185 עוברות.
- **7 בדיקות משלי ל-`TextInputModel`** (`qa/model_own_test.cc`). הטקסט: "שלום " + 👏🏻😀, והסמן באמצע זוג:
  - Backspace ו-Delete אחרי ההזזה מוחקים אמוג'י שלם.
  - חיצים זזים רק בין זוגות שלמים.
  - הקלדה על בחירה שמסתיימת באמצע זוג מחליפה את הזוג כולו.
  - `GetCursorOffset` עם סמן באמצע זוג. גם זה מסלול קריסה לפני התיקון: `substr` חותך את הזוג.
  - 1,000 הקלדות מהירות באותה נקודה, בלי אף חצי בודד.
  - טווח הרכבה שמכיל את הסמן גם אחרי ההזזה.
  - לפני: 7 מתוך 7 נכשלות (4 מהן ב-`wstring_convert` זורק, כלומר המנוע מת). אחרי: 7 מתוך 7 עוברות.
- **אין שינוי לטקסט תקין:** 200,000 מחרוזות תקינות אקראיות (עברית, ניקוד, אמוג'י, תווים מחוץ ל-BMP) הושוו בין ההמרה הישנה (`wstring_convert`) לחדשה, בשני הכיוונים ובסיבוב הלוך-חזור: 0 הבדלים (`qa/eq.cc`).
- **המסגרת, Flutter 3.50.1, עם דוגמאות שלי:** `getPositionForOffset` מחזיר מיקום באמצע זוג ב-RTL ב-3 מתוך 5 דוגמאות. למשל "מעולה👍🏿👍" נותן {6, 10}, ו-ZWJ של משפחה נותן {7}. זה קורה גם בשדה **LTR** כשיש בו עברית ואמוג'י באמצע ("יישר כח 🙏🏽 על הספר" נותן {9}). כלומר זה לא רק שדה מימין לשמאל, אלא כל שורה דו-כיוונית. דגל ולטינית בלבד: לא (`qa/rtl_test.dart`).
- **TextField אמיתי, `TargetPlatform.windows`:** הקשה במקום הזה שולחת `setEditingState` עם base=extent=10 ו-len=11, באמצע 👍 האחרון (`qa/tap_test.dart`).
- **הפאצ' חל על שני הענפים:** ארבעת הקבצים זהים ב-palmoni5/flutter 6d5933cd וב-flutter/flutter master 15d014289 (30.12).

## הערה לבנייה של המנוע (לא חוסם)
בטלאי 020 של native.2, `base::UTF16LengthOfUTF8` (ב-accessibility/base/string_utils.cc) כתוב "Stops at the first NUL, as UTF8ToUTF16 does". אחרי הפאצ' הזה `Utf8ToUtf16` ממיר את כל ה-view. לכן עבור שם נגישות שיש בו NUL, `MaxTextOffset` יוצא קצר מ-`GetText().length()`. זה הכיוון הבטוח: ה-`substr` ב-ax_range.h לא חורג. גם לפני הפאצ' הטקסט נקטע ב-NUL, כך שלמשתמש אין הבדל. ספירה גבוהה מהאורך האמיתי אפשרית רק עם בתים שלא מגיעים מ-Dart (F5-FF, או רצף F0 קטוע). בבנייה של native.3 כדאי ליישר את הספירה לאורך כל המחרוזת, כדי שההערה תהיה נכונה שוב.

## להחלטת המתחזקים
- להוסיף את הפאצ' לבנייה הבאה של המנוע המותאם (native.3). את שני החלקים כדאי לשלוח גם ל-flutter/flutter, עם הפניה ל-#181759.
- הקלה זמנית באפליקציה, עד שהמנוע מתעדכן: לא נעשתה. מקור הסמן במסגרת, ותיקון בצד האפליקציה מחייב לעטוף כל controller.

Refs #8338
