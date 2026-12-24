READY
btn-tabs2 QA (24.12, worker 99-U7, run 2 — continues the handover of the stopped run 1; not the author). Branch perf/tab-switch-rebuilds-btn-tabs2 @ 168c68a7e (unchanged in run 2; 168c68a7e = run 1's QA commit with 2 tests).
PR title: ביצועים: החלפת כרטיסיה אינה בונה מחדש את גוף המסך ואת כל הכרטיסיות שברצועה. Refs #1692.

The open question of the handover — 'switch tab 3' warm looked slower in run 1 (ui_block 75→86, reaction 180→192): NOISE, not real.
- normal A/B 6+6 alternating (branch first in half the pairs): reaction 142→158 p=0.16, ui_block 49→51 p=0.84.
- normal 4+4 with --warm 10 (44 samples/side): reaction 167→164 p=0.78, ui_block 61→59 p=0.89, max_build 34→33.
- pooled all normal A/B data (author ab3 + run 1 + run 2 + w10, 104/104): reaction 161→163 (+2 ms) p=0.66, ui_block 57→59 p=0.82. Per-launch spread (dev 148..188, branch 140..207) is far wider than the difference.
- ui_cpu_ms leans +3..6% on normal: it is the UI thread over the whole 15 s window (the app never gets quiet here), so I measured idle: --idle 30 after the switch, 3+3: dev 1,810 / 2,370 / 30 ms, branch 30 / 20 / 1,580 ms CPU per 30 s — no growth. RSS equal.
Weak 4+4 (--cpu weak): switch 15 warm reaction 391→310 (p<0.01), ui_block 229→194 (p=0.02), max_build 128→97, lag_run 41→31; switch 3 warm reaction 353→336, ui_block 219→210, max_build 174→113 (p=0.05). Nothing slower.
Normal switch 15 (w10): ui_block 72→59 (p=0.02), max_build 45→31 (p<0.01). Rebuilds exact: 4,291→3,441 / 4,302→2,766 / 6,846→3,757.

Quality (notes/btn.md §0), from run 1 (wip/qa-btn-tabs2): 15/15 new tests (2 fail on dev cd5783445); own tests: context menu "close to the right", middle click, click index and Ctrl click on a NOT rebuilt item act on the current strip; 20 strip pictures dev = branch byte-identical (widget renders). No stale case found.
QA.md §8: cost for everyone else — the new BlocListener compares currentTab/activePane only, no I/O; no DB reads on a switch. Second window / quick sequences: callbacks read TabsBloc state live, not the build's state.
Tests: 49 related files: branch 1,102 / 0, dev 1,100 / 2 (the two verification tests). Merged with current upstream/dev 1df534c09 (touches reading_tab_strip.dart: #7119 + pointer kind): merge clean, 1,111 / 0.
analyze + format clean on all touched files (also on the merged tree); ui_lint no new (run 1). merge-tree clean vs dev 1df534c09; vs 21 open PRs clean (run 1).
Raw data: wip/qa-btn-tabs2 run2/ (ab3-*, weak-*, w10-*, idle-* TSV, w10-summary.txt, scripts ab.sh/ab2.sh/idle.sh).
Local visual check: not needed (pictures identical); a 1-minute look at tab switching with 15+ tabs is enough.
