READY
src8433: בקשת Y-PLONI ב-PR #8433 — המקורות בכרטיס ביוגרפיה מתחת לכפתור קיפול, סגור כברירת מחדל.
ענף: fix/biography-source-fold-src8433 @ 0d9fed546 = שלושת ה-commits של ה-PR (af6107172) ב-rebase על upstream/dev (5e0f7224a, 23d563cde, d34d96909, בלי קונפליקט) + בדיקה d4a2c9dd7 + תיקון 0d9fed546. לא נדחף דבר לענף ה-PR; המתאם מעביר.
כותרת PR: נשארת (תיקון issue #8425 — קישורי המקורות בביוגרפיה מוצגים בשם האתר). Fixes #8425, Fixes #8426.
מימוש: ActionButton.ghost "הצג מקורות"/"הסתר מקורות" + ExpandingChevron (אותו דפוס כמו book_source_banner), בתוך שורת "מקורות" הקיימת. סגור = הקישורים לא נבנים בכלל. מצב לכל כרטיס (_sourcesOpen), לא נשמר; הכרטיסים במסך מקבלים ValueKey לפי id, כך שכרטיס אחר מתחיל סגור. אין הגדרה חדשה, אין צבעים חדשים.
המקום היחיד שמציג את BiographyCard הוא biographies_screen (גם פתיחה מחלון פרטי הספר עוברת דרכו). ההעתקה לא כללה מקורות גם קודם — לא השתנתה. API התוספים לא השתנה.
בדיקות חדשות (נכשלות לפני): סגור כברירת מחדל + פתיחה/סגירה בלחיצה + semantics (isButton, hasExpandedState, isExpanded), Tab מגיע לכפתור ו-Enter/רווח מחליפים, כרטיס שני סגור. עודכנו 3 בדיקות השם של ה-PR ובדיקת biography_card_test (פותחות את הקיפול; נוסף pump אחרי ensureVisible כי הקישור כבר לא נכנס למסך בלי גלילה).
בדיקות, 28 קבצים שמזכירים ביוגרפיות, -j 1: ענף 1,605/7/1; בסיס (ראש ה-PR אחרי rebase) 1,593/7/13. הכשל המשותף plugin_bridge_adapter_test (הרשאות כ-root), לא קשור.
analyze, format, ui_lint --check נקיים. merge-tree מול upstream/dev נקי; מבין 100+ ראשי PR (#8300+) רק #8433 עצמו נוגע בקבצים.
צילומים אמיתיים: qa-shots/src8433-real @ b2aba484a (Linux, Xvfb, v41, ביוגרפיות v0.6.1, 1280x800, בהיר): after_lifshitz_closed, after_lifshitz_open, after_yochanan_open, lifshitz_open_closed (פתוח משמאל). המצב מוכח מה-log ב-REPORT (show/hide/קישורים, מיקום הכפתור 798,621 בחלון; אין toast אינדוקס/progress). אף תמונה לא נפתחה.
בדיקה חזותית מקומית: מומלץ מבט על יישור הכפתור מול התווית "מקורות" (כפתור ghost בעמודת הערך).
