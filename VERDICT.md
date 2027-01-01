READY
QA בלתי תלוי של split41. ענף refactor/split41 @ 01c44dd3ce, בסיס להשוואה 6778d936d (tmp/split41-base). לא נוספו commits.
הוכחה 1 (שלי, סקריפט mv.py): לכל אחד משלושת הזוגות, השורות שנמחקו מהקובץ הישן אחרי החלפת 4 השמות (_InfoSection→InfoSectionView, _Text→LegacyWordText, _buildParagraphs→buildLegacyWordParagraphs, _plainText→legacyWordPlainText) שוות לתוכן הקובץ החדש, כולל הערות. ההבדל היחיד: super.key בבנאי של InfoSectionView. בקבצים הישנים נוספו רק שורות export show ושורות הקריאה בשם החדש.
הוכחה 2: קבצים שנקראים כטקסט: dialog_wording_test קורא את app_info_dialog.dart (confirmText 'סגור' נשאר שם); JX-21 ב-CI_ENFORCEMENT.md (גופן monospace) נשאר ב-app_info_dialog.dart:104. baseline.json: רק העברת רשומות בין מפתחות, אותם scope/fp; ui_lint_cli --check: 0 חדשות בענף ובבסיס.
הוכחה 3: Flutter 3.50.1: dart analyze lib test integration_test tool: No issues found. dart format על 6 הקבצים: 0 שינויים.
הוכחה 4: 90 קבצי בדיקה (כל מי שמייבא את הקבצים או משתמש בשמות), כמשתמש tester לפי RECIPE של tests0101 (עם libgtk-3-dev ו-rust 1.99.0 לבניית super_native_extensions): בענף +1617 ~5, ובבסיס +1617 ~5. הכל עובר בשני הצדדים.
התנגשויות: merge-tree מול upstream/dev 1eb40eb62 נקי (גם הבסיס נקי). מול 80 ה-PRים הפתוחים ב-Otzaria/otzaria: 0 התנגשויות חדשות לעומת הבסיס.
לא בדקתי בעצמי הפעלה תחת Xvfb (הוכחה 5 של הכותב). סעיף 8 של QA.md לא רלוונטי: העברת קוד בלי שינוי התנהגות.
חלק מה-PR המשותף של הפיצולים. Refs #1692. אין הגדרה חדשה. אין צורך בבדיקה חזותית.
