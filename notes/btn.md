# btn-* — every button of the app: measure, take apart, make it immediate (owner's order, 24.12)

The owner's words (24.12, translated): "Send agents to go through the software button by button, every line of code. For every action: how can it be made more efficient, and how can it be warmed in advance so it takes less time — but the warming must not take disk, volume, memory or CPU. The user experience of every button and the click on it must be immediate; lazy loading is allowed, but it must be very fast. Including search. Fitting old processors (really low power) is a MUST: do not do things in the background that take a lot of power. For every button and action: measure how long it takes, take the action apart into what it does, how to improve each part; improve, test and measure again; see that nothing got worse and that the data is equal; and a PR. It may be in the search repository, the library, or any repository connected to Otzaria or one of its dependencies."

All rules of notes/round24.md stay in force (measured before/after, same behaviour and same UI, commits, no new settings, no hunks of open PRs, read-only DB, no PR and no comments by the worker). This file adds:

## 0. ‼‼ QUALITY FIRST — above every other rule (owner, 24.12: "Emphasis: no matter what, do not harm the quality")
- Speed or size never pays for quality. If the result is worse in ANY way that a user can notice — a missing or different search hit, a different order, a lost or changed text, link, commentary, highlight, a blurred image, a flicker, an animation cut, a less exact number, a feature that works "almost always" — the change is REJECTED, however much time or space it saves.
- In doubt = rejected. Write it in the table as "rejected: quality" with what you saw.
- Proof is on you: equality is shown on real data (sections below), not argued. "The difference is small" is not an argument.
- The QA unit starts from this section: it looks for one case in which the result got worse. One case is enough for NOT READY.

## 1. The weak computer is the reference
Every number is taken twice: `weak` and `normal`. `weak` = the action probe's weak profile (one core, about 40% of a cloud core, 4 GB RAM; see notes/btn-harness.md). A win on the normal machine that costs CPU on the weak one is NOT a win.
Budgets on `weak`:
| | target | must |
|---|---|---|
| click → first visible reaction (pressed state, panel frame, selected tab, skeleton) | 50 ms | 100 ms |
| click → useful content (first rows / first screen of text) | 200 ms | 500 ms, or the content streams in and the screen answers meanwhile |
| longest single block of the UI thread during the action | 32 ms | 50 ms |
| CPU of the app 10 s after the action ended, nothing pressed | ~0% | < 1% |

## 2. Two ledgers — nothing is skipped
- `FILES.tsv`: every .dart file of the unit: file | lines | read (yes) | what was found (or "-"). ALL lines are read, not only the handlers.
- `ACTIONS.tsv`: every control of the unit: id | screen | control (its Hebrew name in the UI) | file:line | how it is reached (click, right click, shortcut, gesture) | steps from the event to the last frame (short chain) | reaction ms | content ms | longest UI block ms | rebuilds | DB statements | CPU ms | RSS delta | verdict (fine / candidate / fixed / out of scope + why).
  Find the controls by code, not by memory: `onPressed|onTap|onTapUp|onSelected|onChanged|onSecondaryTap*|onLongPress|onInvoke|onSubmitted|onReorder|onAccept|GestureDetector|Shortcuts|Actions|CallbackShortcuts` + the context menus + lib/shortcuts. The count of handlers in the code must be explained by the table (say how many rows, how many handlers, and why they differ).
  A control whose handler is only `setState`/a bloc event with no I/O and < 10 widgets rebuilt can be measured as a group, but it still has a row.

## 3. Taking an action apart
For every action over budget, and for the 5 slowest ones in any case: a list of its parts with the time of each (event → bloc → repository → isolate hop → SQL → decode → layout → raster). Name the part that costs, with file:line. Then go down this ladder and stop at the first step that is enough:
1. Do not do it (work whose result is not shown, the same work twice, a rebuild of what did not change).
2. Answer first, load after: show the reaction in the first frame, load the rest after it. No spinner that flashes for under 150 ms.
3. Do it once per batch, narrower query, fewer columns, narrower rebuild (`buildWhen`, `select`, const).
4. Move a long computation off the UI thread — only when it is over 16 ms on `weak`; an isolate hop costs too. No new isolate that stays alive.
5. Warm in advance — the last choice, and only if ALL of these hold:
   - it starts from a sign that the user is about to do it (hover, focus, the parent menu opened, the previous step of the same flow), never from app launch and never on a timer;
   - it costs < 5 ms of CPU on `weak` and keeps < 1 MB; nothing is written to disk;
   - it is dropped when it was not used, and on memory pressure;
   - it does not run while the economy mode (indexing_resource_policy) is on or while the app is hidden.
   Existing warm-ups are judged by the same rule: a warm-up at launch that costs CPU on `weak` and is not used in most sessions is a candidate for REMOVAL or for moving to the moment of need.

## 4. Proof that nothing got worse
- Equality: the same action before and after gives the same data. Compare the data itself (list of ids/texts → hash) on at least 200 real cases from the library v44 where the action reads the library, and the same UI (existing goldens untouched; a before/after screenshot when a frame order changed).
- All rows of ACTIONS.tsv that share the changed code are measured again. None may be slower by more than the noise, RSS may not grow, idle CPU may not grow.
- Second window, hide/show, failed read, quick double click, click during loading, closing during loading.
- A deterministic count test for each win (rebuilds / statements / calls), never a time limit in a test.

## 5. What to deliver
- One branch per THEME (usually one per unit, at most two): `perf/<area>-<K>` from the current upstream/dev, ≥2 commits. At most the 3 best wins of the unit; the rest goes to a table "next" with numbers.
- A win counts when on `weak` it removes ≥ 20% AND ≥ 20 ms of an action that users do, or brings an action from over budget to within it, or removes a repeating background cost.
- `prbody/<K>-fix`: VERDICT.md (READY / SCOUT DONE / NOT READY, branch@SHA, PR title in Hebrew, summary of both ledgers, the before/after table), BODY.md in plain Hebrew (user's action, before/after on the weak and on the normal machine, what the time was spent on, what changed, proof of equality, `Refs #1692`, `## בדיקות`, `<!-- SUITE -->`), FILES.tsv, ACTIONS.tsv, and the scenario files used.
- The cause is in another repository (SeforimSearchEngine, SeforimSemanticSearch, SeforimLibrary, our forks of packages)? Fix it THERE: partial clone, patch + tests, `PATCH-<repo>.diff` in the prbody together with a ready BODY for a PR in that repository and the base SHA. Do not work around it in the app.
- "Everything here is within budget, nothing to improve" with full ledgers is a good result.
- Heartbeat and `interrupted:` as in WORKER.md 1b; push the ledgers with every heartbeat, so that another session can continue from the same row.

## 6. Not in these units
PDF engine and rendering (#5538) and crash/hang reports: palmoni5. Splitting plugin_bridge_adapter.dart: abaye123. Items of #8018 (the move to the new search engine): Y-PLONI. Search ranking: Y-PLONI. In an area with many open PRs (find-ref, library browser): measure everything, change only lines outside their hunks, and put the rest in "next, after #N".
