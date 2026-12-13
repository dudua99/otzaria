READY
<!-- REAL SHOTS NEEDED: עיון 1280, ספרייה 1280, עיון 700, בהיר וכהה, אחרי 14d7e4cf6 → qa-shots/7041-real -->
7041b — שם שולחן העבודה "אפור יותר" לפי Nathaniel-260, על אותו ענף של PR #7041.
ענף: feat/workspace-name-top-bar-7033 @ 14d7e4cf6 (שני קומיטים חדשים, fast-forward, בלי מיזוג dev — merge-tree מול upstream/dev 6f0668b34 נקי).
כותרת ה-PR נשארת: "תיקון issue #7033 — שם שולחן העבודה בסרגל העליון", Refs #7033.
ממצא: השם כבר היה ב-onSurfaceVariant (צבע הטקסט המשני של מערכת העיצוב) — אבל ב-labelLarge (w500), ולכן נראה כמו כותרת כרטיסיה.
השינוי: labelLarge → bodyMedium (אותו גודל 14, משקל רגיל), הצבע onSurfaceVariant נשאר. בלי רקע/מסגרת, בלי צבע חדש, בלי הגדרה.
למה לא אפור יותר: cs.outline מובטח רק 3:1 (גבול רכיב) במטריצת הניגודיות; טקסט 14 צריך 4.5:1. אם Nathaniel רוצה עוד יותר אפור — זו החלטת עיצוב (DD) ולא נעשתה.
בדיקות: חדשה — צבע onSurfaceVariant + משקל רגיל + אותו גודל; נכשלה על a57ae35b2 ועוברת.
custom_title_bar_test.dart: ענף 198/198, a57ae35b2 197/197, upstream/dev 190/190.
7 קבצים שמייבאים את הקובץ + contrast_matrix_test: 280 עברו בענף ו-280 בבסיס.
dart analyze + format נקיים; ui_lint rc=0, אין הפרה בקובץ.
צילומים: לא צולמו מחדש (הסביבה לא מוכנה ל-Linux build עם WPE בריצה זו). ב-BODY נשארו הצילומים של 7033-real2 עם הערה שהם לפני שינוי המשקל + REAL SHOTS NEEDED. מומלץ פריט shots נפרד (7041s) לפני העדכון ב-PR.
