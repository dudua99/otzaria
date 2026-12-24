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
