claim: qa-btn-search2
time: 2026-12-24T18:05:32Z
worker: 99-U10 (run started 18:04Z; not the author of btn-search2-fix or btn-nav-fix)
instructions: WORKER.md + QA.md + notes/btn-search2-qa.md (HANDOVER 24.12 20:15) + notes/btn.md section 0 + notes/round24.md
takeover-from: claim-old/qa-btn-search2-2412-3 (stopped 17:00Z by usage limit)
wip: wip/qa-btn-search2 (existing, head 9cca8ce70-based); combined branch perf/in-book-search-btn-search2-qa @ e637352af
next: setup env (flutter, engine, DB), rewrite probe scenario qa_search2_test.dart and push it to wip first
heartbeat: 2026-12-24T18:08:17Z
wip: wip/qa-btn-search2 19474dc86 (scenario qa-btn-search2/qa_search2_test.dart; copy to integration_test/action_probe/ of a worktree that has perf/action-probe-btn tool files uncommitted)
done so far:
- env: flutter 3.50.1 /root/flutter; probe env setup done; worktrees /root/comb (e637352af) /root/dev (6e4af49ce), both with tool files from origin/perf/action-probe-btn (6c34de0b1) uncommitted
- running: fetch_real_library.sh --with-index; prepare_native_build_dependencies
next: build probe comb + dev; run alternating normal x3 / weak x3 (actions: open search pane, first search פרוזבול, key 2..7); suites test/text_book test/search on comb and dev
heartbeat: 2026-12-24T18:19:08Z
done so far:
- comb probe build OK; scenario smoke on comb runs (first search cold 1,597 ms content, key 2 577 ms; numbers under build load, not used)
- merge-tree comb vs upstream/dev 50143c7e2 clean; vs PR 8046 7939 8120 7528 8160 8161 8162 8163 8164 clean
- running: dev probe build (/root/build_dev.sh), suite comb test/text_book test/search -j2 (/root/suite_comb.log)
next: alternating probe dev/comb normal x3 (warm 2), weak x3; suite on dev; BODY/VERDICT
heartbeat: 2026-12-24T18:23:08Z
running (long, ~1h45): /root/probe_run.sh (in wip qa-btn-search2/probe_run.sh) = probe dev vs comb alternating normal x3 (taskset 0,1, warm 2) then weak x3 (warm 1); suites comb/dev test/text_book test/search -j2 on cores 2,3 (qa-btn-search2/suites.sh)
heartbeat: 2026-12-24T18:38:11Z (loop)
heartbeat: 2026-12-24T18:40:54Z
done so far:
- normal dev_1 + comb_1 TSV pushed to wip (qa-btn-search2/); first search פרוזבול cold content 3,764 -> 2,195 ms, warm 2,303 -> 1,285
- format/analyze clean on the 8 changed files; ui_lint --check ok
running: /root/probe_run2.sh (wip qa-btn-search2/probe_run2.sh): normal dev_2..comb_3, then weak x3 on 4 actions; suites (comb then dev)
heartbeat: 2026-12-24T18:53:14Z (loop)
heartbeat: 2026-12-24T19:08:16Z (loop)
heartbeat: 2026-12-24T19:23:19Z (loop)
heartbeat: 2026-12-24T19:38:22Z (loop)
heartbeat: 2026-12-24T19:47:35Z
done so far:
- normal x3/side + weak x5/side done, TSVs in wip qa-btn-search2/; suites: comb 5772/5/0, dev 5761/5/0
- BODY draft ready (/root/out/BODY.md, not yet pushed); running extra key-3 weak samples (probe_run4.sh) — key 3 path unchanged, check it is noise
next: finish key-3 check, push prbody/btn-search2-qa (BODY+VERDICT)
heartbeat: 2026-12-24T19:53:25Z (loop)
done: prbody/btn-search2-qa 64a07ca (2026-12-24T19:55:51Z) READY; branch perf/in-book-search-btn-search2-qa @ e637352af unchanged
