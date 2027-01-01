<!-- סעיף 1: לגוף ה-PR של fix/old-vectors-text-0101 (במקום ההערה REAL SHOTS NEEDED) -->
## צילומים מהאפליקציה
Linux build (debug) על Xvfb, ספרייה v44-20261218123905, חלון 1400x900. בתיקיית vectors יש סט אמיתי קטן בפורמט הקודם (OXV), שהמנוע מזהה כ-`oxv` (`SemanticEngine.vectorsFormat`). לפני: dev d568bacbf. אחרי: הענף cee440ad6.

| מסך | לפני | אחרי | זה לצד זה |
|---|---|---|---|
| הגדרות, כרטיס "נתוני חיפוש חכם" (עברית) | [before](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/before_settings_he.png) | [after](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/after_settings_he.png) | [pair](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/pair_settings_he.png) |
| פאנל החיפוש החכם (עברית) | [before](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/before_panel_he.png) | [after](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/after_panel_he.png) | [pair](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/pair_panel_he.png) |
| הגדרות, כרטיס "Smart Search Data" (אנגלית) | [before](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/before_settings_en.png) | [after](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/after_settings_en.png) | [pair](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/pair_settings_en.png) |
| פאנל החיפוש החכם (אנגלית) | [before](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/before_panel_en.png) | [after](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/after_panel_en.png) | [pair](https://github.com/dudua99/otzaria/blob/qa-shots/oldvectors0101-real/pair_panel_en.png) |

מה נראה באפליקציה הרצה:
- לפני: בכרטיס "הנתונים עוד לא הורדו" / "The data has not been downloaded yet", ובפאנל "כדי להשתמש בחיפוש חכם יש להוריד תחילה את הנתונים שלו (כ-3GB)." / "To use Smart Search, first download its data (about 3GB).".
- אחרי: בשני המקומות "נתוני חיפוש חכם הם של גרסה קודמת של התוכנה. יש להוריד אותם מחדש כדי להשתמש בו." / "The Smart Search data is from an earlier version of the app. Download it again to use Smart Search.". הכפתור "הורד" נשאר.

<!-- סעיף 2: לגוף #8740 (fix/english-texts-0101c, ארבעת הטקסטים של enrest0101) -->
## צילומים מהאפליקציה: ארבעת הטקסטים החדשים
Linux build (debug) על Xvfb, ספרייה v44-20261218123905, חלון 1400x900, הממשק באנגלית, "הגדרות לכל ספר" פעיל. הספר: בראשית. לפני: dev d568bacbf. אחרי: ארבעת הקומיטים של #8740 (58a89a1d6 ad192263e b6c593ad0 60bc48b3b) ב-cherry-pick נקי על אותו dev.

| מסך | לפני | אחרי | זה לצד זה |
|---|---|---|---|
| פאנל תצוגת הטקסט | [before](https://github.com/dudua99/otzaria/blob/qa-shots/enrest0101-real/before_display_en.png) | [after](https://github.com/dudua99/otzaria/blob/qa-shots/enrest0101-real/after_display_en.png) | [pair](https://github.com/dudua99/otzaria/blob/qa-shots/enrest0101-real/pair_display_en.png) |
| הגדרות תצוגת טורים, "This Sefer" | [before](https://github.com/dudua99/otzaria/blob/qa-shots/enrest0101-real/before_columns_book_en.png) | [after](https://github.com/dudua99/otzaria/blob/qa-shots/enrest0101-real/after_columns_book_en.png) | [pair](https://github.com/dudua99/otzaria/blob/qa-shots/enrest0101-real/pair_columns_book_en.png) |
| הגדרות תצוגת טורים, "Workspace Sefer" | [before](https://github.com/dudua99/otzaria/blob/qa-shots/enrest0101-real/before_columns_workspace_en.png) | [after](https://github.com/dudua99/otzaria/blob/qa-shots/enrest0101-real/after_columns_workspace_en.png) | [pair](https://github.com/dudua99/otzaria/blob/qa-shots/enrest0101-real/pair_columns_workspace_en.png) |

מה נראה באפליקציה הרצה:
- פאנל התצוגה: לפני "תצוגה רגילה" ו-"השינויים נשמרים לספר זה" בעברית. אחרי "Regular View" ו-"Changes are saved for this sefer".
- תצוגת טורים: לפני 'המפרשים והטורים המוסתרים יחולו על "בראשית" בכל שולחנות העבודה' / '...בשולחן העבודה הנוכחי בלבד'. אחרי 'The hidden commentaries and columns will apply to "בראשית" in every workspace' / '... in the current workspace only'.
