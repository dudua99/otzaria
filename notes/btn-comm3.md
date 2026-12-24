# btn-comm3 — the two items btn-comm2 did not measure (24.12, coordinator)

Read `git show origin/prbody/btn-comm2-fix:VERDICT.md` (table "Candidates", rows F, C, D) and notes/btn.md sections 0, 8, 9, 11 first.
Closed, do not repeat: E1 (double load of page shape: real, but no measurable gain → NO PR), E2, E3 (< 20 ms).
1. **F, commentators tab** (commentators_tab_screen.dart:762-773 → 651-666 → text_book_bloc.dart:3989): fix the scenario — open the commentators tab as a
   pane of a combined tab, next to the reader — then count LoadAllLinksForIndices, DB statements and ms per line click INSIDE the same chapter, normal and
   weak. If the whole chapter is really read again: skip only when the same chapter is already fully loaded AND nothing changed in it (not
   `_isLinksWindowSufficient`: its threshold accepts a partial window). Do not edit text_book_bloc.dart (open PRs): the skip belongs to the tab.
   Stay out of the hunks of #8144 (1225-1290), #8046 (1339).
2. **C, one commentator on/off** (combined_book_screen.dart): measure on perf/reader-late-passes-btn-reader2 @ defe206010 against dev: lines built, UI-thread
   CPU, reaction. Only numbers — the fix, if any, belongs to btn-reader3 (write it into its note as a finding, no second branch).
3. D: who triggers each of the ~7 passes of the columns view after the first frame (name the setState/stream/notifier, file:line). A pass that changes
   nothing on screen is a candidate; same equality dump as in btn-comm2/eq.
Win rule as always: ≥20% AND ≥20 ms of a real user action on weak, or no PR. Quality first: the same screen, the same order, the same scroll position.
Result prbody/btn-comm3-fix, branch `perf/commentators-tab-same-chapter-btn-comm3`.

## COORDINATOR 24.12 16:45 — decision on F: design (b), an edit in text_book_bloc.dart is allowed
Read wip/fix-btn-comm3 btn-comm3/FINDINGS.md (576 ms per line click in בראשית for links that are already held). Go with (b), ONLY in `_onLoadAllLinksForIndices`
(and, if needed, one small helper next to `_isLinksWindowSufficient`); stay out of the hunks of the open PRs and prove it with merge-tree.
Skip only when ALL of these hold: no link load is running and none is pending; same book title; `_loadedLinksTargetBookTitlesSignature` AND `_appliedLinks?.signature`
are the all-targets signature; the loaded window covers the whole requested window exactly (start and end, no threshold); same load generation. Anything else → load as today.
Check by reading and by test:
- does the reader's own window load (shown targets) replace the all-target links after every click? Then the skip never happens and the two loads fight each other:
  count getBookLinksInRange for 5 clicks in one chapter in the real app, both visible. If so, say who starts the second load and why; do not change what is loaded.
- what must still reload: a link/commentator change by the user, library update, links refresh (`RefreshLinksForCurrentWindow`), personal links/notes added, a book with
  the same title from another source, workspace change, a failed load (`loadedLinks` false), links trimmed by `retainLines`.
- the waiting indicator: a skipped load must not leave `linksLoading` on, and must not hide it while another load runs.
Tests: 2 clicks in the same chapter = 1 read (fails on dev); each "must still reload" case = a new read. Equality: the commentators shown for ≥ 200 clicked lines
(בראשית, ברכות, משנה ברורה) are identical to dev, in the same order. Then C and D as above.


## HANDOVER 24.12 20:15 (the previous worker was stopped at 17:00Z by the usage limit; its container is gone, only what is pushed exists). Start here, do not start over.
The full progress log is claim-old/fix-btn-comm3-2412-3:CLAIM.md. NEW RULE for every unit: push the probe scenario, the measuring script and each finished TSV to wip BEFORE the next long run (two units lost two hours of measurements tonight).
Branch perf/commentators-tab-same-chapter-btn-comm3 @ 3adb3b453. wip/fix-btn-comm3 @ 98f721d23 has prbody-draft/BODY.md + VERDICT.md, all TSVs, comm3_c_test.dart, run_cd.sh, instrument_d.py.
Part F is finished (real app, 5 launches a side, medians): weak: link reads per row click 1 (2.95 s each) -> 0 in 16 of 20; process CPU 8,235 -> 5,250 ms; longest build 203 -> 88 ms; reaction 424 -> 299 ms. normal: reads 25 -> 0, widgets a click 15,460 -> 7,794, CPU 8,685 -> 5,550 ms.
LEFT: (1) push prbody/btn-comm3-fix with F NOW, from the draft (remove the CD part, "not tested: full suite, runs in CI"); so its QA can start; (2) then C and D (run_cd.sh) as numbers only, half an hour each at most; what is worth doing goes to a note for a next unit, not into this branch. The known limit (a row clicked while the chapter still loads) is written in the BODY as a limit.
