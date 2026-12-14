READY
QA בלתי תלוי (notes/testaudit.md סעיף 4) של test/audit-find-ref-ta6-1 @ 2e84c12063127f6f713d5a025c8eb102bcf0130e — לא נדחפו קומיטים.
כותרת PR: בדיקות find_ref: חיזוק בדיקה חלשה (2) (נושא הקומיט; ב-BODY של היצרן: "חיזוק שתי בדיקות שעוברות גם על תוצאה ריקה").
אין שורות REMOVE. שתי שורות FIX-WEAK — המוטציה שוחזרה: findRefs מחזיר [] עבור "ישעיהו לב" ו-"טור שט ג". הקובץ הישן: שתי הבדיקות עוברות (נכשלת רק בדיקה אחרת שמשתמשת ב-"טור שט ג"). הקובץ החדש: שתיהן נכשלות ("רכיב יחיד ("ישעיהו לב") נשאר ברמת TOC", "מסד בלי מפתחות חלקיים נשאר ברמת ה-TOC").
"מי משתמש היום": FindRefBloc (lib/find_ref/bloc/find_ref_bloc.dart:202) → FindRefRepository.findRefs — נכון.
רק test/ השתנה (קובץ אחד, +2 שורות); הקובץ לא ברשימת testaudit-openprs.txt; שמות הבדיקות ותגיות ה-issue לא שונו.
test/find_ref בענף (flutter 3.50.1, -j 1): 1242 עברו / 6 דולגו / 0 נכשלו — תואם לדיווח. מספר הבדיקות לא השתנה.
dart analyze + dart format --set-exit-if-changed: נקי. merge-tree מול upstream/dev 46dd7454f: נקי.
אין החלטות פתוחות. אין צורך בבדיקה ויזואלית.
