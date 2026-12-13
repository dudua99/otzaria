READY
יש צילומים מהאפליקציה האמיתית ל-7117s13 (Linux, ‏Xvfb, ספריית v41, חלון 1280x800, ממשק בעברית). אין שינוי קוד ואין PR.
ענף התיקון: fix/scope-menu-rows-stay-7117 @ c4e997ab9, בלי שינוי. אין prbody/7117s13-qa ולא נוספו קומיטים.
לפני: upstream/dev 6f0668b34. אחרי: הקומיטים 975df7310 ו-c4e997ab9 בעזרת cherry-pick על אותו בסיס (מקומי, לא נדחף).
הלוג של עץ הווידג'טים מוכיח את המצב בכל צילום:
- לפני, תפריט פתוח: אין "נקה הכל". "כל הספרים" ב-298, "חז"ל" ב-415.
- לפני, אחרי סימון "חז"ל": "נקה הכל" נוספה ב-298, "כל הספרים" ירד ל-342 ו"חז"ל" ל-459. כלומר הקפיצה של 44px.
- אחרי, תפריט פתוח: "נקה הכל" ב-298 ומושבתת (enabled=false). "חז"ל" ב-459.
- אחרי, מסומן: "חז"ל" נשאר ב-459, ו"נקה הכל" פעילה.
בשום צילום לא מופיע טקסט "אינדוקס".
הצילומים בענף qa-shots/7117-real ‏(515eb2dcf), ‏raw 200:
https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7117-real/compare_scope_menu_open.png
https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7117-real/compare_scope_menu_checked.png
ב-compare: לפני משמאל, אחרי מימין, 2560x800. גם 4 הצילומים הבודדים (1280x800) בענף.
BODY = ה-BODY של 7117s13, והשורה REAL SHOTS NEEDED הוחלפה בחלק "לפני / אחרי". הדוח המלא ב-prbody/7117s-shots (REPORT.md).
