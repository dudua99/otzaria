# RESUME — continue your walk (all workers A, B, C, D)

Your first run stopped at 08:23 UTC on 21.12 because the ACCOUNT hit its usage limit — not because of anything
you did. Everything in `UX_RULES.md` and your `journeys/<X>.md` still holds, with the changes below.

## 1. Where to restart

- **If this session still has your earlier context AND the machine still has your work** (`/tmp/rep`, the built
  app, `~/.local/share/otzaria/books/seforim.db`): first push what you have (`push_dir`, report branch), then
  continue from where you stopped.
- **Otherwise (fresh machine or fresh session):**
  1. Redo setup (UX_RULES §1–§2) — about 15–20 min. Take the harness from the branch **`ux/harness-D`** (the most
     complete one: command-id/target fix, a fresh pointer for every click so double-click works, Fluent icon names,
     `shot_watch.sh` with timeouts, new op `ux texts [filter]` that lists every on-screen paragraph). The files
     under `harness/` on `ux-notes` are now the same as `ux/harness-D`.
  2. `git fetch origin ux/report-<X>` and copy its files to `/tmp/rep` (steps.jsonl, shots_index.tsv, bugs.md,
     REPORT.md, env.txt…). Continue from the first goal of your journey that is NOT in steps.jsonl. Do not redo
     steps that are already there; shots of old steps are lost — that is fine.
  3. Reproduce the app state you need cheaply (for example open the book and the commentaries again) — record that
     re-setup as part of the new step, not as a separate step.

## 2. New time box (replaces UX_RULES §0 time box)

- Walk at most **100 minutes** from the moment the app is ready again; then write REPORT.md and push (reserve 25 min).
- **Push progress every 30 minutes** (report branch). Push the shots branch (`ux/shots-<X>`) at the end, and also
  once in the middle.
- Save tokens: batch several `ux` commands in one Bash call and filter with `grep`/`cut` instead of printing full
  dumps; do not print long book text you do not need.

## 3. New goal for everyone: switching to a new sugya / text — how long until the app is "ready" again

The owner wants to know: a learner finished one sugya and moves to a NEW one. How much does he have to re-adapt the
app (which commentaries are shown, in what order, display mode, panels, font size) until he can learn the new
sugya the way he wants? Measure it as a black-box user, exactly like the other steps (n_actions, n_typed_chars,
seconds, wrong turns, help level, ease, clarity). For each switch record in `observations`:
**what carried over by itself / what was wrong for the new text / what he had to change / where he looked first**.
Also look (as a beginner would) for any way to make this cheaper: a setting for default commentaries, a saved set
or profile, per-book memory, "שולחן עבודה" (workspace) per sugya, etc. — and whether it is in a natural place.

Step ids: `<X>S1`, `<X>S2`, … (S = switch). Do these BEFORE the rest of your remaining goals, then continue your
journey. Add a section "מעבר לסוגיה חדשה — כמה עולה להתאים מחדש" to REPORT.md with a table:
מ… / אל… / מה עבר לבד / מה היה צריך לשנות / פעולות / שניות / הערכה.

### A (Gemara)
- **AS1** Baseline: in ברכות ב. set up a real learning setup: רש"י + תוספות shown, the display mode he liked best,
  the font size he wants, the links tab. Record what it took (or reuse the earlier numbers) and the final state.
- **AS2** Same masechet, a new sugya: ברכות כו. ("תפלת השחר עד חצות"). What carried over? Actions until ready.
- **AS3** A new masechet with different needs: בבא מציעא ב. ("שנים אוחזין בטלית"). For iyun he wants: רש"י, תוספות,
  רשב"א, ריטב"א, נמוקי יוסף, שיטה מקובצת — and NOT what he does not need. What did the book show when it opened
  (which commentaries, in which order)? Actions and seconds to reach exactly his set. Can he change the ORDER (for
  example רשב"א before ריטב"א)? Can he find a commentary by typing its name?
- **AS4** Back to ברכות (via the tab, and after closing it, via library/history): did ברכות keep its own set, or did
  the בבא מציעא set leak into it? Then reopen בבא מציעא: does it remember its set?
- **AS5** Bekiut ↔ iyun on the same sugya: from the full set to "רש"י only" and back. Actions each way.
- **AS6** Save and reuse a setup: look for presets/profiles/"שולחן עבודה" (the title bar has a tooltip "החלף שולחן
  עבודה"). Try to keep two sugyot (ברכות with רש"י+תוספות, בבא מציעא with the iyun set) each in its own place, and
  switch between them. Actions to create; actions to switch.
- **AS7** Restart the app (same data): are the per-book sets still there?

### B (Chumash)
- **BS1** From בראשית מז (פרשת ויחי) with his set (רש"י, רמב"ן, אונקלוס…) → the haftara text, מלכים א ב: he wants רד"ק,
  מצודת דוד, רלב"ג. What was shown on opening, actions until ready.
- **BS2** → משנה ברכות א, א: he wants ברטנורא + תוספות יום טוב. Same measurements.
- **BS3** Back to בראשית: was the Chumash set kept? Next week's parasha (שמות): does the set carry over between
  parshiyot/sefarim of the Chumash?

### C (Halacha)
- **CS1** From שולחן ערוך אורח חיים רלה (with the commentaries he used) → יורה דעה סימן פז: he wants ש"ך, ט"ז, פתחי
  תשובה (not משנה ברורה). What was shown on opening, actions until ready, could he find a commentary by name?
- **CS2** → רמב"ם הלכות חנוכה פרק ג: he wants כסף משנה + מגיד משנה. Same measurements.
- **CS3** Back to או"ח רלה: is his O"C set intact? Does the set "belong" to the book (טור/שו"ע/רמב"ם) or to the
  whole app?

### D (First run, settings)
- **DS1** In the settings (as a beginner): is there anything about default commentaries per book/category, or about
  remembering the commentaries? Search settings with 3 phrasings ("מפרשים", "ברירת מחדל מפרשים", "לזכור מפרשים").
- **DS2** Open ברכות ב. and then בבא מציעא ב. right after first run (clean settings): which commentaries does each one
  show by default, in what order, which display mode? Is that a good default for a beginner?
- **DS3** Defaults lab for this: if there is any setting that affects it, flip it and measure AS3-like
  before/after (actions to reach רש"י+תוספות on a new masechet).

## 4. Then finish your journey

Continue your remaining goals (and the defaults experiments) from `journeys/<X>.md`, then write REPORT.md
(UX_RULES §5) with the new section, push report + shots. First line of REPORT.md: `DONE` or `FAILED: <why>`.
