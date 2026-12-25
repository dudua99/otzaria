READY
צילומים אמיתיים מהאפליקציה עבור #8225 נוספו ל-BODY. ה-BODY הוא ה-BODY של prbody/8225-qa, ובמקום ההערה REAL SHOTS NEEDED באו התמונות.
ענף התיקון לא השתנה: fix/pdf-outline-collapse-all-8225 @ 24528d607. כותרת ה-PR: תיקון issue #8225 — "כווץ הכל" / "הרחב הכל" בניווט של ספר PDF. Fixes #8225.
התמונות: qa-shots/8225-real @ 6b5fc8c83 (הקישורים קבועים ל-sha).
סביבה: build של Linux (Ubuntu 24.04, בלי chroot), Flutter 3.50.1, Xvfb ו-openbox, ממשק בעברית, ספרייה v44 (seforim.db בלבד, בלי אינדקס), חלון 1280x800, DPR 1.
לפני = upstream/dev 8e3de824c. אחרי = שני ה-commits של הענף ב-cherry-pick על אותו dev (5978aae2f, מקומי, לא נדחף).
PDF: בספרייה שבסביבה אין PDF (ש"ס PDF לא זמין כאן), ולכן נוצר PDF בדיקה משלי עם תוכן עניינים מקונן בשלוש רמות (3x3x2, 18 עמודים; הסקריפט ב-prbody/8225-shots).
המצבים נקראו מעץ הווידג'טים בכל צילום:
- לפני: אין NavTreeCollapseAllButton בכותרת העץ (0).
- אחרי: כפתור אחד, isCollapsed=false (ברירת המחדל: שורשים ושרשרת הילד הראשון פתוחים). ריחוף אמיתי (xdotool): tooltip "כווץ הכל".
- אחרי לחיצה אמיתית: גלויים רק 3 השורשים, isCollapsed=true, ה-tooltip "הרחב הכל".
- אחרי לחיצה נוספת: כל הרמות פתוחות (משנה א/ב תחת כל פרק), isCollapsed=false.
בכל הצילומים: ממשק בעברית, אין טקסט "אינדוקס", אין מחווני התקדמות, אין snackbar, אין דיאלוג. אין שורות FLUTTER ERROR.
פרטים מלאים: prbody/8225-shots (REPORT.md, קובץ הבדיקה וסקריפט ה-PDF).
