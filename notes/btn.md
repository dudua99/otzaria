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

## Known pattern 1: the action reloads from the DB what the open reader already holds (24.12, coordinator)

`book.tableOfContents` always reads the WHOLE heading tree again (`loadBookToc`). Measured on Windows, full v44, median of 5:
מיקרופדיה תלמודית (32,857 headings) 340 ms, פרישה 156 ms, 9,298 headings 80 ms, משנה ברורה 10 ms; from `state.tableOfContents` 0.02 ms.
On the weak profile multiply by 4-6. While the library is being updated (DB closed) the same call waits 30-60 s.
Fixed for bookmarks in PR #8160 (same address in 312 places of 104 books). Same question for the others, by area:
- btn-reader / btn-comm: `CopyUtils.extractCurrentPath` (lib/utils/text/copy_utils.dart:130), called by copy with a header
  (reader_paragraph_copy.dart:80, selected_text_copy.dart:526, context_menu_utils.dart:531).
- btn-tabs: `_resolveTextTabLocationTitle` (lib/tabs/bloc/tabs_bloc.dart:1446), only when the one-line DB lookup finds nothing.
- btn-reader: error report dialog (lib/text_book/view/error_report_dialog.dart:1098); links (lib/models/links.dart:410).
- btn-nav: html_link_handler.dart:458 and lib/tzurat_hadaf/utils/talmud_daf_locator.dart:144 (other book: usually not open → measure first).
- btn-tools1: lib/tools/calendar/helpers/daf_yomi_navigation.dart:180. btn-notes: edit_personal_note_location.dart:58, personal_notes_book_key.dart:207.
- btn-plugins: plugin_bridge_adapter.dart:2067, 3910, 6293, 8730; plugin_reader_actions.dart:157.
Rules: pass the list the reader already has (a parameter), don't add a cache. `TextBookLoaded.tableOfContents` is complete before the
reader is shown (the bloc awaits it), and for Markdown it follows the DISPLAYED lines, unlike the DB tree. Prove equality on ≥200 real places.
Look for the same thing with content (`getBookContent`), links, book lists and settings: an action must not read twice what is on the screen.

The unit btn-toc (notes/btn-toc.md) takes pattern 1 in all areas: the other btn-* units skip those places.

## 7. The tool is ready (24.12) — how the btn-* units use it
Commands, needs and limits: `git show origin/prbody/btn-harness-fix:VERDICT.md`; how to add an action: tool/perf_probe/ACTION_PROBE.md on
`perf/action-probe-btn`. Take the files into your worktree uncommitted (`git checkout origin/perf/action-probe-btn -- tool/perf_probe
integration_test`); they never enter your branch. The tool itself gets no PR for now.
- **Start the setup, the download and the profile build in the background in your first minute**, and read the code meanwhile (FILES.tsv).
  One launch of 12 actions = 11 min normal, 20 min weak: put all actions of your unit in as few launches as possible, `--only` for repeats.
- **What to trust.** The container has no GPU: Flutter draws on the CPU, so reaction/content ms on `weak` are far above a real weak PC, and
  "CPU until quiet" is mostly drawing. Decide by: `ui_block_ms` (UI thread; weak ≈ 5 × normal), rebuilt widgets, DB reads and their time,
  equal frames, and before/after on the same machine. Do not report a budget breach that is only drawing.
- Noise between two launches: median 15%, UI block 27%, up to 69%. A win needs ≥5 launches on each side and medians, plus a deterministic
  count (rebuilds / statements / calls). The function itself can be measured much more exactly in a small Dart harness on the real v44 DB
  (as btn-toc did: 212 → 52 ms). Use the probe to FIND, the harness to PROVE.
