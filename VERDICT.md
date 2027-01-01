READY
ענף refactor/func42 @ e65c3d60a6 (בסיס refactor/round-0101 @ d0074bfd3a, על dev 1c6c0fe91), ארבעה commits, מתודה אחת בכל commit:
- 0e7f9164ed DeclarativeProgramCompiler.compile: 138 → 54 (_requiredVersion, _requiredTriggers, _compileCommand, _validatedOutputs)
- eff3e17a07 DeclarativeProgramCompiler._validateCommandArgs: 137 → 84 (_validateMapArgs, _validateResolveBooksArgs)
- 0b94b4d602 SemanticCatalogProfile.parse: 139 → 71 (_supportedQueryPackage, _checkArtifactOrigin, _catalogFile)
- e65c3d60a6 ZipExtractorService.checkAndExtractZipIfNeeded: 124 → 76 (_findZipFiles, _extractZip, _deleteZipIfAllowed)
העברה בלבד, באותו סדר, אותן שגיאות. כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם.
בחירה: המתודות הארוכות ביותר (ספירה ב-analyzer) שאינן עץ וידג'טים, שאינן בקבצים של 71 ה-PR הפתוחים, של round-0101, של func41, של split39 (עובד עכשיו) או של ענפי refactor/perf שלנו מ-10 הימים האחרונים שעוד לא מוזגו, ושאינן בטבלאות func32 עד func41. מועמדות לסבב הבא ב-TABLE.tsv.
split_check: ‏MISSING code 12, כולן מוסברות ב-BODY.md. שמות 8 → 8.
בדיקות קשורות: ענף = round-0101 = ‏+6572 ~30 -2 (אותם שני כישלונות של root בשניהם).
analyze: רק השגיאה שקיימת גם ב-dev (DafBookLayout.pairs). format נקי, ui_lint 0 חדשות.
merge-tree: נקי מול dev. אין התנגשות חדשה מול אף PR פתוח.
אין שינוי במסך, ולכן אין צילומים.
כותרת PR מוצעת: ארגון קוד: ארבע מתודות ארוכות נוספות מחולקות למתודות פרטיות (func42)
