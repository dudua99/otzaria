אין PR: לא נמצא באג (ראו VERDICT.md).

מה נבדק: שינוי "מקורות אחרים לספרים" מ"אל תציג" ל"הצג הכל" מרענן מיד את חיפוש הספרייה הפתוח. את זה עושה ה-BlocListener ב-`lib/library/view/library_browser.dart`, שקיים מאז 58ebe599b. אין צורך לחפש שוב.

נשאר להחלטת המתחזקים: ההצעה של המדווח להציג במסך "לא נמצא" רמז שמקורות חיצוניים כבויים, בלי הגדרה חדשה.

Refs #8132

## בדיקות
- `flutter test test/library/view/library_external_sources_refresh_test.dart` (wip/fix-8132 @ f2bc241f9): על dev 1 עבר / 0 נכשל. כשה-listener מנוטרל: 0 עבר / 1 נכשל.

<!-- SUITE -->
