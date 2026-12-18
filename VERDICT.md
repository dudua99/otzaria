READY
QA עצמאי לענף test/audit-text-book-utils-ta1-9, ראש d0d2cb5d0 (בלי קומיטים חדשים). כותרת PR: בדיקות text_book/utils: איחוד שתי בדיקות זהות של טווח כותרת דף
האיחוד נכון: dafHeadingSourceRange מחשבת את הטווח רק מהכותרת ומתוכן העניינים ומחליפה את היעד ב-withTargetRange, כך ש-index2 של הקישור (611 מול 615) לא נקרא. שתי ה-expect ושתי ההערות נשמרו בבדיקה המאוחדת; תג #6967 בשם הקבוצה נשאר.
מוטציה (first = page.index + 2 ב-daf_heading_range.dart): הבדיקה המאוחדת נכשלת (וגם שתי בדיקות הטווח האחרות).
קוראים (git grep): combined_book_screen.dart ו-simple_text_viewer.dart דרך LatestDafHeadingSource — נכון.
test/text_book/utils + section_source_link_test.dart: בסיס 5af2c4187 ‏831/0, ענף 830/0 — זהה ל-BODY.
כיסוי: 15106 שורות בשניהם, אף שורה לא אבדה; daf_heading_range.dart 45/58 בשניהם.
analyze נקי, format נקי, רק test/ השתנה, הקובץ לא ברשימת ה-PRs הפתוחים ואף PR פתוח (65) לא נוגע בו. merge-tree מול upstream/dev e6d8b90c9 נקי, אין התנגשות חדשה מול PR פתוח.
