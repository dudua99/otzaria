## תוצאת בדיקת איכות
הענף `test/audit-search-completion-ta6-4` (ראש 5c36dabb8) לא ייפתח כ-PR: השינוי היחיד שבו (בדיקת "כשל בחיפוש אינו נפלט" ב-`test/search/search_completion_test.dart` — החלפת `isNotNull` בהודעה המדויקת 'אירעה שגיאה בעת החיפוש') כבר כלול כלשונו ב-PR הפתוח #7489 ("בדיקות חיפוש: חיזוק בדיקות חלשות ואיחוד בדיקות חוזרות", קומיט aeab18765).

## בדיקות
- `git diff pr-7489 5c36dabb8 -- test/search/search_completion_test.dart` — ריק: תוכן הקובץ זהה לחלוטין לזה שב-#7489 (ראש ee034c61a).
- `lib/search/bloc/search_bloc.dart:587` ב-upstream/dev (7ebeda0f2) עדיין מציב את אותה הודעה, כך שהחיזוק נכון — אבל הוא כבר מכוסה ב-#7489.

<!-- SUITE -->
