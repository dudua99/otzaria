READY
ענף: test/audit-external-catalog-ta13-21 @ c55c73750 (שני קומיטים על upstream/dev a25131627).
כותרת PR: בדיקות external_catalog: הסרת בדיקה כפולה וחיזוק בדיקה חלשה
לשני הקבצים האלה אין אזור ב-testaudit.md, והם לא הופיעו באף ספר רשומות: test/external_catalog/external_catalog_repository_test.dart ו-test/dependencies/super_native_extensions_native_assets_test.dart. T3 בדק אותם, והם נרשמו בספר הרשומות claim/ta13.
1 הוסרה ככפולה של :1655, והמוטציה נתפסת שם. 1 חוזקה, עם מוטציה: הבדיקה הישנה עוברת, והחדשה נכשלת. השאר נשארו בלי שינוי.
external_catalog + dependencies: בבסיס 65/0, בענף 64/0. כיסוי: לא אבדה אף שורה. analyze ו-format נקיים. רק test/ השתנה. הקובץ אינו ברשימת ה-PR-ים הפתוחים.
להחלטת המתאם: שני הקבצים אינם בשום אזור. כדאי להוסיף את test/external_catalog/ ואת test/dependencies/ לטבלת האזורים.
הערות שלא טופלו: :118 'getCurrentDatabaseVersion קורא את db_meta.version' חופפת לבדיקות הכשל, שבודקות גרסה 3 אחרי כשל, אבל זו בדיקת יחידה ישירה ולכן נשארה. :902 רצה רק ב-Windows, עם return במקום skip, כך שב-Linux היא מדווחת כעוברת.
