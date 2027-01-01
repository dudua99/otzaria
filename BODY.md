## צילומים מהאפליקציה

האפליקציה האמיתית: בנייה של Linux תחת Xvfb, ממשק בעברית, ערכה בהירה, ספרייה v44. חלון 1280x800, DPR 1.0, גופן Noto Sans Hebrew. הדיאלוג כולו בתמונה.
לפני = dev ‏672cd162e. אחרי = 9 הקומיטים של הענף (aa70ad07f..e25f43b7c) ב-cherry-pick נקי מעל אותו dev. כל דיאלוג נפתח דרך אותה פונקציה שהאפליקציה קוראת לה (`showCrashPromptOnNavigator`, `showTikkunExportDialog`, `showBooksListDialog` ועוד), ולא בלחיצות בתפריטים. גודל הטקסט נקבע כהגדרת גודל הטקסט של המערכת.
גודל הטקסט: 1.0 במקום שבו dev נשבר בגודל הזה, ובשאר המקומות 1.3.

### הודעת הקריסה (crash_prompt_dialog), גודל טקסט 1.3
ב-1.0 התוויות נכנסות גם ב-dev. ב-1.3, ב-dev "תמיד לשלוח אוטומטית" נחתכת. בענף הבורר עובר לשתי שורות, והתווית מוצגת במלואה.

| לפני (dev) | אחרי (הענף) |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/before_crash_x1.3.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/after_crash_x1.3.png) |

### קישור בהערה אישית (personal_note_link_dialog), גודל טקסט 1.3
ב-Linux התוויות נכנסות ב-dev בשני הגדלים. הענף לא משנה דבר: התמונות זהות בייט לבייט.

| לפני (dev) | אחרי (הענף) |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/before_notelink_x1.3.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/after_notelink_x1.3.png) |

### ייצוא תיקון קוראים (tikkun_export_dialog), גודל טקסט 1.0, בשתי האפשרויות של עימוד
ב-dev התוויות "העמוד הנוכחי", "טווח עמודים" ו"טווח פסוקים" נחתכות בבורר ההיקף. בענף הבורר עובר לשתי שורות, וכל התוויות שלמות. בורר העימוד ובורר הטורים נראים אותו דבר.

| | לפני (dev) | אחרי (הענף) |
|---|---|---|
| עמודים מקוריים | ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/before_tikkun_pages_x1.0.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/after_tikkun_pages_x1.0.png) |
| זרימה רציפה | ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/before_tikkun_flow_x1.0.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/after_tikkun_flow_x1.0.png) |

### רשימת הספרים (books_list_dialog), גודל טקסט 1.3
ב-Linux התוויות נכנסות ב-dev בשני הגדלים. לפי המדידה, התוויות והבורר זהים בשני הצדדים.

| לפני (dev) | אחרי (הענף) |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/before_bookslist_x1.3.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/after_bookslist_x1.3.png) |

### עורך תיקון טקסט (text_correction_editor), גודל טקסט 1.3
ב-Linux התוויות נכנסות ב-dev בשני הגדלים. הענף לא משנה דבר: התמונות זהות בייט לבייט.

| לפני (dev) | אחרי (הענף) |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/before_correction_x1.3.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/c987032a92866f6f813cf4027b41532a9fdb7009/after_correction_x1.3.png) |

כל הצילומים, גם בגודל השני: https://github.com/dudua99/otzaria/tree/qa-shots/real8590
