# פיצול קבצים ארוכים: איחוד ששת ענפי הפיצול של 29.12

ה-PR מאחד את ששת ענפי הפיצול (‏split-a עד split-f) לענף אחד, על dev העדכני. ההוראה הייתה: יחידה אחת לכל הפיצולים, הרבה קומיטים ו-PR אחד.

**העברה בלבד.** לא השתנתה לוגיקה ולא סדר בתוך מחלקה, וההערות עברו יחד עם הקוד. כל קומיט מוציא קובץ אחד ועובר analyze בפני עצמו, כך שאפשר להשמיט קומיט בודד.

## מה פוצל

| ענף | קובץ | לפני | אחרי |
|---|---|---|---|
| a | `lib/tzurat_hadaf/view/talmud_daf_view.dart` | 2446 | 267 |
| b | `lib/library_update/repository/library_update_repository.dart` | 2568 | 822 |
| b | `lib/semantic_search/repository/semantic_search_repository.dart` | 2442 | 1283 |
| b | `lib/empty_library/bloc/empty_library_bloc.dart` | 2716 | 1329 |
| c | `lib/plugins/view/plugin_tab_page.dart` | 1224 | 1179 |
| c | `lib/plugins/services/plugin_extended_validator.dart` | 2262 | 1042 |
| c | `lib/plugins/services/plugin_correction_session_service.dart` | 1426 | 1317 |
| d | `lib/theme/app_fonts.dart` | 1632 | 1130 |
| d | `lib/tools/calendar/widgets/calendar_times_panel.dart` | 1387 | 757 |
| e | `lib/utils/file/text_encoding.dart` | 1377 | 1030 |
| e | `lib/utils/file/html_to_otzaria.dart` | 1860 | 1494 |
| e | `lib/utils/file/rtf_to_otzaria.dart` | 1305 | 1093 |
| e | `lib/utils/file/odt_to_otzaria.dart` | 1274 | 593 |
| e | `lib/utils/file/epub_to_otzaria.dart` | 1133 | 756 |
| f | `lib/tools/dictionary/repository/dictionary_lookup_repository.dart` | 1244 | 845 |
| f | `lib/semantic_search/engine/keyed_semantic_backend.dart` | 1347 | 969 |
| f | `lib/find_ref/repository/find_ref_db_isolate.dart` | 1685 | 775 |
| f | `lib/tools/shamor_zachor/screens/book_detail_screen.dart` | 1438 | 1358 |

קבצים חדשים: 51.

הפירוט, קובץ חדש אחד בכל שורה עם מה שעבר אליו ובאיזה קומיט, נמצא ב-TABLE.tsv.

קבצים שלא פוצלו, והסיבה:
- `printing_screen.dart`: ‏PR פתוח #3036 משנה אותו.
- `shamor_zachor_progress_provider.dart`, ‏`shamor_zachor_data_provider.dart`: כל אחד הוא ChangeNotifier אחד עם מצב פרטי משותף.
- השאריות של `text_encoding`, ‏`html_to_otzaria` ו-`rtf_to_otzaria`: כל אחת היא צנרת או parser אחד עם מצב פרטי משותף.

## שינויי שמות

שינויי השמות הם רק משם פרטי לציבורי (או לשם ברמת הקובץ), וכולם נשארים בתוך תיקיית הפיצ'ר. הרשימה המלאה לכל ענף נמצאת ב-VERDICT של הענף (‏prbody/split29a-fix, ‏b2, ‏c, ‏d2, ‏e2, ‏f). הנתיבים הציבוריים הישנים ממשיכים לעבוד: הקובץ הישן מייצא הלאה את השמות הציבוריים שעברו.

## הוכחות

