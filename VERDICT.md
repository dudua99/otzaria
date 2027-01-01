READY
ענף refactor/func41 @ a789479284 (על dev 1c6c0fe91), שלושה commits, מתודה אחת בכל commit:
- 39b5639f14 PluginFileServer._handleRequest: 117 → 49 (_setCorsHeaders, _serveGrantedFile)
- f19e19b409 DeclarativeToolbarTemplateCompiler._compile: 146 → 95 (_registerBaseItem, _compileBinding, _readOpenPlugin)
- a789479284 PluginSearchDialogItem.fromPayload: 152 → 99 (_rejectUnknownFields, _optionalBool, _optionalText, _parseWhen)
אלה שלוש המועמדות מה-TABLE של func40. כל המתודות החדשות פרטיות, ואין שינוי בסדר הפעולות או בהודעות השגיאה.
בדיקות (test/plugins ועוד 16 קבצים): בענף +5539 ~17 -1, ב-dev +5539 ~17 -1. הכישלון היחיד זהה בשניהם, בדיקה שנכשלת רק כ-root.
analyze: רק השגיאה שקיימת גם ב-dev (DafBookLayout.pairs). format נקי, ui_lint: 0 חדשות.
merge-tree מול 68 PR פתוחים, round-0101 ו-perf/round-0101: אין התנגשות חדשה.
אין שינוי במסך, ולכן אין צילומים.
כותרת PR מוצעת: ארגון קוד: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות (func41)
הערה לסבב הבא: TABLE.tsv של func40 כבר לא מציע מועמדות שאינן עץ וידג'טים (SnippetBuilder._annotateRanges סוגר על חמישה משתנים; השאר עצים).
