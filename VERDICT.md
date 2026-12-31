READY
ענף refactor/dead-3112c @ b15425c52 (בסיס dev ‏7c7efc06c), 6 commits, המגבלה של dead33. אין PR.
כותרת PR: "ניקוי: תרגום שאין לו קורא, ומחלקות מזויפות משותפות בבדיקות". אין Fixes/Refs: ניקוי בלי issue.
commits: e49d2e4eb תרגום ‏'ללא|searchExclude'; ‏2f20ba69a ‏FakeTitlesLibraryProvider (6); ‏82ab8608a ‏EmptyTabsRepository (30); ‏e97ca96a7 ‏StubTextBookBloc הקיים (10); ‏0fc8e7101 פורמט; ‏b15425c52 ‏NoLinksTextBookRepository (17).
נטו 1,140 שורות נמחקו, 248 נוספו. ב-lib השתנו רק settings_en.arb והקטלוג שנוצר ממנו.
המחלקות המשותפות נמצאות ב-test/test_helpers ולא ב-test/support כמו שכתוב בהערה. שם כבר נמצאים כל ה-stubs המשותפים (stub_*_bloc.dart, ‏843a0fd61), ו-test/support מכיל רתמות ולכידות.
בכל קבוצה העותקים זהים אחרי נרמול רווחים, ושם המחלקה הוא השינוי היחיד. בדקתי שלא נמחקה אף הערה: הערה שתיארה את הקובץ ב-alt_toc_sidebar_dibburim_test.dart נשארה.
assets: לא נמצא קובץ שאף אחד לא טוען. כל הלוגואים נטענים דרך support_organizations.json.
בדיקות: 61 הקבצים שהשתנו ועוד test/settings/l10n, ‏-j 1. בענף 566 עברו ו-0 נכשלו. ב-dev אותם קבצים: 566 עברו ו-0 נכשלו.
flutter analyze על כל הפרויקט נקי. dart format נקי. הקטלוג מסונכרן.
קונפליקטים: merge-tree מול dev נקי. אין קונפליקט חדש מול 74 PRs פתוחים, כולל #8630, ומול 17 ענפי refactor/perf של 31.12 ב-fork.
לא נגעתי בקבצים של PR פתוח. pubspec.lock לא השתנה. אין הגדרה חדשה ואין שינוי חזותי.
