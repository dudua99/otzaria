## split41 — פיצול שלושה קבצים ארוכים (העברה בלבד)

חלק מה-PR המשותף של הפיצולים. הבסיס הוא refactor/split40 @ af454e4d2, ועליו מוזג func43 @ 5b32e57c7 (commit מיזוג 6778d936d). split-round-0101, ‏split39 ו-func42 כבר בתוכו. הקוד הועבר כמו שהוא, ואין שינוי בהתנהגות. Refs #1692

| קובץ מקורי | לפני | אחרי | קובץ חדש | שורות | מה עבר |
|---|---|---|---|---|---|
| lib/core/info/view/app_info_dialog.dart | 817 | 162 | info_section_view.dart | 668 | מקטע נושא בדיאלוג המידע (InfoSectionView) וכל הכרטיסים שלו: תיקיות, ספרייה מצורפת, תוספים, שגיאות. גם InfoTopicIcon ופתיחת נתיב במנהל הקבצים |
| lib/utils/file/legacy_word_to_otzaria.dart | 821 | 563 | legacy_word_paragraphs.dart | 265 | בניית הפסקאות מזרם התווים של Word הישן (‎.doc): הפסקאות, הטקסט הנקי של הערות השוליים, מחסנית השדות ותווי הבקרה |
| lib/data/data_providers/sqlite_data_provider.dart | 806 | 734 | book_toc_reader.dart | 80 | קריאת תוכן העניינים של ספר: readBookTocTree ו-readBookTocEntries |

- כל הקבצים החדשים הם קבצים רגילים עם ייבואים משלהם. אין part.
- הקובץ הישן מייצא (`export ... show`) את השמות הציבוריים שעברו: InfoTopicIcon, ‏readBookTocTree, ‏readBookTocEntries. לכן אף קורא לא השתנה.
- שינויי שם, רק היכן ששני הקבצים צריכים את השם:
  - `_InfoSection` → `InfoSectionView`. נוסף `super.key`, כי הלינט דורש key לווידג'ט ציבורי.
  - `_Text` → `LegacyWordText`, ‏`_buildParagraphs` → `buildLegacyWordParagraphs`, ‏`_plainText` → `legacyWordPlainText`.
  - שלושת האחרונים לא מיוצאים מהקובץ הישן. הם נשארים בתיקייה lib/utils/file.
- ייבואים שנשארו בלי שימוש בקבצים הישנים הוסרו.
- tool/ui_lint/baseline.json: הרשומות של הכרטיסים שעברו הועברו ל-info_section_view.dart, עם אותם scope ו-fp. הסכום נשאר 489. docs/deep_links.md: נוספה שורה לקובץ החדש.

## בדיקות
- split_check.py (בסיס..ענף): ‏NAMES 42→42. נעלמו רק ארבעת השמות הישנים, ובמקומם נוספו ארבעת השמות החדשים. ‏MISSING code 13 ו-ADDED code 13: אותן שורות עם השם החדש, ועוד `super.key`. ‏MISSING imports 0. כל קובץ חדש בא מבלוק רצוף בקובץ הישן.
- מספר ההפניות לשמות שעברו ב-lib/test/integration_test/tool (בלי שורות import/export/show) זהה לפני ואחרי, גם לשמות הפרטיים שעברו.
- flutter analyze על כל הפרויקט: אין בעיות. ‏dart format נקי. ‏ui_lint ‏--check: 0 חדשות.
- 96 קבצי הבדיקה שמייבאים את הקבצים שנגעתי בהם, ובהם ui_lint ו-ci_enforcement_catalog: בענף ‎+1849 ~5 -8, ובבסיס ‎+1849 ~5 -8. שמונה הכשלונות זהים בשני הצדדים, כי בדיקות של הרשאות קבצים נכשלות כשרצים כ-root.
- CI של ה-fork (Flutter Tests): כל 18 ה-jobs עוברים בענף ובבסיס. ה-shards זהים (עברו/דולגו): 7734/19, ‏7769/44, ‏8253/11, ‏8410/82, ‏8553/47.
- flutter build linux --debug הצליח. האפליקציה רצה 80 שניות תחת Xvfb ‏(he_IL) בלי FLUTTER ERROR.
- QA בלתי תלוי: השורות שנמחקו מכל קובץ ישן (אחרי החלפת השמות) זהות לתוכן הקבצים החדשים; ההבדל היחיד הוא `super.key` ב-InfoSectionView. 90 קבצי בדיקה (רשימה משלי), כמשתמש רגיל לפי RECIPE של tests0101: בענף ‎+1617 ~5, ובבסיס ‎+1617 ~5, בלי כשלונות. merge-tree מול dev 1eb40eb62 ומול 80 ה-PRים הפתוחים: אין התנגשות חדשה.
<!-- SUITE -->
