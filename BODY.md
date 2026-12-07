<!-- NOT READY: לא לפתוח. ראו VERDICT.md. טיוטה בלבד, למקרה שיוחלט לשמור את השינוי כשיפור נפרד. -->
## מה היה שבור
ספר טקסט שנטען מהר מציג את מחוון הטעינה מיד (טבעת, אייקון והכיתוב "טוען את הספר"), ומיד אחריו את הטקסט. מחוון שמופיע לרגע ונעלם נראה כהבהוב.

## הסיבה
מאז שמסך הספר נכתב, המחוון של `TextBookLoading` מוצג מיד, בלי השהיה. ב-b94500d2d (#4238) הוא גדל לטבעת עם אייקון וכיתוב, ולכן ההבהוב בולט יותר. לצורת הדף כבר היה `_DelayedLoading` פרטי בדיוק לבעיה הזו.

## התיקון
`_DelayedLoading` עבר ל-`DelayedLoadingIndicator` המשותף ב-`lib/widgets/feedback`. הוא ריק עד `AppTokens.animNormal`, ואז מציג את המחוון. מסך ספר הטקסט וצורת הדף משתמשים בו. טעינה שנמשכת יותר מ-250ms מציגה את המחוון כמו קודם.
נוספו בדיקת חוזה, ושורות בקטלוג (DESIGN_SYSTEM.md, agent_ui_reference.md, AGENTS.md).

Refs #6806

## בדיקות
- `test/text_book/view/text_book_loading_indicator_delay_test.dart` (חדש): נכשלת על dev, כי המחוון קיים כבר בפריים הראשון. בענף היא עוברת: אין מחוון במשך 200ms, והוא מופיע אחרי 300ms.
- בדיקת חוזה חדשה ל-`DelayedLoadingIndicator` ב-`components_contract_test.dart`.
- `flutter test -j 1 test/text_book test/tzurat_hadaf test/design_system`: בענף 6196 עברו, 5 דולגו, 1 נכשלה. ב-dev 1453f4f57 ‏6194 עברו, 5 דולגו, 1 נכשלה. הכישלון זהה בשני הצדדים: `page_shape_super_commentary_wait_test` תלויה בזמן.
- `dart analyze` ו-`dart format` נקיים. ui_lint: אין הפרות חדשות.
<!-- SUITE -->
