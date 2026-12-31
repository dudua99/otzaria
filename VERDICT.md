READY
a11y31s: צילומים אמיתיים לענף 3 של a11y31. אין שינוי קוד, לא נדחף דבר לענף התיקון.
ענף: fix/search-siblings-expanded-a11y31 @ 37de6f392 (ישר על dev aa70ad07f; merge-tree מול dev הנוכחי aa70ad07f נקי).
כותרת PR (ללא שינוי): תיקון נגישות: המונה של תוצאות מאוחדות מכריז שהוא כפתור ואם הוא פתוח (a11y31)
צילומים: qa-shots/a11y31-real @ 0d564828d: before/after_collapsed, before/after_expanded (1280x860), compare_* (2560x860, משמאל לפני), zoom_* (הגדלה פי 3 של המונה הראשון).
BODY.md = סעיף 3 של prbody/a11y31-qa בלבד (בלי הפניות ל-TABLE.tsv / MANUAL.md) + הבדיקות שלו + הצילומים. ההערה REAL SHOTS NEEDED הוסרה.
כיוון החץ נבדק מעץ הווידג'טים: לפני chevron_down_16 (סגור) / chevron_up_16 (פתוח); אחרי chevron_down_24 בגודל 16 עם סיבוב 0.0 (סגור) / 0.5 (פתוח) = למטה/למעלה כמו קודם.
עץ הנגישות של האפליקציה הרצה: לפני button=false hasExpandedState=false בשני המצבים; אחרי button=true expanded=false/true.
ההבדל בפיקסלים בין לפני לאחרי: רק עמודת החץ (x 747-759), 104 פיקסלים במצב סגור ו-120 בפתוח.
סביבה: Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + ספריות lunar לפי SHOTS.md, Xvfb + openbox, LANG=he_IL.UTF-8, סרגל הניווט בעברית, ספרייה v44-20261218123905 (sha256 של שני החלקים נבדק), אינדקס שהאפליקציה בנתה (8372 ספרים, IndexingComplete). בכל צילום indexing={} progress=0 dialogs=0 snackbars=0.
ריצות: BEFORE רץ פעמיים (הראשונה: "רבי יוחנן" בלי כרטיס מאוחד בראש הרשימה, לא צולם); AFTER פעם אחת. אף תמונה לא נפתחה. אין שורות FLUTTER ERROR.
