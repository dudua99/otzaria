<!-- NOT READY: scout #8380, no code change. See VERDICT.md -->
סקאוט ל-#8380 (החיפוש החכם "לא חיפש"). לא נמצא כשל שקט ב-dev 68c5cad04: בכל מצב שבו החיפוש החכם לא יכול לרוץ (אין נתונים, מצב לא מקוון, כשל מנוע, אינדקס חסר) המשתמש רואה הודעה ברורה. מילון החיפוש המקורב (lexical.db), שההתקנה שלו נכשלה אצל המדווח, אינו בשימוש של החיפוש החכם.
כדי להמשיך צריך את נתוני הדיווח (sym.txt/errors.txt). ייתכן שזו כפילות של #8206.

## בדיקות
- scratch בדיאלוג (needsDownload, failed/offline): 2/2 עברו על dev
- test/semantic_search/{semantic_search_dialog,semantic_results_bloc,semantic_results_screen,semantic_search_tab}_test.dart: 202 עברו, 0 נכשלו
<!-- SUITE -->
