NOT READY
NEEDS REPORT: report 2237a661 — sym.txt/errors.txt around the time of the report: lines "[SemanticResults] source:" / "[SemanticResults] fetch" / "חיפוש חכם: החלק הסמנטי נכשל" and the SemanticAvailability phase (needsDownload / failed+kind) at that moment; whether a smart-search tab was opened at all (diagnostics show the settings screen, no smart tab).

סקאוט #8380 (קריאה בלבד, בלי שינוי קוד). dev = 68c5cad04.
דימיתי את מצב המדווח (מצב לא מקוון, אין וקטורים, lexical.db לא הותקן, אינדקס בבנייה). בכל מסלול המשתמש רואה הודעה ברורה. לא מצאתי כשל שקט:
1. הדיאלוג, בלי נתוני חכם (needsDownload): כרטיס מצב "כדי להשתמש בחיפוש חכם יש להוריד תחילה את הנתונים שלו (כ-3GB)", שדה השאילתה לא מוצג, וכפתור "חפש" מושבת. גם Enter לא יכול להריץ חיפוש, כי אין שדה.
2. הורדה במצב לא מקוון (failed/offline): ההודעה "מצב לא מקוון פעיל... יש לכבות את המצב הלא מקוון...". הניסוח שבלבל משתמשים תוקן ב-#8167 (2e63a54ad2, 27.12), אחרי הבנייה של המדווח.
3. כרטיסיית התוצאות (SemanticResultsBloc._onSubmitted / _fetch): אין מקור → "החיפוש אינו זמין כרגע / נתוני חיפוש חכם עוד לא הותקנו". כשל מנוע → "החיפוש נכשל" עם הודעה לכל סוג. רק החלק הסמנטי נכשל → semanticPartFailed, או באנר onlyLexicalShown. כרטיסייה ששוחזרה → "החיפוש לא הורץ מחדש" עם כפתור.
4. lexical.db (מילון החיפוש המקורב, ההודעה בצילום) אינו בשימוש של החיפוש החכם בכלל, רק של המצב "מקורב". לכן ההודעה בצילום לא מסבירה את התלונה (כמו שה-triage אמר).
5. אינדקס חסר או שהאיפוס שלו נכשל: snack "searchIndexMissing" וכפתור מושבת עם tooltip.
אימות אמיתי: בדיקת scratch (לא נדחפה) בדיאלוג, needsDownload ו-failed/offline: 2/2 עברו על dev. הסוויטות semantic_search_dialog, semantic_results_bloc, semantic_results_screen, semantic_search_tab: 202 עברו, 0 נכשלו.
התיאור "לא חיפש" בלי שלבים, והמסך הפעיל היה הגדרות. לפי NO GUESSING לא הסקתי סיבה. ייתכן שזה כפילות של #8206 (queryFailed באותה גרסה), אבל רק ב-sym.txt של הדיווח אפשר לבדוק את זה.
אין ענף ואין קומיט. אין שינוי חזותי.
