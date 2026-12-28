claim: qa-8379
time: 2026-12-28T09:13:30Z
worker: 00-B
instructions: WORKER.md + QA.md + notes/new28.md section 8379
will: independent QA of prbody/8379-fix, branch fix/find-ref-rosh-daf-8379 @ 796630d78
wip: wip/qa-8379 (not yet)
next: setup flutter, check branch
progress 2026-12-28T09:20:44Z: new test fails on dev 68c5cad04 (3 of 5), passes on branch (5/5). Code review: fallback only when results empty; .first safe (requestIndex needs non-empty tail).
next: flutter test -j 1 test/find_ref on branch (/home/user/otzaria) and dev (/home/user/base); analyze/format/ui_lint; merge-tree vs open PRs; own edge queries (volume requirement + daf); prbody/8379-qa
progress 2026-12-28T09:30:45Z: test/find_ref branch +1340 ~6 -0; dev(+new test file) +1337 ~6 -3 (=1335 + 2 new pass, 3 new fail). analyze/format/ui_lint clean; merge-tree clean vs dev and PRs 8273 8297 8298 8306 8308 8364. Own edge queries (volume + daf, daf w/o number, daf+amud) OK.
running: flutter test -j 1 on the 27 non-find_ref test files importing find_ref, branch then base (logs /home/user/rel_*.log, local)
next: counts, then prbody/8379-qa; plan: READY but Fixes -> Refs #8379 (headline query "ראש בבמ" still needs SeforimAcronymizer data)
done: prbody/8379-qa  (2026-12-28T09:38:26Z) READY, Fixes->Refs
done: prbody/8379-qa 484ab66fa06dd8ae1044fe000ab4da34856a14de (corrects the line above, push of the result happened now)
