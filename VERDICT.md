READY
QA בלתי תלוי של 7496i2 (סבב 2 של PR ‏#7819, ‏#7496: עיגול במקום פס). ענף feat/category-progress-7496 @ 4a5d0bfe6, קומיט QA אחד חדש מעל 713658a0e. push רגיל, בלי force.
נמצאה תקלה אחת ותוקנה: VERDICT של ה-fix טען שלא צריך את התווית ui-baseline, וזה לא נכון. ה-UI Baseline Guard סופר לפי (כלל, קובץ, scope), ולכן העברת _CycleRing ל-progress_ring.dart / ProgressRing.build נספרת כגידול: +1 UIL-013, ‏+1 UIL-016, ‏+2 UIL-017, ‏+1 UIL-029. הרצתי את סקריפט ה-python של ה-guard מול בסיס ה-PR. אחרי ה-push של 713658a0e ‏(19:52Z) ה-PR עבר לטיוטה (20:10Z לפי search API). כנראה בגלל ה-guard, אבל ה-checks לא נגישים מכאן.
התיקון (4a5d0bfe6): המימוש נשאר _CycleRing ב-book_card_widget.dart, ו-ProgressRing הציבורי רק בונה אותו. progress_ring.dart נמחק, ו-baseline.json זהה לבסיס (ה-PR לא נוגע ב-tool/ui_lint). הציור זהה לגמרי, אז הצילומים ב-qa-shots/7496i2-real עדיין תקפים.
כותרת PR (ללא שינוי): "תיקון issue #7496 — סיכום התקדמות לפי קטגוריה בשמור וזכור, והסדרים מקופלים". ‏Fixes #7496.
הבדיקה החדשה נכשלת על e4bf5d3d6 (4 עברו, 1 נכשלה) ועוברת בענף (5/5).
47 קבצים (כל מי שמייבא shamor_zachor, ובדיקות ui_lint/catalog/scan_dirs): בענף 1131 עברו, 1 דולגה, 0 נכשלו. בבסיס e4bf5d3d6 ‏1130 עברו, 1 דולגה, 0 נכשלו.
flutter analyze על כל הפרויקט נקי. format נקי. ui_lint --check: ‏0 חדשות.
merge-tree מול upstream/dev ‏bebdeb97c (26 קומיטים לפני הענף) נקי. אין התנגשות חדשה מול 52 PR פתוחים.
סקירת הקוד: הטבעת בסיכום יושבת ב-Row בלי Expanded, ולכן מקבלת רוחב לא חסום, והגודל נשאר 38 כמו בכרטיס. "4.5%" נכנס בטבעת. בכרטיס הספר אין שינוי בהתנהגות, כי label תמיד קיים שם.
לפתוח: להחזיר את PR ‏#7819 ממצב טיוטה ל-Ready (אחרי שה-guard ירוק על 4a5d0bfe6), לעדכן את הגוף מ-BODY.md ולענות ל-Nathaniel-260. אם המתחזקים מעדיפים קובץ נפרד ל-ProgressRing, צריך שיוסיפו את התווית ui-baseline. כדאי שהמעצב יביט בצילומים.
