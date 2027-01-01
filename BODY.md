## מה היה שבור
מי שעדכן מ-0.9.98.3 והחיפוש החכם היה מותקן אצלו, רואה בהגדרות, בכרטיס "נתוני חיפוש חכם": "מצב הנתונים: הנתונים עוד לא הורדו". בפאנל של החיפוש החכם כתוב "כדי להשתמש בחיפוש חכם יש להוריד תחילה את הנתונים שלו (כ-3GB)".
זה לא נכון: הנתונים הורדו, והם עדיין על הכונן (כ-2GB תחת `vectors`). הם פשוט בפורמט הקודם.

## הסיבה
מאז `e34af2750` (#8213) תיקיית ווקטורים שאינה בפורמט keyed עוברת ל-`UnavailableSemanticEngineBackend`, כי המנוע החדש לא קורא סטים של OXV. זה מכוון. `vectorsInfo` מחזיר absent, והמצב נקבע ל-`needsDownload`, כמו בתיקייה ריקה. לכן הטקסט זהה לטקסט של מי שמעולם לא הוריד.
המנוע עצמו כבר מבדיל את המקרה: `SemanticEngine.vectorsFormat` מחזיר `"oxv"` לסט של הפורמט הקודם.

## התיקון
- `isPreviousFormatVectorsDir` (ליד `isKeyedVectorsDir`, ושתיהן משתמשות באותה פונקציה) שואלת את המנוע אם בתיקייה יש סט `oxv`.
- `RoutingSemanticBackend.isPreviousFormat` חושף את השאלה הזו, כמו `isKeyed`.
- ל-`SemanticAvailability` נוסף `previousFormatDataFound`. הוא מחושב רק במצב `needsDownload`, ובשאר המצבים לא נוספת שום קריאה.
- בהגדרות ובפאנל החיפוש החכם מוצג במקרה הזה:
  "נתוני חיפוש חכם הם של גרסה קודמת של התוכנה. יש להוריד אותם מחדש כדי להשתמש בו."
  באנגלית: "The Smart search data is from an earlier version of the app. Download it again to use Smart search."
  הנוסח בנוי כמו הטקסט של נתונים מוכנים מראש ("נמצאו נתוני {name} שהוכנו מראש. יש להתקין אותם כדי להשתמש בו.").
- הכפתור "הורד" נשאר כמו שהוא. ההורדה עדיין לא מתחילה לבד (זו החלטת המתחזקים), אין הגדרה חדשה ואין שינוי במנוע.
- סדר העדיפויות לא השתנה: הורדה מושהית, ואחריה נתונים מוכנים מראש, באים לפני הטקסט החדש. מי שאין לו סט בכלל רואה את הטקסט הקודם.

נמצא בבדיקה prbody/firstup0101b-fix (עדכון אמיתי מ-0.9.98.3 לתיקיית נתונים אמיתית).

## בדיקות
- בדיקה חדשה: `test/settings/panels/semantic_data_panel_previous_format_test.dart`, 2 בדיקות. היא משתמשת ב-`RoutingSemanticBackend` אמיתי עם `UnavailableSemanticEngineBackend` ו-`vectorsUpdate`, כמו באפליקציה.
  - סט בפורמט הקודם: בהגדרות וגם בפאנל מוצג הטקסט החדש, "הנתונים עוד לא הורדו" לא מוצג, והכפתור "הורד" קיים. על dev `d568bacbf` (בלי השורה `isPreviousFormat`, שאין לה מקום שם) הבדיקה נכשלת: נמצא "הנתונים עוד לא הורדו".
  - בלי סט: הטקסטים הקודמים נשארים, בהגדרות וגם בפאנל.
- המנוע האמיתי (`SemanticEngine.vectorsFormat`) על תיקייה שלא קיימת, תיקייה ריקה ותיקייה עם קבצים פגומים: `isPreviousFormatVectorsDir` מחזירה false בכולן, ולכן הטקסט הקודם נשאר. את הזיהוי של סט OXV אמיתי המנוע בודק בעצמו (`dev/engine-tests/ffi/sss.rs`), בקוד `segment_set` שקורא את הפורמט הקודם.
- בדיקות קשורות (`test/semantic_search`, `test/settings`, והבדיקות שמייבאות את הקבצים שנגעתי בהם: library_mirror_companions_integration, seforim_results, library_index_life, plugin_semantic_bridge, plugin_semantic_api, search_tools_responsive, semantic_release_components), `flutter test -j 1`:
  - הענף: 3158 עברו, 15 דולגו, 5 נכשלו.
  - dev: 3156 עברו, 15 דולגו, 5 נכשלו.
  - 5 הכישלונות זהים בשני הצדדים. אלה בדיקות של הרשאת כתיבה שנכשלות כשמריצים כ-root.
- `dart analyze` ו-`dart format` על הקבצים שנגעתי בהם: נקיים. `tool/ui_lint_cli.dart`: אין הפרות חדשות. הקטלוג האנגלי מעודכן (`tool/generate_settings_l10n.dart`: up-to-date).
<!-- SUITE -->

<!-- REAL SHOTS NEEDED: כרטיס "נתוני חיפוש חכם" בהגדרות ופאנל החיפוש החכם, עם תיקיית נתונים של 0.9.98.3 שיש בה סט ווקטורים (qa491), לפני (dev) ואחרי, בעברית ובאנגלית -->
