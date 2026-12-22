## #7845: החיפוש החכם הישן לא נמחק. בדיקה, בלי שינוי קוד

המדווח כתב שהנתונים הישנים (כמעט 4GB) נשארו ב-`C:\ProgramData\Otzaria\vectors\semantic`, אחרי עדכון מ-43 ל-44 בכלי העדכון האופליין.

### היכן האפליקציה שומרת את החיפוש החכם (upstream/dev f4a5074dc)

- `lib/semantic_search/models/semantic_paths.dart`: `vectorsDirectory` הוא `<root>\vectors`, כש-`<root>` הוא ההורה של תיקיית הספרייה. הנתיב הזה לא השתנה מאז הוא נוסף ב-93fe4ff215. זו התיקייה שנמסרת למנוע בכל הקריאות (התקנה, פתיחה, איחוד, פינוי).
- המנוע (otzaria_search_engine 7.6.2, API_DOCUMENTATION: "`vectorsDir` — the vector set, `<root>/vectors`") שומר את הסט ישירות בתיקייה הזו: מצביעים `CURRENT`/`PREVIOUS`, תיקיות דור, `segments`, `staging`, `incoming`. **אין בסט תת-תיקייה בשם `semantic`.**
- מסייע ההורדה והמתקינים כותבים רק ל-`<root>\semantic-import` (`installer/otzaria.iss` `GetSemanticImportDir`, `installer/otzaria_full.iss`). `SemanticStagedImport` מאמץ משם קבצים לסט.
- `git log -S`/`-G` על `vectors` ו-`semantic` בכל `lib`: אין ולא היה קוד שיוצר `vectors\semantic`.

**מסקנה:** `vectors\semantic` לא נוצרה על ידי האפליקציה, המנוע או המתקינים שבמאגר הזה. כנראה כלי העדכון האופליין (מאגר נפרד) כתב אותה. האפליקציה לא קוראת אותה, ואסור לה למחוק תיקייה שאינה בבעלותה.

### הגרסה הקודמת של הסט שבבעלות האפליקציה

אחרי התקנת base חדש, המנוע משאיר את הדור הקודם (`PREVIOUS`) כגיבוי. מאז bae402b4e (9.12, #2467) האפליקציה מפנה אותו (`_compactIfNeeded` → `retirePreviousGeneration`) אחרי שסשן חיפוש חכם נפתח על הדור החדש. גרסת המנוע בדוח (7.6.1) הוצמדה ב-32f2e7431 (11.12), כך שבנייה של המדווח כבר כוללת את הפינוי.

### הקשר ל-#7318 (המדווח שאל)

לא קשור. האפליקציה פותחת רק את הסט שב-`<root>\vectors`. "The application never builds the library's vectors": הוקטורים נבנים במכונת הבנייה ולא כוללים ספרים אישיים. תיקייה שהאפליקציה לא קוראת לא יכולה להחזיר תוצאות. #7318 מטופל ב-Otzaria/otzaria_search_engine#123.

### מה חסר כדי להחליט

רשימת התוכן של `C:\ProgramData\Otzaria\vectors`: שמות ברמה הראשונה, ומה יש בתוך `vectors\semantic`.
- אם יש בתוכה `CURRENT` ותיקיות דור, זה סט שכלי האופליין התקין במקום שהאפליקציה לא קוראת. התיקון שייך לכלי: לכתוב ל-`<root>\vectors` עצמה, או להניח את הקבצים ב-`<root>\semantic-import` ולתת לאפליקציה לאמץ אותם.
- אם זו שארית של גרסה ישנה של הכלי, אפשר למחוק אותה ידנית.

Refs #7845
