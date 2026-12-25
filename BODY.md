## test/library_update/mirror/ — קובץ חדש (library_mirror_semantic_vectors_test)

## מה השתנה

סקירה של קובץ הבדיקה החדש `library_update/mirror/library_mirror_semantic_vectors_test.dart` (21 בדיקות: השער של הוקטורים, השירות שמריץ אותם אחרי הנלווים, החיווט בהרכבה, ומקור מקומי מאחורי עטיפות). כל גופי הבדיקות נקראו והושוו זה לזה ולבדיקות האחרות של `CompanionAssetsService.verifyAndUpdate` בתיקייה. השינוי נוגע בקובץ בדיקה אחד בלבד, בלי שינוי בקוד היישום (`lib/`): הוסרה בדיקה אחת (כפילות); 20 הבדיקות האחרות נשארו כמות שהן. גם קובץ העזר החדש `test/support/recording_drive.dart` נקרא — הוא משמש שני קבצי בדיקה ונשאר.

מספרי השורות בטבלה הם לפי הקובץ ב-`dev`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | de5df7477 | `library_update/mirror/library_mirror_semantic_vectors_test.dart:189` "ריצה שבוטלה אינה מגיעה לוקטורים" | `CompanionAssetsService.verifyAndUpdate` — השער `semanticFromMirror != null && !cancelled()` לפני עדכון הוקטורים מהכונן (`companion_assets_service.dart:192`); השירות נוצר בעדכון מהכונן (`libraryMirrorCompanionAssets`) | `isCancelled: () => true` עוצר את הריצה כבר אחרי הקטלוג (`if (cancelled()) return`), ולכן הבדיקה אינה מגיעה כלל לשער של הוקטורים שבשמה. אותן הצהרות (`ran == false`, הוקטורים לא נשאלו) נבדקות בבדיקה שמבטלת רגע לפני הוקטורים | `library_mirror_semantic_vectors_test.dart:160` "ביטול שהגיע באמצע הנלווים האחרונים: הוקטורים אינם רצים" | הוסרה — כפילות. הוכחה: מחיקת `&& !cancelled()` מהשער — הבדיקה שהוסרה עוברת, המקבילה נכשלת |

ספירה: 1 הוסרה, 20 נשארו.

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

`test/library_update/mirror/` (כל התיקייה), עם `--coverage`, על `dev` (a5ed2ae40) ועל הענף:

| | עברו | דולגו | נכשלו |
|---|---|---|---|
| dev | 327 | 0 | 0 |
| הענף | 326 | 0 | 0 |

ההפרש (1) הוא בדיוק הבדיקה שהוסרה. כיסוי (`coverage/lcov.info`): 3918 שורות מכוסות ב-`dev` וגם בענף; אף שורה בקוד היישום לא איבדה כיסוי.

`dart analyze` — אין בעיות. `dart format --set-exit-if-changed` — נקי. השינוי נוגע רק בקבצים תחת `test/`.

בדיקה חוזרת על `dev` עדכני (8e3de824c; הקובץ והקוד שהוא בודק לא השתנו מאז a5ed2ae40, והענף מתמזג בלי התנגשויות): `test/library_update/mirror/` — dev ‏327 עברו / 0 / 0, הענף ‏326 / 0 / 0. כיסוי הקובץ: 0 שורות אבדו.

<!-- SUITE -->
