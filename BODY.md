## test/semantic_search/ — קבצים חדשים (semantic_drive_files_test, semantic_mirror_update_test)

## מה השתנה

סקירה של שני קבצי הבדיקה החדשים של עדכון וקטורי החיפוש הסמנטי מהכונן (`semantic_drive_files_test.dart` — 20 בדיקות, `semantic_mirror_update_test.dart` — 69 בדיקות). כל גופי הבדיקות נקראו והושוו זה לזה ולבדיקות האחרות שמשתמשות באותו קוד (`semantic_model_catalog_test.dart`). השינוי נוגע ב-2 קבצי בדיקה בלבד, בלי שינוי בקוד היישום (`lib/`):

- `semantic_search/semantic_drive_files_test.dart` — הוסרה בדיקה אחת (כפילות), אוחדה בדיקה אחת לבדיקה שבודקת את אותו דבר באמת, וחוזקו שתי בדיקות.
- `semantic_search/semantic_mirror_update_test.dart` — חוזקה בדיקה אחת.

שאר 84 הבדיקות נשארו כמות שהן. כל קומיט נוגע בקובץ אחד ובסוג שינוי אחד. מספרי השורות בטבלה הם לפי הקבצים ב-`dev`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 0a8f466b3 | `semantic_search/semantic_drive_files_test.dart:93` "גודל ו-SHA-256 תואמים" | `semanticFileMatches` — נקרא מ-`_verifyDriveSegment` ב-`semantic_mirror_update.dart:456` (אימות ה-segment בכונן לפני התקנה) | בודקת רק שהתוצאה אינה `null` לקובץ תואם. אותה קריאה ואותו קלט נבדקים בבדיקה שבודקת גם את הגודל ואת זמן השינוי שהוחזרו | `semantic_drive_files_test.dart:154` "החותמת שמוחזרת היא הגודל וזמן השינוי של הקובץ שאומת" | הוסרה — כפילות. הוכחה: החזרת `null` תמיד מ-`semanticFileMatches` — 3 בדיקות שנשארו נכשלות, ובהן בדיקת החותמת |
| 2 | 6744579bf | `semantic_search/semantic_drive_files_test.dart:111` "קובץ שחסר או תיקייה אינם תואמים" | אותו קוד — הבדיקה `before.type != FileSystemEntityType.file` | התיקייה נבדקה עם `size: 0`, אבל בלינוקס ובמק גודל תיקייה אינו 0, ולכן היא נדחתה בבדיקת הגודל ולא בבדיקת הסוג — בדיקת הסוג לא נבדקה כלל | אין | חוזקה: הגודל שנשלח הוא גודל התיקייה עצמה (`dir.statSync().size`). מוטציה: מחיקת `before.type != FileSystemEntityType.file \|\|` — הישנה עוברת, החדשה נכשלת |
| 3 | 6744579bf | `semantic_search/semantic_drive_files_test.dart:166` "קובץ גדול מדווח התקדמות" | ההתקדמות מה-isolate של חישוב ה-hash; מגיעה למשתמש דרך `_installFromMirrorFile` (`onProgress(bytes, segment.size)`) | `expect(reported, isNotEmpty)` ו-`lessThanOrEqualTo(big.length)` — עוברת גם כשמדווח גודל הקטע האחרון במקום הסכום המצטבר | אין | חוזקה: גם שהדיווח האחרון גדול מגודל הקובץ פחות 1MB. מוטציה: `port.send(read)` ← `port.send(chunk.length)` ב-`_hashFile` — הישנה עוברת, החדשה נכשלת |
| 4 | 81bb2a111 | `semantic_search/semantic_drive_files_test.dart:123` "ביטול באמצע החישוב נקטע ואינו אימות" | ביטול ב-`_hashInIsolate` (חישוב ה-SHA-256) | מבטלת מיד אחרי הקריאה, כשהקוד עוד ממתין ל-`stat`, ולכן לא מגיעה לחישוב ה-hash שבשמה. מוטציה: ביטול שאינו נרשם ב-`_hashInIsolate` — היא עוברת. מוטציה בביטול של `boundedDriveRead` (ה-`stat`) — גם אז עוברת | `semantic_drive_files_test.dart:300` "ביטול באמצע hash מסתיים תוך פחות מ-2 שניות" (מחכה לדיווח התקדמות ורק אז מבטלת; אותה הצהרה `throwsA(isA<PatchDownloadCancelled>())`); ביטול בזמן `stat`: `:219` "stat תקוע: ביטול מחזיר שליטה" | אוחדה: הוסרה, והבדיקה המקבילה נקראת עכשיו "ביטול באמצע החישוב נקטע ואינו אימות, תוך פחות מ-2 שניות". הוכחה: המוטציה ב-`_hashInIsolate` מפילה 3 בדיקות שנשארו (כולל המאוחדת); המוטציה ב-`boundedDriveRead` מפילה את `:219` |
| 5 | b4df6ddf9 | `semantic_search/semantic_mirror_update_test.dart:937` "התקדמות האימות מדווחת גם במסלול במקום" | `_installFromMirrorFile` ב-`semantic_mirror_update.dart:381` (`onProgress?.call(bytes, segment.size)`); נקרא דרך `updateVectorsFromMirror` מ-`semantic_mirror_vectors.dart:43` (עדכון הספרייה מכונן) | בודקת רק שיש דיווח ושהסה"כ הוא גודל הקובץ (`progress.every((p) => p.$2 == big.length)`), לא את מספר הבתים שאומתו | אין (`:1172` בודקת רק את מצב הזמינות של החיפוש, מסלול דיווח אחר) | חוזקה: גם שהדיווח האחרון גדול מגודל הקובץ פחות 1MB. מוטציה: `onProgress?.call(bytes, …)` ← `onProgress?.call(1, …)` — הישנה עוברת, החדשה נכשלת |

ספירה: 1 הוסרה, 1 אוחדה, 3 חוזקו, 84 נשארו.

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

`test/semantic_search/` (כל התיקייה), עם `--coverage`, על `dev` (a5ed2ae40) ועל הענף:

| | עברו | דולגו | נכשלו |
|---|---|---|---|
| dev | 809 | 0 | 1 |
| הענף | 807 | 0 | 1 |

ההפרש (2) הוא בדיוק הבדיקה שהוסרה והבדיקה שאוחדה. הכשל היחיד זהה בשניהם ("מחיקה שנכשלה באמצע משאירה את סימן הבעלות" ב-`semantic_models_test.dart`) — הוא נובע מהרצה כמשתמש root בסביבת הבדיקה ואינו קשור לשינוי.

כיסוי (`coverage/lcov.info`): 14745 שורות מכוסות ב-`dev` וגם בענף; אף שורה בקוד היישום לא איבדה כיסוי.

`dart analyze` — אין בעיות. `dart format --set-exit-if-changed` על שני הקבצים — נקי. השינוי נוגע רק בקבצים תחת `test/`.

בדיקה חוזרת על `dev` עדכני (8e3de824c; שני הקבצים והקוד שהם בודקים לא השתנו מאז a5ed2ae40, והענף מתמזג בלי התנגשויות): `test/semantic_search/` — dev ‏822 עברו / 0 דולגו / 1 נכשלה, הענף ‏820 / 0 / 1 (אותו כשל של הרצה כ-root). כיסוי שני הקבצים: 0 שורות אבדו.

<!-- SUITE -->
