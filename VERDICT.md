READY
ענף refactor/func44 @ 9bd3c5dee (בסיס 24821bcca = refactor/func43 @ 5b32e57c7 ועליו מיזוג של refactor/split40 @ af454e4d2, לפי jan01: split-round-0101 + split39 + func42 + func43 + split40). שלושה commits, מתודה אחת בכל commit:
- fd09d337c NotificationService.requestPermissions: ‏141 → 19 (_requestAndroidPermissions, _requestApplePermissions)
- b0cbf2615 _readPage (חיפוש ההערות האישיות, SQL): ‏163 → 85 (_addTextClauses, _encodedBookFilter, _addOptionClauses, _readHits)
- 9bd3c5dee _CategoryQueryResolver._facetsForName: ‏174 → 134 (_exactTitleMatches, _fuzzyMatches)
העברה בלבד, באותו סדר, אותן תוצאות ואותן הודעות. כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם.
בחירה: המתודות הארוכות ביותר (ספירה ב-analyzer, בלי עצי ווידג'טים) בקבצים שאף אחד מ-78 ה-PR הפתוחים לא נוגע בהם, וגם לא הערימה ולא ענפי refactor/perf שלנו מאז 27.12. שלושתן נדחו בסבבים קודמים רק כי speed39 / speed41 עבדו אז על אותו תחום, או "לסבב הבא". כל שלושת הקבצים קצרים מ-800 שורות, ולכן לא של split41 (עובד עכשיו).
split_check (בסיס מול ראש): NAMES 21 → 25, gone [], new רק ארבעת השמות הפרטיים ברמת הקובץ. MISSING code 4, כולן צורה אחרת של אותה שורה: "String? encodedBooks" / "encodedBooks = jsonEncode(keys)" (עכשיו return), "return (titles: exact, ...)" (עכשיו בקורא), "return withAuthor(fuzzyMatches)" (עכשיו withAuthor(_fuzzyMatches(...))).
בדיקות: 111 קבצים קשורים (כל מי שמייבא את שלושת הקבצים, וכל test/tools/calendar/services ו-test/personal_notes), ‎-j 4: ענף +1587 ~12 ‎-0; בסיס +1587 ~12 ‎-0.
flutter analyze על כל הפרויקט: נקי. dart format על שלושת הקבצים: נקי. ui_lint --check: 0 חדשות, baseline לא השתנה. pubspec.lock לא השתנה.
התנגשויות: merge-tree מול 78 ה-PR הפתוחים: אותה תוצאה בבסיס ובראש, אין התנגשות חדשה.
לא נגעתי: buildSelectedTextCopy, buildDafPrintPdf (הסיבות ב-TABLE.tsv).
אין שינוי חזותי ואין הגדרה חדשה. אין צורך בצילומים.
