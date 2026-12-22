READY
QA עצמאי של fix/close-disabled-plugin-tabs-7883. ראש הענף: ce3d2aed8 (על upstream/dev f4a5074dc, מיזוג נקי).
כותרת PR: תיקון issue #7883 — השבתת תוסף סוגרת את הכרטיסיות שלו, גם מוצמדות
Fixes #7883
מה נבדק: הסינון לפי savedEnabled נכון. במצב בטוח הרישום מחזיר enabled=false ו-savedEnabled=true, ולכן הכרטיסיות נשמרות. השבתה בזמן מצב בטוח שומרת savedEnabled=false וסוגרת, וזו בחירת המשתמש. הסתרה מהכלים לא סוגרת. השבתה מכל מקום עוברת דרך DisablePluginRequested ‏→ LoadPlugins, והמאזין ב-MainWindowScreen סוגר. שחזור בעלייה וסביבת עבודה אחרת עוברים דרך מאזין TabsBloc.
קומיט QA ‏ce3d2aed8: חלונית של תוסף בתוך CombinedTab לא נסגרה (גם בהסרה). התיקון הפשוט: orphanedPluginToolTabs עובר על leafPanes, ו-closeUninstalledPluginTabs שולח ClosePane לחלונית (האחות נשארת ויורשת הצמדה) ו-RemoveTab לכרטיסייה רגילה. אם שתי החלוניות יתומות, השנייה הופכת לכרטיסייה רגילה, והמאזין של TabsBloc סוגר אותה בסיבוב הבא. נוספו 6 שורות קוד ו-2 בדיקות (אחת עם TabsBloc אמיתי).
כשל על הבסיס: שני קבצי הבדיקה. על dev ‏10 עוברות ו-3 נכשלות. על 937272abf ‏11 עוברות ו-2 נכשלות (שתי בדיקות הפיצול). בענף 13 עוברות, 0 נכשלות.
חבילה קשורה (218 קבצים: test/tools, test/tabs/bloc, כל מי שמייבא open_tool_tab/main_window_screen), ‎-j 1‎: בענף 2622 עוברות, 19 מדולגות, 0 נכשלות. על dev ‏2619 עוברות, 19 מדולגות, 2 נכשלות (הבדיקות החדשות).
analyze, format ו-ui_lint נקיים. אין שינוי ב-pubspec.yaml או ב-pubspec.lock. אין הגדרה חדשה.
התנגשויות: אף PR מ-#7000 ומעלה שלא מוזג לא נוגע ב-open_tool_tab.dart או בקובץ הבדיקה (נבדק מ-refs/pull/*/head, כי api.github.com חסום). המיזוג מול dev נקי.
הצילומים (qa-shots/7883z-real) מראים כרטיסייה רגילה ונשארים נכונים. לטאב מפוצל אין צילום. בדיקה ויזואלית מקומית לא חובה, אבל אפשר: לפצל תוסף ליד ספר ולהשבית אותו.
