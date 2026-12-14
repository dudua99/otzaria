READY
QA עצמאי ל-ta4-9 לפי סעיף 4 ב-notes/testaudit.md. לא הוספתי קומיטים.
ענף: test/audit-release-ta4-9 @ b7a4b9639 (קומיט אחד מעל upstream/dev 85421b55e).
כותרת PR: בדיקות release: חיזוק בדיקת hash ב-update_package
FIX-WEAK #1, בדיקת מוטציה (zstd מותקן; בלעדיו הבדיקה מדלגת):
- שורה 290 ב-generate_update_package.dart: ‏'oldSha256': 'a' * 64. הבדיקה הישנה עוברת, החדשה נכשלת.
- מוטציה נוספת שלי, שורה 292: ‏'newSha256': 'b' * 64. הבדיקה הישנה עוברת, החדשה נכשלת.
ה-isNot(old==new) שהוסר: ההשוואה המדויקת לשני ה-hash חזקה ממנו.
"מי משתמש היום" נכון: buildUpdatePackage נקרא מ-tool/release/build_update_packages.sh ומ-signing_install_macos.yml.
רק test/ השתנה. הקובץ לא ב-testaudit-openprs.txt, ואף אחד מ-71 ה-PRs הפתוחים לא נוגע בו.
merge-tree מול dev נקי.
update_package_test.dart: ‏25/25 עוברות, גם בענף וגם ב-base.
analyze ו-format נקיים.
אין צורך בבדיקה חזותית.
