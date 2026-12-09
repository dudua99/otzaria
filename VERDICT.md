READY
הוכן בלבד (בלי PR ובלי דחיפה למאגרי הספרייה): סדרת שמות אחידים (3209) נבנתה מחדש על main הנוכחי של otzaria-library ‏(efb9ef23).
- הענף הישן names/uniform-titles-3209 ‏(6965a61a, 10 קומיטים על f4b89786) מפגר ב-376 קומיטים; cherry-pick ישיר מתנגש ב-6 קבצים (locked_metadata, book_info, book_renames, category_renames, commentator_collective_titles, SourcesBooks). לכן כל שינוי הוחל מחדש על התוכן של main (שורה מול שורה), לא בכפייה.
- מה עדיין נחוץ: 124 מתוך 128 העברות הקבצים (גרשיים בשמות 23 תיקיות + «חידושי» בכתיב מלא ב-4 קבצים), 24 שורות book_renames.csv, ‏11 category_renames.csv, ו-28 אירועי rename ביומן הזהות. שום דבר מזה לא נעשה ב-main בינתיים.
- מה ירד: 4 קבצי «פירוש הגרא» — ב-8.12 ‏yom-chadash ‏(d0c32ccf) העביר אותם לתיקייה «הגרא». לא שיניתי את ההחלטה שלו (renames_status.tsv).
- תוקנו ידנית 5 שורות שבהן main שינה את הטקסט מאז (י־הודה → יהודה ב«ליקוטי מהריל»): רק מקטע הנתיב הוחלף, כמו בענף המקורי.
- חפיפה עם Bshlomecha: ‏#1977 נוגע רק ב-sefaria_metadata_changes.csv, ב-47 ספרים אחרים — אין ספר משותף. ההתנגשות שנראית ב-merge-tree קיימת גם בין #1977 ל-main בלי השינוי שלנו (#1977 מפגר ב-102 קומיטים). ‏#1990 (שער ספריא) — אין קבצים משותפים, ואין התנגשות.
בדיקות:
- validateForDbInputs של SeforimLibrary ‏(082beb37) מול מסד v42-20261206004418 (sha256 של החלקים והארכיון נבדק מול ה-manifest, עם buildstate של v42): ‏BUILD SUCCESSFUL. הורצו 11 שינויי שם של תיקיות ו-24 של ספרים, בלי שגיאה. מול main (בסיס) אותו כלי עובר גם הוא. ההבדל היחיד באזהרות: ‏340 → 344 שמות לא מותאמים ב-generations — אלה 4 הספרים ששמם השתנה בקובץ, שבמסד v42 עדיין בשם הישן (נבדק ב-sqlite). זה ייסגר בבנייה הבאה.
- ‏11 מודולי unittest של validate-fordb-book-names.yml: ‏220 OK. ‏check_locked_metadata.py --git-rev HEAD --since origin/main: ‏6951 ערכים תקינים.
- validate_fordb_book_names.py (בלי ספריא — sefaria.org חסום כאן): אותה קבוצה של 474 שמות "לא נמצא" כמו ב-main. ההבדל היחיד הוא שהשמות שונו. בנוסף מוצגים 3 שינויי-שם ש-CI ייישר אוטומטית במיזוג ל-main: הקובץ חוות דעת חדושים_links.json יקבל את השם החדש, וההפניות בקישורי שולחן ערוך יורה דעה יעודכנו.
- לא הורצו build+delta מול v42 (כ-3 שעות לעץ).
סביבה: Temurin JDK 25.0.1, ‏Gradle 9.8.0 ‏--offline. עקיפות מקומיות בלבד (local_workarounds.diff): הוסרו יעדי Android, ונוסף stub ל-@Stable, כי dl.google.com חסום.
קבצים: patches/0001-0003 (‏git am על efb9ef23; ענף מקומי uniform-titles-3209-v2 @ ed1be2eb), ‏renames_status.tsv, ‏validate_ours.log / validate_main.log.
