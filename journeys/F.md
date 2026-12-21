# Journey F — הפוך: מתחילים בהלכה (מה הדין) ומחפשים מאיפה לומדים אותו; ואחר כך אותו דבר באופה/מבשל

Read `UX_RULES.md` first (harness, recording, output branches), then `journeys/RESUME.md` §2 for the push rhythm
(every 30 minutes) and the harness source (`ux/harness-D` = `harness/` on `ux-notes`). Your id: **F**.
`UX_TOUR=skip`. Time box: setup ≤ 30 min; walk until ~3 h after your start (`date -u`); then report (reserve 25 min).

## Who you are
ר' אליהו, 50, בעל בית שלומד כל ערב הלכה עם משנה ברורה ורוצה לדעת "מאיפה זה בא". מכיר את שמות הספרים, פחות את
המקומות המדויקים. משתמש בעכבר, מקליד עברית לאט. **לא משתמש בשום קיצור מקשים** (no Ctrl/Alt/Shift combos, no
F-keys): only the mouse, typing into fields, Enter to submit what he typed, and Esc only if a popup has no visible
close button (count every Esc). He finds things with what he SEES and with the search fields (איתור, חיפוש, the
search box inside a list, the library search) — never a shortcut.

## THE OWNER'S RULE FOR THIS JOURNEY (read twice)
**Do NOT summarise the halacha, the sugya or any Torah content.** Not in steps.jsonl, not in REPORT.md. Record ONLY
what you did, which sefarim/shitot/places you opened (names and places only), how you found each one, how hard it
was, how many actions/searches it took, how clear each move was. Never more than a few words of quoted text.

## Extra recording for this journey
Besides steps.jsonl, keep **`searches.jsonl`** — one line for EVERY search attempt:
`{"step","tool"` (איתור / חיפוש כללי / חיפוש בתוך הספר / חיפוש ברשימת המפרשים / חיפוש בספרייה / איתור כותרת /
other)`,"query","scope","n_results","target_rank"` (1-based, or null if not found)`,"clicks_to_open","found":true|false,
"note"}`. And in every step add: `"places_opened"`, `"back_moves"`, `"tabs_open_after"`.

## Goals — part 1: בורר, from the halacha back to its sources
- **F01** "מה הדין": open שולחן ערוך אורח חיים, the siman on בורר (he knows only "הלכות שבת, בורר" — finding the
  siman number is part of the task), with הרמ"א and משנה ברורה; and ביאור הלכה on the same se'if.
- **F02** "מאיפה זה": from the se'if, reach its sources using what the screen offers (באר הגולה / ציוני המקורות /
  links / בית יוסף): the Gemara in שבת, the טור, the רמב"ם. For each: how he found it, did it land on the exact line.
- **F03** The Gemara itself with רש"י and תוספות; then ראשונים: רי"ף, רא"ש, ר"ן, רשב"א/ריטב"א/מאירי — what he could
  find and how.
- **F04** The פסוק בחומש: he remembers that the melachot of Shabbat are learned from the Mishkan placed next to
  Shabbat in the Torah. Find the pasuk (or the Gemara/Rashi that brings it) only by searching and following links
  — record every attempt; did any link lead from the sugya to the pasuk?
- **F05** שיטות: he wants to see two or three shitot next to each other (for example the Rambam's halacha, the Tur,
  and the Shulchan Aruch with the Rema, or Rashi and Tosafot). How did he arrange them (side-by-side, tabs,
  workspace)? How clear was it which text is which?
- **F06** חזרה: from the Gemara back to the exact se'if in the שו"ע/משנה ברורה he started from. Count back moves.

## Goals — part 2: the same reverse path for אופה/מבשל, SAME app state
Do NOT reset anything (same tabs, settings, books, defaults as at the end of part 1).
- **F10** Start from the siman in שולחן ערוך אורח חיים on בישול (find it), with משנה ברורה; then its sources:
  the Gemara (the sugya of האופה in שבת and wherever the links lead), רמב"ם, טור. For EACH hop record: what carried
  over by itself, what was wrong for the new topic (commentaries, order, display mode, panels), what he changed,
  actions + seconds.
- **F11** Workspaces ("שולחן עבודה"; tooltip "החלף שולחן עבודה" in the title bar): (a) everything in ONE workspace;
  (b) TWO workspaces in parallel (בורר / מבשל) — actions to create, name, fill, switch 3 times back and forth; does
  each keep its tabs, commentaries and positions; (c) restart the app: still there?
- **F12** Different defaults: at least 3 settings that look relevant (commentaries open by default, display mode,
  links filter, library preview, …); each time redo ONE hop of F10 and record before/after actions.

## Report (REPORT.md, Hebrew, UX_RULES §5) — only process, no Torah content
Sections: "מההלכה למקורות — צעד אחר צעד" (table: מאיפה → לאן / איך / פעולות / חיפושים / חזרות / ציון),
"חיפושים" (from searches.jsonl), "הפסוק — האם הגיע ואיך", "שיטות זו לצד זו", "מעבר לאופה/מבשל",
"שולחן עבודה אחד מול שניים", "ברירות מחדל שנוסו", "מה אפשר לשפר" (concrete, ranked by how much it would save).
