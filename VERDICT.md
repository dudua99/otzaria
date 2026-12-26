READY
QA בלתי תלוי (T2) של test/audit-ta5c @ 5a99b12ae (תוצאת היצרן prbody/ta5c-g-fix). לא נדרשו קומיטים חדשים.
כותרת הקטע: בדיקות קישורים ישירים: חיזוק בדיקת קידוד רווחים בקישור להדגשת טקסט
חיזוק (שורה 1): המוטציה חוזרה ב-book_link_builder.dart:87 (`encoded` עם רווח גולמי) — copy_direct_link_test הישן עובר כולו (38), החדש נכשל רק בבדיקה הזו. גם מוטציה נוספת (רווח → `+`) נתפסת רק בבדיקה החדשה. המחרוזת הצפויה היא הקידוד הנכון (עוברת על הענף).
"מי משתמש היום": buildTextMarkLink (book_link_builder.dart:78) נקרא מ-text_book_screen.dart:3499, direct_link_menu_entries.dart:58 ו-book_link_builder.dart:128 — נכון. מספרי השורות בטבלה נכונים (:170, :164).
ספירות: 57 קובצי test/utils/*_test.dart — בסיס f742cba60 ‏975/0/2 = ענף 975/0/2, זהה למדווח.
כיסוי: 0 שורות אבדו ו-0 נוספו (book_link_builder.dart זהה).
analyze/format נקיים; רק test/ (קובץ אחד); אף אחד מ-28 ה-PR הפתוחים לא נוגע בקובץ; הענף מכיל את upstream/dev f742cba60.
סעיף 8 של QA.md — לא רלוונטי: שינוי בבדיקות בלבד.
