# fresh0101 — תקלות בקוד שמוזג ל-dev מאז 30.12

נקרא: 84 מיזוגים של first-parent ב-upstream/dev מ-30.12 עד 23f98fdfd (01.01), שלנו ושל אחרים. בלי סגנון, בלי קריסות/תקיעות מדיווחים, בלי נגישות.
נמצאו שלוש תקלות שבדיקה נכשלת מוכיחה על dev 23f98fdfd. כל בדיקה נמצאת בענף wip משלה (commit אחד מעל dev, בדיקה בלבד, בלי תיקון).

## 1. לחיצה על קטגוריה בעץ התוצאות בזמן טעינה לא עושה כלום (#8445, commit d0eb0f7d2)
- `lib/search/bloc/search_bloc.dart` `_onJumpToFacet`: `canJump() => !state.isLoading || _jumpLoading?.run == event.run`. כשטוען עמוד המשך (LoadMoreResults, נשלח לבד בגלילה) או כשההרצה עוד זורמת, ואין קפיצה שממתינה, הפונקציה חוזרת בלי כלום.
- `full_text_facet_filtering.dart` `_setFacet` כבר שלח את הלחיצה ל-`scrollToFacet` ויצא, כך שאין גם SetFacet. לפני #8445 אותה לחיצה סיננה.
- בדיקה: `wip/fresh-1` b9f70d230, `test/search/search_jump_to_facet_test.dart` "לחיצה בזמן טעינת עמוד המשך אינה הולכת לאיבוד". על dev: נכשלת (לא נשלחה בקשת שורה, אין jump, אין SetFacet). 10 הבדיקות האחרות בקובץ עוברות.
- הצעת תיקון: כשאי אפשר לקפוץ בגלל טעינה, לחזור ל-SetFacet (ההתנהגות שלפני #8445), או לשמור את הלחיצה ולבצע אותה כשהטעינה נגמרת.

## 2. הסרה מרוכזת אחרי ביטול הסינון "לא בשימוש" מדלגת על תוסף שבשימוש שהמשתמש בחר (#8157, commit a70327bb5)
- `lib/settings/panels/tools_management_panel.dart`: "הסרה מרוכזת" קורא ל-`selection.enter(onlyIfUnused: true)`. הצ'יפ "לא בשימוש (n)" משנה רק את `_unusedOnly`, ו-`PluginSelection._onlyIfUnused` מתאפס רק ב-`exit()`.
- אחרי ביטול הסינון הרשימה המלאה חוזרת והבחירה נשארת פעילה. המשתמש מסמן תוסף שבשימוש, מוחק ומאשר, ונשלח `UninstallPluginsRequested(..., onlyIfUnused: true)`. ב-`plugin_system_bloc.dart` (שורה 1006) `isStillApproved` = `isStillUnused`, שמחזיר false, ולכן התוסף לא נמחק ומדווח "דולג כי בשימוש".
- בדיקה: `wip/fresh-2` bbdcf22f2, `test/settings/panels/tools_management_panel_test.dart` "ביטול הסינון בזמן הבחירה: תוסף שבשימוש שנבחר אכן נמחק". על dev: נכשלת ב-`expect(event.onlyIfUnused, isFalse)`.
- הצעת תיקון: לאפס את `onlyIfUnused` של הבחירה כשהסינון מבוטל, או כשנבחר תוסף שאינו ברשימת הלא-בשימוש.

## 3. "פרשת X" לא מוצא פרשה שנייה בכותרת מחוברת, או "פרשת" בכותרת האב (#8617, commit e6eeaec57) — תלוי בנתונים
- `lib/utils/text/find_ref_text_matching.dart`: `withParashaKeys` בונה מפתח רק מהמילה שמיד אחרי "פרשת" באותה כותרת, ו-`altTocParashaQueryTokens` מחליף את "פרשת" בשאילתה במפתח הזה. לכן:
  - "פרשת תזריע מצורע" + השאילתה "פרשת מצורע": אין התאמה (לפני #8617 הטוקנים "פרשת" ו"מצורע" היו בנתיב והייתה התאמה).
  - "פרשת" בכותרת האב ו"בשלח" בבת: אין התאמה, כי המפתחות נבנים לכל כותרת בנפרד.
- בדיקה: `wip/fresh-3` b7f1bf749, `test/find_ref/find_ref_parasha_combined_heading_test.dart`. שתי הבדיקות נכשלות על dev.
- מגבלה: לא בדקתי אם בספרייה v44/v45 יש כותרות AltToc כאלה. אם אין, זה רק מקרה קצה. לבדוק ב-seforim.db לפני שמתקנים.

## נבדק ונפסל (אין תקלה שאפשר להוכיח)
- חיצוניים גדולים: #8335 (מיקום עוגנים, נקרא בחלקו בלבד בגלל הגודל), #8534.
- חיצוניים קטנים: #8419, #8619, #8270, #8259, #8194, #8315, #8272, #8655, #8647, #8657, 9d6985205, cb14e3f4a, #8612, #8618, #8586.
- שלנו: כל השאר, כולל #8630 (cleanup, שקול), #8650, #8599, #8518, #8511, #8457, #8538, #8320, #8500, #8079.
- חשדות חלשים שנפסלו: קפיצה ב-library_panel בזמן אנימציה של מגירה (אין דרך דטרמיניסטית להגיע); `savedNoteLine` עם `origin!` להערה משוערת עם pdfAnchor (רק דרך מיזוג גיבוי מלאכותי); `_sourceLines` כשמטמון שורות הקישורים נפלט (תלוי בפליטה מהמטמון).

## בדיקות
- `flutter test test/search/search_jump_to_facet_test.dart` על wip/fresh-1: ‎+10 ‎-1 (החדשה נכשלת).
- `flutter test test/settings/panels/tools_management_panel_test.dart --plain-name 'ביטול הסינון בזמן הבחירה'` על wip/fresh-2: ‎-1.
- `flutter test test/find_ref/find_ref_parasha_combined_heading_test.dart` על wip/fresh-3: ‎-2.
- `dart format` ו-`dart analyze` על שלושת קובצי הבדיקה: נקי.
<!-- SUITE -->

## QA עצמאי (qa-fresh0101)
- שלוש הבדיקות הורצו על dev ‏23f98fdfd (כל ענף wip הוא commit אחד מעל dev): ‏fresh-1 ‏+10 -1, ‏fresh-2 ‏+58 -1, ‏fresh-3 ‏-2. הן נכשלות בדיוק בשורות שצוינו.
- 1 (‏#8445): המסלול האמיתי אומת. לחיצה בעץ עוברת ב-`_setFacet` ל-`onScrollToFacet`, משם ל-`TantivySearchResults.scrollToFacet`, שם נשלח `JumpToFacet`, ו-`_onJumpToFacet` חוזר בלי כלום כש-`isLoading`. תיקון לייחוס: את השמירה `state.isLoading → return` הכניס b53bd6e40 (‏#7625), ו-d0eb0f7d2 רק הקל אותה. שניהם באותו PR ‏#8445, שמוזג ב-30.12, ולכן המשפט "לפני #8445 הלחיצה סיננה" נכון.
- 2 (‏#8157, ‏a70327bb5): אומת. הדיאלוג `showDeletePluginsDialog` מציג את שם התוסף שבשימוש ושואל אם למחוק אותו, ואחרי האישור הבלוק מדלג עליו, כי `onlyIfUnused` נשאר true.
- 3 (‏#8617): המקרה של כותרת מחוברת ("פרשת תזריע מצורע" מול "פרשת מצורע") אמיתי, בכל מסלולי הטוקנים. המקרה של כותרת אב וכותרת בת נכון רק לרשימות שנבנות לכל כותרת בנפרד (`alt_toc_flat_index.dart` ו-`seforim_repository.dart`, ‏ownTokens). ב-`find_ref_repository.dart` הרשימה נבנית מהנתיב המלא (`wholePath: true`), ושם המפתח נוצר מהטוקנים הסמוכים. נשארת המגבלה של הנתונים: לא בדקתי ב-seforim.db (אין ספרייה במכונה).
