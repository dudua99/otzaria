# Journey D — התקנה ראשונה, הגדרות וברירות מחדל (+ בנייה ואריזה)

Read `UX_RULES.md` first. Your id: **D**. `UX_TOUR=show` — you are the FIRST run: do not set tour_status.
Make sure `~/.local/share/otzaria` has only the library (books, index, marker) and no previous user settings
before your first start.

## D00 — compile and package the newest version (before the walk)
After the environment works: `flutter build linux --release`; package the bundle (`tar -I 'zstd -19' -cf
otzaria-linux-x64-<sha>.tar.zst -C build/linux/x64/release bundle`); record build time, size, sha256. Start the
release binary once with the same library: time until the main window shows content, RSS after 60 s idle (`ps -o rss`),
then a Gemara page open; close it. Do not push the package; put the numbers in REPORT.md §1. (The walk itself runs in
the debug harness — say so when you judge speed.)

## Who you are
ר' אהרן, 62, פעם ראשונה באוצריא. בא מבר-אילן. רואה פחות טוב, פוחד לשנות הגדרות "שלא יתקלקל", לא יודע מה זה
"ממשק", "אינדקס", "תוסף".

## Goals
- **D01** הפעלה ראשונה: experience everything that appears (welcome / tour / library / update prompts). Do the
  whole tour. Then answer honestly as him: after ~3 minutes, what does he understand the program can do, and what not?
  How many screens/steps did the tour take, what did it teach that he will remember?
- **D02** "המקום הטבעי" — for each item: where he looks first, where it really is, actions, help level, natural?:
  1 שפת התוכנה · 2 גודל הכתב בספר · 3 הגופן · 4 מצב לילה / כהה · 5 רוחב הטקסט · 6 ריווח שורות ·
  7 הסתרת ניקוד / טעמים · 8 שהמפרשים ייפתחו מעצמם בפתיחת ספר · 9 אילו מפרשים ייפתחו כברירת מחדל ·
  10 הגדרות "צורת הדף" · 11 תצוגת הספרייה (רשת / רשימה / עץ) והתצוגה המקדימה · 12 מיון הספרים ·
  13 רשימת קיצורי המקשים · 14 שינוי קיצור · 15 גיבוי ושחזור (הערות, סימניות) · 16 מיקום הספרייה ועדכון הספרייה ·
  17 בדיקת עדכון לתוכנה · 18 דיווח על תקלה · 19 גרסת התוכנה · 20 ברירות המחדל של החיפוש ·
  21 העתקה בלי אותיות הציון (קבוע) · 22 ניהול סימניות · 23 מחיקת ההיסטוריה · 24 שולחנות עבודה ·
  25 העיר לזמני היום בלוח השנה · 26 הרחבות / תוספים · 27 הגדלת כל הממשק (כפתורים, תפריטים) ·
  28 ממשק מצומצם / צפוף · 29 איפוס כל ההגדרות · 30 עזרה / מדריך.
- **D03** מסך ההגדרות עצמו: the tabs and their order; words a beginner will not understand (list them); the
  settings search — for 5 items try 3 phrasings each, in his own words (e.g. "אותיות גדולות", "כתב גדול", "להגדיל");
  the same setting in two places; what applies immediately vs after restart; is there a way back to defaults.
- **D04** מעבדת ברירות מחדל: pick the 6–8 defaults that most change a beginner's day. For each, measure a core task
  before and after: open Berakhot 2a; see Rashi on a line; open Mishna Berura siman 1; search a phrase only inside one
  book. Then propose a "beginner default set" and say what an experienced user would lose with it.
- **D05** חלון קטן: `ux resize 1280,720` (a common laptop at 150%); repeat 3 core tasks; what moved / got hidden.
- **D06** להחזיר את כל ההגדרות לברירת המחדל, as a beginner would (count) — and verify.
