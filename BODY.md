(אין PR — VERDICT NOT READY. ראו VERDICT.md.)

## בדיקה: מסד בתיקייה 'מסדים אישיים' שנמצא בסריקת תיקייה
`exp7050v_test.dart` (מבוסס על `test/attached_libraries/attached_libraries_repository_test.dart`). הקובץ מצורף כאן ולא נדחף לענף קוד.
- מסד בשם `otzarya-unofficial-books.db` בתוך `<tmp>/מסדים אישיים`, ואז `addFolder` על התיקייה הזו.
- אחר כך שלוש "הפעלות": registry חדש שנטען מההגדרות השמורות, ואז `rescan()`.
- תוצאה, גם במצב DELETE וגם במצב WAL: `changed=false` ו-`probed=[]` בכל אחת משלוש ההפעלות. ה-fingerprint נשמר ונטען זהה.

פלט:
```
after add: [.../מסדים אישיים/otzarya-unofficial-books.db ok fp={size: 253952, modifiedMs: ..., dbVersion: 1} imm=false]
restart 0 changed=false probed=[]
restart 1 changed=false probed=[]
restart 2 changed=false probed=[]
(WAL: imm=true, אותה תוצאה)
```
