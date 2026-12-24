SCOUT DONE
btn-reader — partial unit: 4 reader actions measured on the real app (normal + weak), the tool's busy-loop proof done, one real lead with numbers; nothing implemented (no change met "safe + measured ≥20%" in this run). No branch, no PR.

Tool debt (notes/btn.md §7) — DONE: a deliberate 100 ms busy loop in `_stepFontSize` (local only) on the same build, 2 launches × 3 samples each side, normal:
  font bigger  reaction 90 → 185 ms, ui_block 29 → 104 ms, first frame starts @9-14 → @108 ms
  nikud toggle (control, untouched) reaction 89 → 95 ms, ui_block 35 → 36 ms
  → the probe shows the +100 ms in that action only. Raw: raw/X.tsv (without) raw/Y.tsv (with).

Tool gotcha found (fix suggested for perf/action-probe-btn, not pushed): run_action_probe.sh stamps the build with `git diff HEAD`, which ignores UNTRACKED files — the probe files themselves are untracked when taken into a worktree per §7, so an edit to a scenario or to integration_test/support/action_probe.dart does NOT rebuild and the old binary runs silently. Workaround: `rm build/linux/x64/profile/action_probe.stamp`. Fix: hash `git status --porcelain` + the untracked scenario/support files into the stamp.

Medians (cold+warm samples; normal = 2 launches × 3, weak = 1-2 launches; release v44, Xvfb, no GPU):
| action | reaction n/w | content n/w | ui_block n/w | widgets built (normal) |
|---|---|---|---|---|
| open text book (בראשית, from library) | 114 / 2919 | 585 / 4504 | 71 / 381 | 16,780-19,504 |
| open gemara (ברכות) | 110 / 2492 | 426 / 3181 | 58 / 525 | - |
| font bigger | 90 / 2111 | 90 / 2111 | 29 / 167 | 2,907-4,178 |
| nikud toggle | 89 / 2384 | 89 / 2384 | 35 / 99 | 2,857-2,872 |

Candidates looked at:
1. Plugin per-line sync (`syncReaderSectionForPlugins`, stripHtml + sha256 + 1 plugin event per changed line) — instrumented: build 0.1-0.5 ms + post-frame 0.2-0.6 ms per ACTION on normal → REJECTED (<1 ms; and skipping it when no plugin listens would change which events a plugin enabled mid-session gets).
2. Reader passes after the content is shown (THE LEAD, not implemented): opening a book emits TextBookLoaded 11 more times after Loading→Loaded (instrumented diff of props): divineNames, contentVersion ×3, shownCommentators ×2, heCategories, links+linksLoading, commentators loaded (groups/available/loaded/succeeded/rare), activeCommentators, linksLoading. Each passes `shouldRebuildReader` (all three listeners). Result: 179 line builds for 38 distinct lines (~4.7×). Cost AFTER the first content frame: normal 35-86 ms of UI build (median ~50) in 3-6 frames of 12-24 ms; weak 33-206 ms in frames of 70-103 ms — each over the 50 ms block budget. That is 35-45% of the open action's UI build. Why not now: the emitters are independent async completions in text_book_bloc.dart (open PRs #7939 #7528 #6319 #6220 #3036 touch it), and a widget-level skip of unchanged lines needs the line spec to carry every input without capturing stale closures — Y-PLONI's QA item 8 territory. Suggested next unit: make the reader tree select per field (e.g. the commentators menu reads `linksLoading` via `context.select` instead of the whole reader rebuilding), starting with linksLoading / heCategories / commentatorsLoaded passes, each with a build-count test (179 → ~76 line builds).
3. Per-line `BlocBuilder<SettingsBloc>` (188 on open, combined_book_screen.dart:3462) — no settings emission while reading in any measured action → no cost seen; not a candidate.
4. Reader cache extent — already 1 screen per side (palmoni5 0838ec479); not touched.

Ledgers: ACTIONS.tsv = 4 measured rows (m1-m4) + all 354 handler lines of the unit found by grep (not measured in this run). FILES.tsv = all 122 files with line counts; only 5 were (partly) read — the "read all lines" requirement of notes/btn.md §2 is NOT met by this run; the next btn-reader run should continue from FILES.tsv.
Reproduce: wip/fix-btn-reader @db57101 (scenario-reader_test.dart, probe diffs) + this branch; commands in BODY.md.
