READY
צילומים אמיתיים בממשק אנגלי ל-issue #8373. אין שינוי בקוד ואין push לענף.
ענף: fix/english-save-for-later-8373 @ 5a886b3e1 (בלי שינוי). כותרת PR: תיקון issue #8373 — בממשק אנגלי "שמור בתור" נקרא Save for later
צילומים: qa-shots/8373-real @ 0533cb999. Linux, Xvfb, ספרייה v41, 1280x800, שפת האפליקציה אנגלית (סרגל הניווט באנגלית בכל צילום). לפני = 68c5cad04 (upstream/dev, הבסיס של הענף), אחרי = 5a886b3e1.
שלושת המצבים מתגובת REAL SHOTS של prbody/8373-qa, מהיומן של עץ הווידג׳טים (REPORT.md):
- טופס דיווח על התוכנה, מחובר: הכפתור app-report-queue לפני "Queue report", אחרי "Save for later".
- אותו טופס, מצב מנותק: הכפתור הראשי app-report-send לפני "Queue report", אחרי "Save for later".
- דיווח טעות בספר (6037, מקור ToratEmet, יעד אוצריא), מצב מנותק: לפני "Queue for Otzaria", אחרי "Save for later sending to Otzaria". שני הכפתורים האחרים ("Discard draft", "Save draft and leave") לא השתנו.
אין טוסט, התקדמות או דיאלוג נוסף בצילומים.
BODY.md = BODY.md של prbody/8373-qa, ההערה REAL SHOTS NEEDED הוחלפה בסעיף "## צילומים מהאפליקציה" עם תמונות חתוכות (לפני למעלה, אחרי למטה) מוצמדות ל-commit.
הערה: בטופס הדיווח על התוכנה כל הטופס שונה מעט בין הצילומים (הזזות טקסט של תת-פיקסל), ולכן החיתוך הוא של שורת הכפתורים בלבד.
להחלטת המתחזקים: כמו ב-prbody/8373-qa — הניסוח "Save for later sending to {target}".
