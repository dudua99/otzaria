READY
QA בלתי תלוי ל-prbody/ta13-4-fix לפי notes/testaudit.md סעיף 4.
ענף: test/audit-find-ref-ta13-4, ראש 2452b20df (ללא קומיטים חדשים מה-QA).
כותרת PR: בדיקות find_ref: הסרת בדיקת כפילות בפתיחת תוצאה
שורת REMOVE היחידה: הבדיקה שהוסרה (בסיס :836) והבדיקה המקבילה (בסיס :1370, בקבוצה "פתיחה מאיתור בוחרת את קטע היעד" — בלי setUp משלה) — אותו קלט בדיוק (Bookmark באינדקס 40, DbReferenceResult 'בראשית' segment 0 bookId 1) ואותה קריאה ל-_openResult; המקבילה בודקת index==40 וגם linkSelectedLine==null — חזקה יותר. לפני הבדיקה שהוסרה לא היה תג issue.
מוטציה (initialIndex בלי lastOpened?.index, ‏lib/utils/navigation/book_open_coordinator.dart:209): בענף 36/1 נכשלה (המקבילה), בבסיס 36/2 — הבדיקה שהוסרה לא תפסה שום דבר שהמקבילה לא תופסת.
עמודת "מי משתמש בו היום": book_open_coordinator מיובא ב-find_ref_dialog.dart, open_book.dart ועוד — נכון.
רק test/ השתנה; הקובץ לא מופיע ב-notes/testaudit-openprs.txt; אין PR פתוח שנוגע בו.
ספירות: בסיס 85421b55e ‏38/0; ענף 37/0; ענף ממוזג על upstream/dev 8e7cad385 ‏37/0 (dev עצמו 38/0).
analyze/format נקיים. merge-tree מול upstream/dev 8e7cad385 נקי; 58 PR-ים פתוחים — אין קונפליקט חדש.
אין החלטות פתוחות; אין צורך בבדיקה ויזואלית.
