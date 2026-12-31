READY
QA בלתי תלוי ל-dead33 (worker 00-C, לא הכותב). ענף refactor/dead-3112c @ b15425c52, בלי commits חדשים ממני. הבסיס upstream/dev ‏7c7efc06c, ו-dev לא זז מאז.
כותרת PR: "ניקוי: תרגום שאין לו קורא, ומחלקות מזויפות משותפות בבדיקות". אין Fixes/Refs, כי זה ניקוי בלי issue.
מה בדקתי בעצמי:
- 'ללא|searchExclude': ב-lib, ‏test, ‏tool ו-integration_test אין קריאה עם context 'searchExclude'. המפתח נבנה רק מ-context מילולי (settings_text.dart:8). הקריאה היחידה נמחקה ב-5acf9a271, והמפתח נוסף ב-ab4ce823f. לכל 8 מפתחות ה-context האחרים יש קורא.
- הקטלוג: dart run tool/generate_settings_l10n.dart מדווח "up-to-date" (2,228 ערכים), בלי diff.
- זהות המחלקות: סקריפט השווה כל מחלקה שנמחקה למחלקה המשותפת, בלי רווחים והערות ועם החלפת השם. כל 63 זהות: StubTextBookBloc ‏10, ‏EmptyTabsRepository ‏30, ‏NoLinksTextBookRepository ‏17, ‏FakeTitlesLibraryProvider ‏6. אף שם ישן לא נשאר בשימוש, ולמחלקות המשותפות אין מצב סטטי שיכול לדלוף בין בדיקות.
- assets: כל 49 הקבצים מוזכרים בשמם ב-lib, ב-linux/windows/installer/tool, ב-pubspec או ב-support_organizations.json. החריגים היחידים הם שני קובצי ‎.gitkeep, ששומרים על תיקיות שרשומות ב-pubspec. הטענה "אין מה למחוק" נכונה.
בדיקות (‎-j 1, אותם 61 קובצי בדיקה + test/settings/l10n): בענף ‎+566 ‏-0, ב-dev ‏+566 ‏-0. בשני הצדדים EXIT=0.
flutter analyze על כל הפרויקט נקי. dart format על 65 הקבצים שהשתנו נקי. ב-lib אין שינוי מלבד ה-arb והקטלוג, ולכן אין שינוי ב-ui_lint.
קונפליקטים: merge-tree מול dev נקי. מול 75 ה-PRs הפתוחים אין קונפליקט חדש. ‏#3036, ‏#6220, ‏#6283, ‏#6319 ו-#8072 נוגעים ב-arb או בקטלוג בשורות אחרות. אף אחד מהם לא מוסיף את המפתח או קריאה אליו. ‏#8072 משנה את search_dialog.dart, שכבר נמחק ב-dev, והוא מתנגש עם dev בלי קשר לענף הזה.
אין הגדרה חדשה, אין שינוי חזותי, ו-pubspec.lock לא השתנה. אין צורך בבדיקה חזותית.
