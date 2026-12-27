claim fix-8327
time: 2026-12-27T11:52:39Z
worker: 00-W1
will: QUEUE row 8327 per FIX.md
instructions: FIX.md + QUEUE row 8327
wip: wip/fix-8327 (none yet)
done so far: -
next: read issue, reproduce
heartbeat: 2026-12-27T11:57:47Z
wip: wip/fix-8327 (test commit soon)
instructions: FIX.md + QUEUE row 8327
done so far:
- issue read (search API): side-pane heading search, "כא, ב"; only toc_navigator_screen uses filterTocEntriesForSearch
- v44 data: Shulchan Aruch / Mishnah Berurah TOC has ONE level (סימן only; seif is only in line heRef/line_ref), many Torah commentaries have פרק > פסוק
- design: comma-separated query -> last part whole-word on the entry, earlier parts whole-word on ancestors top-down; no-comma queries unchanged
next: failing test in test/text_book/toc_filter_test.dart (group issue #8327), then fix in toc_filter.dart
heartbeat: 2026-12-27T12:06:38Z
wip: wip/fix-8327 d8984e795 (test 01faf899f + fix; local fix commit message amended -> 4c2be5f11, same tree)
done so far:
- test fails on base expected; passes on branch (toc_filter_test 8/8)
- 200 real v44 books x plain queries: branch output in /opt/cmp (container-only), base run in progress
- timing on branch, Shulchan Aruch OC / Mishnah Berurah per keypress: median ~75-245us
next: diff base vs branch plain queries, test/text_book on both, analyze/format/ui_lint, merge-tree vs open PRs, result
heartbeat: 2026-12-27T12:20:46Z
final branch pushed: fix/toc-filter-heading-chain-8327 c390dc332 (2 commits on e34af2750)
done so far: plain queries identical base vs branch (4853 queries, 200 v44 books); timing plain within noise; related tests branch 189/189; ui_lint no new; merge-tree vs 61 open PRs no new conflict
running: related tests on base, then test/text_book on branch and base (logs /tmp/rel_base.log /tmp/tb_*.log, container-only)
next: write prbody/8327-fix (BODY.md + VERDICT.md)
heartbeat: 2026-12-27T12:34:23Z full test/text_book running (branch ~2650 tests so far), BODY drafted; next: counts -> prbody/8327-fix
heartbeat: 2026-12-27T12:50:21Z branch test/text_book 4165 pass ~1 skip 0 fail; base run in progress
done: prbody/8327-fix d5ad050fe (READY, branch fix/toc-filter-heading-chain-8327 c390dc332) 2026-12-27T12:53:32Z
