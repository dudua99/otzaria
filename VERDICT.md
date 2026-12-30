READY
‏PR #8428 התנגש עם dev; מוזג dev לענף (בלי rebase ובלי force push), ועכשיו merge-tree מול dev נקי.
ענף: feat/notes-screen-compact-rows-7982 @ aa68eb8af (fast-forward מ-0b82ef457): ‏8af2e97dc מיזוג upstream/dev ‏0c56c6f67, ‏aa68eb8af בדיקה.
ההתנגשות היחידה: lib/personal_notes/view/personal_notes_screen.dart. כל מה ש-dev הוסיף לקובץ (0214a7037c, mmichaelush), שורה-שורה, ואיפה הוא עכשיו:
1. import note_collection_utils.dart — שורה 35 (בלי התנגשות).
2. import open_personal_notes_target.dart — שורה 37 (בלי התנגשות).
3. MetaChip "מיקום משוער" (NotesMessages.notePlaceIsEstimated, tooltip noteEstimatedPlace(note)) בכרטיס הישן — עבר לשורת התגיות של השורה הצפופה, אחרי "שורה קודמת", בגודל small כמו שאר התגיות שם (שורות 1574-1580).
4. ?noteEstimatedPlace(shown) בכותרת המשנה של חלון הצפייה — שורה 1684 (בלי התנגשות).
5. showEstimatedPlace(note) בפתיחת הערה בספר — שורה 1831 (בלי התנגשות).
אין שינוי אחר של dev בקובץ הזה מאז נקודת הפיצול (git diff של merge-base..dev).
בדיקה חדשה (personal_notes_screen_test): התגית מופיעה בשורה הצפופה של הערה משוערת עם ה-tooltip הנכון, ולא בהערה אחרת. נכשלת כשמוחקים את התגית מהשורה (נבדק), עוברת בענף.
בדיקות (הסוויטה של גוף ה-PR): ענף 4327 עברו, 3 דולגו, 0 נכשלו; dev ‏0c56c6f67: ‏4325 עברו, 3 דולגו, 0 נכשלו. ‏flutter analyze על כל הפרויקט נקי; dart format נקי; ui_lint --check תקין; ci_enforcement_catalog עובר (baseline 487, תואם).
BODY.md: גוף ה-PR הנוכחי עם המספרים החדשים, שורת "מיקום משוער" בתיאור ובבדיקות, ושורות lib ‏241/330 מול dev.
התנגשויות עם PRs פתוחים, כולן מהשינוי של ה-PR עצמו ולא מהמיזוג: CI_ENFORCEMENT.md (מספר ה-baseline) מול #3036, #8046, #8156, #8337; compact_list_row.dart מול #8046 ו-#8156; personal_notes_screen.dart מול #3036 ו-#8337. כל הארבעה כבר מתנגשים עם dev בקבצים אחרים.
לא נבדק באפליקציה האמיתית; שינוי חזותי קטן (תגית small בשורת התגיות), הצילומים שבגוף נשארים נכונים לשאר השורה.