1. **split_check על כל הטווח** (‏`scripts/split_check.py upstream/dev HEAD`):
   - MISSING code ‏440. זה בדיוק הסכום של ששת הענפים (2 + 79 + 37 + 57 + 256 + 9), כשכל ענף נמדד על הקטע שלו בענף המאוחד.
   - כל השורות הן שינויי השמות והקידומות שהוסברו בענפים: קריאה ל-static מתוך extension צריכה את שם המחלקה, ואחרי שינוי שם יש שבירת שורה של dart format.
   - NAMES ‏367 → 378. השמות שנעלמו הם רק השמות הפרטיים ששמם שונה.
2. **אותו תוכן כמו הענפים:** לכל ענף, ה-diff של הקטע שלו בענף המאוחד זהה (‏`git patch-id`) ל-diff של הענף המקורי מעל הבסיס שלו (26b643ca2). מאז הבסיס dev זז בקומיט אחד (bcaafd11b, עדכון חבילות), והוא לא נוגע באף קובץ מפוצל.
3. `flutter analyze` על כל הפרויקט נקי. `dart format` על 69 הקבצים שהשתנו לא משנה דבר. ‏`dart tool/ui_lint_cli.dart` לא מוסיף הפרות.
4. **קונפליקטים:** הרצתי `git merge-tree` מול כל 71 ה-PR הפתוחים, ומול ענפי התיקון שלנו שעוד אין להם PR (print8476, ‏taam8469, ‏heads8496, ‏selmark8484). אין אף קונפליקט חדש. חמישה PR נוגעים ב-DESIGN_SYSTEM.md ואחד בתהליך עבודה, והם ממוזגים נקי.
5. **בדיקות מלאות** (`flutter test -j 2`, כל 3,040 הקבצים, הענף ו-dev ‏bcaafd11b זה לצד זה, על אותה מכונה):
   - ענף: 41,384 עברו, 349 דולגו, 20 נכשלו.
   - dev: ‏41,383 עברו, 349 דולגו, 21 נכשלו.
   - 20 הכישלונות זהים בשמם בשני הצדדים (failures_both.txt). הם תלויים בסביבה: הרצה כ-root שעוקפת הרשאות כתיבה, וכלים של שחרור גרסה. אלה אותם כישלונות שהענפים מצאו על 26b643ca2.
   - ב-dev נכשלה עוד בדיקה אחת, תלוית תזמון (`semantic_drive_files_test`: כונן תקוע וקריאות ביטול). בענף היא עברה.
6. **האפליקציה עולה:** הרצתי את בניית ה-Linux של הענף על Xvfb, עם ספרייה v44. פתחתי לוח שנה, שמור וזכור, המילון הארמי, ראשי תיבות, ברכות בצורת הדף הקבועה וברגילה, שמות, הגדרות וחיפוש. לא הייתה אף שגיאת FLUTTER ERROR.
7. **עלייה:** לא נוסף ייבוא של חבילה שלא הייתה כבר ב-lib. הייבואים החדשים הם הקבצים המפוצלים עצמם וספריות dart: שהקוד שעבר כבר השתמש בהן.

## בדיקה עצמאית (QA)

בדיקה של מי שלא כתב את הענף, על refactor/split-join-2912 @ 18507b5e1 מול dev ‏bcaafd11b:
- **split_check מלא:** הרצתי את הסקריפט בלי חיתוך 200 השורות של כל חלק. התוצאה: MISSING code ‏440, ‏ADDED code ‏523, ‏NAMES ‏367→378. עברתי על כל שורה בהשוואת אסימונים, אחרי מפת השמות. כל ההפרש מוסבר:
  - 65 שינויי שם, מפרטי לציבורי.
  - `static` שעבר עם המתודה למחלקות `abstract final class` חדשות: ‏PluginScriptCommentStripper, ‏PluginNetworkManifestValidation ו-PluginDesignComplianceCheck.
  - קידומת שם המחלקה לקריאות static מתוך extension, למשל `EmptyLibraryBloc.`.
  - שני `super.key` שהכלל use_key_in_widget_constructors דורש: ‏ZmanCard ו-SectionTitleLink.
  - `as zmanim_helpers` בייבוא.
  - שבירות שורה של dart format.
  לא מצאתי שינוי לוגיקה.
