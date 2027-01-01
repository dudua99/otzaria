READY
‏#8725: בשדרוג, Inno משתמש בשפה השמורה מההתקנה הקודמת (UsePreviousLanguage=yes כברירת מחדל). מי שהתקין לפני 0.9.98, כשהייתה רק עברית, שמור כ-hebrew ונשאר כך לתמיד.
הערך השמור אינו בחירה של המשתמש: אין שאלת שפה, והעדכון השקט והמסייע אינם מעבירים /LANG. זה נבדק בקוד: windows_installer_args.dart ו-download_assistant.iss RunInstaller.
ההתנהגות של Inno אומתה במקור (jrsoftware/issrc): Setup.MainFunc.pas קורא GetPreviousLanguage רק כש-UsePreviousLanguage פעיל ואין /LANG. Setup.Install.pas כותב 'Inno Setup: Language'.
התיקון: UsePreviousLanguage=no ב-otzaria.iss וב-otzaria_full.iss. ב-Windows בעברית נשארת עברית, בכל שפה אחרת אנגלית, ו-/LANG= עדיין גובר.
ענף: fix/installer-language-8725 @ 6cbf58809, שני commits מעל dev b4e7207779.
כותרת ה-PR: תיקון issue #8725 — המתקין בוחר שפה לפי Windows גם בשדרוג
בדיקות: הבדיקה החדשה נכשלת על dev (2) ועוברת בענף. test/installer בענף ובבסיס: 452 עברו, 142 דולגו, 3 נכשלו. אלה אותם 3 כשלונות בשניהם, בגלל pwsh חסר.
התנגשויות: מול 64 PR פתוחים אין התנגשות חדשה. #8707 נקי. #6319 מתנגש גם מול dev.
להחלטה: זה הופך החלטה מפורשת של 354bb58e8, שהייתה מגובה בבדיקה. הפירוט ב-BODY תחת "להחלטת המתחזקים".
ויזואלי: אין שינוי בממשק של האפליקציה. מומלץ לבדוק ב-Windows באנגלית: להתקין גרסה ישנה (לפני 0.9.98) ואז לשדרג, והמתקין צריך להיות באנגלית. ב-Windows בעברית הוא צריך להישאר בעברית.
