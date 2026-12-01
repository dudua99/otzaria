אין PR: התקלה כבר תוקנה ב-dev בקומיט 9622c2bc1 (הוספת `ShortcutHelper.shouldIgnoreWhileEditing` בראש `_handleGlobalKeyEvent` ב-`text_book_screen.dart`), אחרי שהדיווח נשלח.

אומת בבדיקת widget: על 9622c2bc1^ הקלדת האות של קיצור "חיפוש בספר הפתוח" בשדה החיפוש של חלונית המפרשים פותחת את חלונית החיפוש בספר (`ToggleLeftPane(true)`); על dev הנוכחי האות נשארת בשדה והחלונית לא נפתחת.

Refs #6013