- **Extensions:** כל ה-extensions החדשים מכילים רק חברים פרטיים. אף מתודה ציבורית של מחלקה לא עברה ל-extension, ולכן מחלקות הבדיקה שיורשות מ-EmptyLibraryBloc ומ-SemanticSearchRepository ודורסות מתודות לא מושפעות.
- **אף קריאה לא אבדה:** ספרתי את ההפניות ב-lib, ‏test, ‏integration_test ו-tool, בלי שורות import. הספירה כללה 114 שמות ציבוריים בקבצים החדשים, ולכל אחד מ-65 השמות ששונו השוויתי את השם הישן ב-dev לשם החדש בענף, לפי קובץ. המספרים זהים. ההבדלים היחידים הם 4 כותרות extension ו-2 הסטטיים שקיבלו את הקידומת `TalmudDafPagerState`, ושבירת שורה אחת ב-`_isBoldSibling`.
- **analyze, ‏format ו-ui_lint:** ‏`flutter analyze` נקי. ‏`dart format` על 69 הקבצים לא שינה דבר. ‏ui_lint מדווח 86 רשומות בשני הצדדים, באותה התפלגות, ו-baseline.json לא השתנה. בדקתי analyze גם בשישה קומיטים מאמצע הסדרה, אחד מכל ענף, וכולם נקיים. כל 55 הקומיטים של dudua99, בלי שורות ייחוס.
- **מה שקורא נתיבים:** מחולל מפרט התוספים קורא את plugin_extended_validator.dart, והקבועים נשארו שם. ‏`plugin_spec_freshness_test` עובר. הקובץ החדש plugin_tab_webview_config.dart נוסף ל-`paths` של android_webview_startup_probe.yml. ב-docs שונו רק שם הווידג'ט ונתיב אחד.
- **אין חבילה חדשה:** כל ייבוא חבילה בקבצים החדשים כבר היה בשימוש ב-lib של dev.
- **קונפליקטים:** הרצתי merge-tree מול 132 ראשי PR מ-#7800 ומעלה שעוד לא נכנסו ל-dev. אין אף קונפליקט חדש מול PR שממוזג נקי עם dev. ב-5 PR שכבר מתנגשים עם dev נוסף קובץ מתנגש: ‏#8213 (מוזג), ‏#8230 (נסגר), ‏#8297, ‏#8306 ו-#8343. את מצבם של שלושת האחרונים לא יכולתי לבדוק כאן, ואף אחד מהם לא ברשימת 71 ה-PR הפתוחים שבדק המחבר.
- **בדיקות מלאות על הענף** (`flutter test -j 2`, כל 3,040 הקבצים, בסביבה אחרת משל המחבר): 41,299 עברו, 427 דולגו, 27 נכשלו. הסך הכולל הוא 41,753, זהה לריצת המחבר.
  - כל 20 הכישלונות שברשימת המחבר (failures_both.txt) נכשלו גם כאן.
  - 7 נוספים נכשלו בגלל כלים שחסרים במכונה הזו: 5 ב-`linux_split_update_packages_test`, שצריך את `zstd`, ו-2 ב-`release_packaging_test`. כולם נכשלים גם על dev ‏bcaafd11b באותה מכונה (בדקתי).
  - הדילוגים הנוספים הם בבדיקות installer/release/update שתלויות בכלים חיצוניים, ולא בקבצים המפוצלים.

## נמצא בדרך (לא תוקן)

- בדיקה כלשהי בסבב הבדיקות המלא כותבת `semantic-model-catalog.json` ו-`.lock` לתיקיית העבודה של הריפו. זה קורה גם ב-dev, ולכן אינו קשור לפיצול.

<!-- SUITE -->
