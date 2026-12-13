READY
יש צילומים מהאפליקציה האמיתית ל-7150s13 (Linux, ‏Xvfb, ספריית v41, חלון 1280x800, ממשק בעברית). אין שינוי קוד ואין PR.
ענף התיקון: fix/pdf-commentators-button-disabled-7150 @ 0319b9f5b, בלי שינוי. אין prbody/7150s13-qa.
לפני: upstream/dev 6f0668b34. אחרי: 3f3c8e5c9 ו-0319b9f5b בעזרת cherry-pick על אותו בסיס (מקומי, לא נדחף).
תרחיש: PDF של עמוד אחד, "ספר אישי", בלי ספר מלווה (companion=null), ולצידו קובץ ביקורת "ברכות" (companion=ברכות). שניהם נפתחו כ-PdfBookTab. לחיצה ימנית אמיתית על העמוד פותחת את תפריט ההקשר, ואחרי Esc מצולם הסרגל.
הלוג (מתפריט העמוד ומ-ResponsiveActionBar):
- לפני, אישי: "מפרשים" פעיל, והכפתור "פתח כרטיסיית מפרשים" enabled=true.
- אחרי, אישי: "מפרשים (disabled)", והכפתור enabled=false.
- ביקורת "ברכות", לפני ואחרי: "מפרשים" ו"קישורים" פעילים, והכפתור enabled=true.
בשום צילום לא מופיע טקסט "אינדוקס".
הצילומים בענף qa-shots/7150-real ‏(20aa38584), ‏raw 200:
https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7150-real/compare_personal_menu.png
https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7150-real/compare_personal_toolbar.png
https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7150-real/compare_control_berakhot_menu.png
https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7150-real/compare_control_berakhot_toolbar.png
ב-compare: לפני משמאל, אחרי מימין. גם 8 הצילומים הבודדים בענף.
הערה: ה-PDF האישי נפתח ישירות כ-PdfBookTab ולא מתיקייה אישית שנסרקה. זה אותו מסך ואותו מסלול getCompanionBook. הדוח ב-prbody/7150s-shots.
BODY = ה-BODY של 7150s13, והשורה REAL SHOTS NEEDED הוחלפה בחלק "לפני / אחרי".
