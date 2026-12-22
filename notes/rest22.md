# rest22 — the REMAINING parts of 5 issues that already have a partial PR (owner, 22.12: "give another PR that continues the fix; every separate request = its own PR")
FIX.md flow, one branch per item, base = upstream/dev (independent of the open PR, unless stated). No new setting. No PR, no comments. Read notes/in/<N>.md + the body of the open PR.
Say in BODY which request this closes and which PR covers the rest.

## 7855b (open PR #8033 = compact row height) — part 2: clear difference between heading levels in the navigation tree
Today: indent per level + weight for levels 0/1/2+. Owner asked to continue, so build ONE concrete, modest proposal inside the design system (docs/design-system, AppDensity, theme colours): prefer thin vertical guide lines per level and/or a clearer type step, over more indentation
(narrow pane). Must work in: text TOC, alternative TOC, PDF outline, RTL, light+dark, compact+normal, deep trees (4+ levels), selected/hover state. Do not touch the row height (that is #8033; merge-tree against it must be clean).
Real shots before/after are mandatory (light/dark, 3+ levels). BODY: "להחלטת המתחזקים": Nathaniel-260 = design.

## 7961b (open PR #8031 = scenarios א, ג) — scenario ב: Orach Chaim → "כותרות" tab → "[סימן שיט]" → header says "סימן שיח", and "טור" opens שיח
Not reproduced from a clean state at 1400x900. Vary: a Tur tab already open at שיט (reporter's case), window sizes 1920x1080 / 1366x768 / narrow, nav pane + commentary pane open/closed, side vs below vs page-shape, font size, compact density, second jump to the same heading,
jump while the book is still loading/index late, jump from a far position (list estimates), restored tab. Script it as a matrix that prints tab.index/header after the jump. Test on dev AND on fix branch of #8031. If #8031 already fixes it → prove which variant failed on dev and passes there (then #8031 can say Fixes).
If a code change is needed on top of #8031, base on dev and state the relation.

## 7973b (open PR #8019 = "תוספות בק") — "ראשונים בענין" does not find the PERSONAL book "ראשונים בענין עירוי ככלי ראשון", but "ראשונים בענין עי" does
Import a personal book with exactly that title into a real/v44 or fixture library, run find-ref with both queries; is it missing or ranked below the "עבד המלך על נביאים ראשונים" rows / cut by the result limit? Fix at the root (ranking of an exact title PREFIX, or the source of personal books), test with personal + official books.
Check that it does not break the open PRs #8014 (#7955) and #8019.

## lib7973c — "חזוא אוח" / חזו"א או"ח finds nothing: acronym missing for book 5849 "חזון איש, אורח חיים מועד"
Data: public repo Otzaria/SeforimAcronymizer. See prbody/7849* for how our PR #144 there was built (flow, DB diff, DCO sign-off). Check ALL חזון איש volumes for the same gap (או"ח, יו"ד, אה"ע, חו"מ, קדשים...) and fix them consistently; no collision with other books. Independent of #144.
Result: patch (git format-patch, signed-off dudua99 / 99@9900.co.il) + before/after table. The coordinator opens the PR.

## 7783d (open PR #8059 = optimize after a run that ADDED books) — an index that is ALREADY fragmented stays slow until the next added book
Gap: a user who updates and adds nothing never gets the compaction. Find the right moment to compact an existing index once (number of segments > 8 from the engine's own info; after startup is idle, or at the end of the "nothing to index" run), without blocking a search the user starts (optimize holds the engine: measured up to 19 s for 42 segments).
Look for a cancellable/stepwise way (one level per step?) in engine 7.6.2 API; if the engine lacks it, say exactly what is needed there and give the best app-only option with measured numbers. Reproduce with the harness wip/qa-7783c. No new setting.

## 4394p and 4394q (open PR #7669, approved by Bshlomecha in all 8 parts; he said 22.12: "important, but separately, after the merge")
Base = the head of feat/commentary-marker-spacing-4394f (#7669), NOT dev; the coordinator opens these PRs only after #7669 is merged (rebase then). Keep each one small.
- 4394p: Orach Chaim — באר היטב + שערי תשובה as a pair (#4394, 7.12: "באר היטב מרובע, שערי תשובה רש"י"). Read the PR body section "להחלטת המתחזקים" on חק יעקב and on the 6 styles of the second tier: propose the table change that keeps every pair rule, with collision counts from v44 and real shots.
- 4394q: the same markers (letters table, head letters) in צורת הדף (page shape; separate render path). Real shots.
