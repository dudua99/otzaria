# Journey A — מגמרא (בבלי) אל ההלכה שנגזרת מהסוגיה

Read `UX_RULES.md` first. Your id: **A**. `UX_TOUR=skip` (a friend installed it and closed the welcome tour).

## Who you are
ר' יעקב, 45, לומד דף יומי ומעמיק בכולל. 15 שנה עבד עם תקליטור בר-אילן, משתמש בעכבר, מקליד עברית לאט, לא מכיר
קיצורי מקשים. אוצריא חדשה לו לגמרי. הוא רוצה ללמוד סוגיה עם רש"י ותוספות, ולהגיע ממנה להלכה למעשה בשו"ע.

## Goals (in this order; each = one or more steps in steps.jsonl)
- **A01** לפתוח את מסכת ברכות, דף ב עמוד א, מתחילת המשנה ("מאימתי קורין את שמע בערבין"). Start from what he sees
  (most beginners go to "ספרייה"). Then, as a second step, find and try any other way he notices (e.g. "איתור") and
  count it too.
- **A02** לקרוא: להגדיל את הכתב, להבין איפה הוא נמצא בדף (דף/עמוד), לעבור לעמוד הבא ולחזור.
- **A03** לראות את רש"י על המילים "מאימתי קורין".
- **A04** להוסיף תוספות; לעבור מרש"י לתוספות וחזרה; להוריד מפרש.
- **A05** לנסות **כל** צורת הצגה של המפרשים שהוא מוצא (למשל: בצד, מתחת לשורה, בטורים, "צורת הדף", מהדורה מודפסת
  PDF). For each: how he found the switch (actions, help level), whether it is clear which comment belongs to which
  line, how he gets back. One shot per mode.
- **A06** קישורים: למצוא מה עוד קשור לשורה (מסורת הש"ס, עין משפט נר מצוה, ירושלמי, רי"ף, רא"ש) — through whatever
  panel/menu he finds.
- **A07** מהסוגיה להלכה: through עין משפט / נר מצוה (or whatever the app offers) reach רמב"ם הלכות קריאת שמע פרק א,
  שולחן ערוך אורח חיים סימן רלה, הטור באותו סימן, ומשנה ברורה על הסימן. Count every hop. Note: does it open in a new
  tab, next to the Gemara, or instead of it? Does it land on the exact halacha/se'if?
- **A08** ללמוד גמרא ושו"ע יחד: להציג את שני הספרים זה לצד זה (if he finds a way).
- **A09** לחזור בדיוק לשורה בגמרא שממנה יצא (back / tabs / history — whatever he finds).
- **A10** העתקה — for each, `ux clip` and record the real clipboard:
  1. שורת גמרא רגילה (בחירת טקסט + העתקה, בעכבר ובמקלדת).
  2. עם המקור (שם הספר/דף) — if he finds such an option.
  3. בלי ניקוד (if the text has nikud) / בלי טעמים.
  4. רש"י על השורה, מתוך חלונית המפרשים.
  5. כל אפשרות נוספת בתפריט ההעתקה ("העתק כ…" או דומה) — try each one.
  6. קטע משולחן ערוך בלי אותיות הציון של המפרשים.
- **A11** כלים של לומד: סימנייה על המקום; הערה אישית על שורה; חיפוש מילה בתוך המסכת (למשל "ערבית"); פירוש של מילה
  בארמית (מילון); הדף היומי של היום; היסטוריה; להגיע לחלון ההדפסה (לא להדפיס).
- **A12** לסגור את התוכנה ולפתוח שוב (`ux quit`, restart the flutter test without changing data): האם חוזר
  לאותו מקום, עם אותם מפרשים?

## Defaults to try (UX_RULES §4)
מפרשים פתוחים כברירת מחדל בפתיחת ספר; צורת הדף כברירת מחדל לגמרא (or not); רוחב הטקסט; גודל הכתב; תצוגה מקדימה
בספרייה כבויה. For each: how many actions to find the setting as a beginner, and the before/after of the step it
affects.
