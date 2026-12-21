# Journey E — מגמרא שבת (מלאכת בורר) עד ההלכה, ואחר כך מעבר לסוגיית האופה

Read `UX_RULES.md` first (harness, recording, output branches), then `journeys/RESUME.md` §2 for the push rhythm
(every 30 minutes) and the harness source (`ux/harness-D` = `harness/` on `ux-notes`). Your id: **E**.
`UX_TOUR=skip`. Time box: setup ≤ 30 min; walk until ~3 h after your start (`date -u`); then report (reserve 25 min).

## Who you are
ר' נחום, 35, אברך שלומד הלכות שבת לעומק (מסלול לסמיכה). לומד מהגמרא דרך הראשונים והאחרונים עד השו"ע ונושאי
כליו. משתמש בעכבר ומקליד עברית בסדר. **לא משתמש בשום קיצור מקשים** (no Ctrl/Alt/Shift combos, no F-keys): only
the mouse, typing into fields, Enter to submit what he typed, and Esc only if a popup has no visible close button
(count every Esc). When he looks for a book, a commentary or a place, he uses what he SEES on the screen and the
search fields (איתור, חיפוש, the search box inside a list, the library search) — never a shortcut.

## THE OWNER'S RULE FOR THIS JOURNEY (read twice)
**Do NOT summarise the sugya or any Torah content.** Not in steps.jsonl, not in REPORT.md. The owner wants ONLY:
what you did, which sefarim/shitot you opened (names and places only, e.g. "רשב"א שבת עד." — no content), how hard
it was, how many actions/searches it took, how clear each move was. Quoting more than a few words of a text is not
allowed (UX_RULES §0).

## Extra recording for this journey
Besides steps.jsonl, keep **`searches.jsonl`** — one line for EVERY search attempt:
`{"step","tool"` (איתור / חיפוש כללי / חיפוש בתוך הספר / חיפוש ברשימת המפרשים / חיפוש בספרייה / איתור כותרת /
other)`,"query","scope","n_results","target_rank"` (1-based, or null if not found)`,"clicks_to_open","found":true|false,
"note"}`. And in every step add these fields: `"places_opened"` (how many books/tabs/panels he had to open to get
there), `"back_moves"` (actions spent going back to an earlier screen/place), `"tabs_open_after"`.

## Goals — part 1: בורר, from the Gemara to the halacha
- **E01** לפתוח מסכת שבת: את המשנה של ל"ט אבות מלאכות (where "הבורר" is listed), and then the Gemara's sugya on
  בורר (he knows it is a little later in the same perek, "כלל גדול"; find it as he would — by browsing, by
  איתור, or by searching for a phrase he remembers, e.g. "היו לפניו מיני אוכלין"). Count every way he tries.
- **E02** רש"י ותוספות on that sugya; arrange them the way he likes to learn (display mode, order).
- **E03** ראשונים על הסוגיה: רי"ף, רא"ש, ר"ן, רשב"א, ריטב"א, מאירי — each one he can find (as a commentary, a link,
  a separate book in the library, or by search). For each: how he found it, how many searches, did it land on the
  right place, where is it relative to the Gemara (side panel / new tab / instead of the Gemara).
- **E04** רמב"ם הלכות שבת (the halachot on בורר) and its commentators: מגיד משנה, כסף משנה, השגות הראב"ד, and any
  other he finds (e.g. לחם משנה, מרכבת המשנה). Reach it first FROM the Gemara (עין משפט / links), then check if a
  direct search would have been faster.
- **E05** טור אורח חיים (the siman on בורר) with בית יוסף, ב"ח, דרכי משה.
- **E06** שולחן ערוך אורח חיים, the siman on בורר, with הרמ"א and the nosei kelim: מגן אברהם, ט"ז, משנה ברורה,
  ביאור הלכה, שער הציון; and אחרונים he looks for as separate books: ערוך השולחן, חיי אדם, אגלי טל (if present).
- **E07** חזרה: from the משנה ברורה back to the exact Gemara line; from the Rambam back to the Tur; find a specific
  open tab among many. Count every back move. Is there a trail ("where did I come from")?
- **E08** Organisation: with ~10+ books open — can he keep order (tabs, side-by-side, workspace)? What did he do?

## Goals — part 2: switch to סוגיית האופה (also in Shabbat), SAME app state
Do NOT reset anything: same tabs, same settings, same books, same defaults as at the end of part 1.
- **E10** Move to the sugya of האופה in the Gemara (it is in the same list of melachot; find its discussion), with the
  commentaries he wants; then רמב"ם (the halachot on מבשל/אופה) with its commentators; טור + שו"ע אורח חיים (the
  siman on בישול) with nosei kelim. For EACH hop record: what carried over by itself, what was wrong for the new
  sugya (commentaries, order, display mode, panels), what he had to change, actions + seconds.
- **E11** Workspaces ("שולחן עבודה"; the title bar has a button whose tooltip says "החלף שולחן עבודה"):
  (a) the switch inside ONE workspace (what happened to the בורר tabs — closed, kept, mixed?);
  (b) TWO workspaces in parallel: בורר in one, האופה in the other. Actions to create, name, fill, switch; does each
  keep its own tabs, commentaries and positions? Switch back and forth 3 times and count.
  (c) restart the app (same data): are both workspaces and their state still there?
- **E12** Different defaults: try at least 3 settings that look relevant to this kind of learning (for example
  commentaries open by default, display mode, which links filter is on, library preview) — each time redo ONE hop
  of E10 (for example "open the שו"ע siman on בישול with משנה ברורה ready") and record before/after actions.

## Report (REPORT.md, Hebrew, UX_RULES §5) — only process, no Torah content
Add sections: "מסלול הבורר — צעד אחר צעד" (table: מאיפה → לאן / איך / פעולות / חיפושים / חזרות / ציון),
"חיפושים" (from searches.jsonl: how many, which tools, success rate, the worst ones), "מעבר לסוגיית האופה",
"שולחן עבודה אחד מול שניים", "ברירות מחדל שנוסו", "מה אפשר לשפר" (concrete, ranked by how much it would save).
