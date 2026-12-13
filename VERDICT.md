READY
SWEEP 13.12, ‏#7060 (הצעה). Nathaniel-260 (עיצוב) אישר ב-13.12 08:37Z פריט צמוד לראש התפריט, בעיצוב שונה, עם פס הפרדה. מימשתי את ההתנהגות המינימלית שעליה הסכימו, בלי הגדרה חדשה.
ענף: feat/find-ref-open-all-commentators-7060 @ ccb285e1ce (3 קומיטים על upstream/dev 6f0668b34c: בדיקה נכשלת, תיקון, התאמת בדיקה קיימת).
כותרת PR: תיקון issue #7060 — באיתור, פתיחת כרטיסיית מפרשים עם כל המפרשים מתפריט המפרשים
בדיקות: בענף 261/261, בבסיס 260/260 (5 קבצים שמשתמשים ב-FindRefDialog). analyze ו-format נקיים, ui_lint זהה לבסיס.
צילומים אמיתיים (Linux, v41): qa-shots/7060-real @ b330df2273. כל ה-URL מחזירים 200.
 https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7060-real/menu_before_after.png
 https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7060-real/after_commentators_tab.png
 https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7060-real/before_commentators_menu.png ו-after_commentators_menu.png
לוג האפליקציה, לפני: 21 פריטים, 0 מפרידים, ופריט ראשון "מאירי על קידושין". אחרי: 22 פריטים, מפריד 1, ופריט ראשון "פתח כרטיסיית מפרשים". לחיצה פתחה CommentatorsTab "מפרשים | קידושין" ב-startIndex=529, עם selected=null.
התנגשויות: merge-tree מול 49 ה-PRים הפתוחים בלי התנגשות חדשה. אף PR פתוח לא נוגע ב-find_ref_dialog.dart.
החלטות פתוחות: הנוסח ("פתח כרטיסיית מפרשים" הקיים, או "כל המפרשים") והאייקון, אם Nathaniel ירצה אחרת.