- ~32,000 read syscalls in every 15 s window: probably the probe's own /proc reading; ignore until shown otherwise.
- Already measured (normal / weak UI block): open a text book 103 / 1,716 ms and 18,972 widgets built (btn-reader, first target);
  history window 91 / 786 ms (btn-findref); find-ref typing 60 / 586 ms (btn-findref); calendar next month 68 / 366 ms, 8,358 widgets
  (btn-tools1; PR #8162 fixes the day selection only); search submit 62 / 277 ms, 9,313 widgets (btn-search); switch tab 44 / 216 ms,
  8,845 widgets (btn-tabs); commentary panel 71 / 188 ms, 8,625 widgets (btn-comm).
- Small debts of the tool: btn-reader first shows that the probe is right (a deliberate 100 ms busy loop in one handler shows ~+100 ms in
  that action only, 2 launches each side; write the result in its VERDICT); btn-comm repairs the 'choose commentator' example; btn-nav
  repairs 'in-book search'. Push such repairs as fast-forward commits to `perf/action-probe-btn`.
- An empty heading tree in the open reader can mean that the read FAILED (loadBookTocFallback → []), not that the book has no headings
  (found by the QA of btn-toc). Pattern 1 therefore: use the reader's list only when it is not empty, else read as before.

## 8. When is a unit really finished (24.12, coordinator — after btn-reader and btn-tabs came back too early)
- An action over budget (UI block > 50 ms on weak) may not end as "SCOUT DONE" until ≥80% of its widgets/time has an owner by name (file:line).
  "4,291 widgets, the strip is 9% of it" leaves the real question open. Count by widget type + nearest known ancestor, then explain.
- "It needs a structural change" is not a reason to stop when the action is a daily one (open book, switch tab, scroll, search, open a menu):
  you have 3 hours, do it in small commits with count tests. Stop only when equality can not be proven, or an open PR holds the lines.
- Files not read stay in FILES.tsv as "no": then the VERDICT is `PARTIAL`, not `SCOUT DONE`, and says from which file to continue.
- Before you end: kill your heartbeat loop (btn-findref's went on after "done").

## Known pattern 2: a double-tap handler delays every single click by 300 ms (24.12)
`onTap` + `onDoubleTap` on the same widget → the single tap waits kDoubleTapTimeout. The unit btn-click300 takes the search results and the library.
Found another place in your area? Add it to its table (notes/btn-click300.md) instead of fixing it yourself.

## Correction to section 7 (24.12, from btn-launch): `ui_block_ms` on `weak` is NOT reliable
The weak profile gives the whole process 40 ms of CPU per 100 ms. The software drawing threads (llvmpipe) use up this quota and the UI thread is
stopped with them: 600-710 ms "blocks" in samples whose frame builds were 4-120 ms. Until btn-stall repairs the tool: on `weak` decide by frame build
time (FrameTiming / probe-local.diff in prbody/btn-reader-fix), CPU time of the UI thread, and rebuilt widgets — not by ui_block_ms.

## 9. What "held by an open PR" means (24.12, coordinator — btn-comm put its four best findings aside because of this)
- Only the HUNKS of a PR are held, never the whole file. Check: `git merge-tree` of your branch with the PR head gives no conflict that dev alone
  does not already have.
- These PRs hold NOTHING (in conflict with dev and without work for weeks, or waiting): #3036, #6319, #6220, #6283.
- Our own PRs (#7939 #8114 #8144 #8120 #8160 #7417 #8104 #8147 …): stay out of their hunks; if the same lines are needed, say so in the VERDICT
  ("on top of #N") and still write the change on a branch above that PR's head.
- Active PRs of others that count: #7528 #7911 #8046 #8072 #8101 #8102 #8111 #8113 #8156 #8157.

## 10. "The reader already holds it" (24.12, from the review of btn-nav)
Every flag true is NOT the whole book: a quick preview (~20 lines from line 0) has only true flags. Whoever uses `state.content` as the whole book
needs the bloc's total (`_loadedContentTotalLines == content.length`). One getter on the bloc (notes/btn-nav-qa.md), no copies of this rule in views.
A shortcut that can silently return less than the DB is a loss of quality: write the failing test for the partial state first.

## 11. Weak profile: numbers taken before 24.12 14:00 are wrong (btn-stall, proven)
The probe runs without a GPU; the software drawing used up the 40% quota and the UI thread slept until its frame was drawn. Reaction/content on weak were
3-20 times too high, "ui_block" of 0.5-2.2 s was this wait. Fixed in perf/action-probe-btn >= 68c650bb3 (drawing outside the quota, like a GPU).
- Every weak number that goes into a VERDICT, BODY or PR must come from >= 68c650bb3, before AND after. Old weak tables: delete them from the BODY, do not quote.
- Normal numbers, rebuild counts, DB statements and memory are not affected.
- Decide by: ui_cpu_ms, max_build_ms, lag_run_ms (own work of the UI thread), content. lag_wait_ms = other threads of the app took the core: real on a weak
  computer → less background work right after the action.
- Some users really have no working graphics driver. There every drawn frame costs CPU: count frames and max_raster_ms, and never add frames or animations to
  win milliseconds elsewhere. `--raster-in-quota` shows this case; use it only for the comparison before/after, never as an absolute number.

## 12. Save as you go (24.12: seven runs were stopped at once, unpushed measurements were lost)
A run can be stopped at any moment without a warning. After EVERY finished measurement (not at the end) push the .tsv, the medians and the BODY draft to wip/<K>, and write the numbers
into CLAIM.md. Scenarios, harnesses and comparison scripts: to wip/<K> before the first long run. Commits that pass their tests go to the perf/ branch immediately.
Whoever resumes reads the HANDOVER paragraph of the note first and does not repeat what it lists as done.
