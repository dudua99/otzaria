claim: qa-8086q
time: 2026-12-23T12:58:18Z
worker: 99-U8
instructions: QA.md + notes/new2312c.md section 8086q + notes/8086a.md + prbody/8086a-fix
what: independent QA of prbody/8086a-fix (fix/find-ref-eiger-talmud-work-8086 @ 88d9952b9)
wip: none yet
next: read QA.md, 8086a result, set up flutter + v44 DB

update 2026-12-23T13:00:25Z: flutter 3.50.1 at /tmp/w/flutter, v44 DB /tmp/w/db/seforim.db, branch checked out as qa in /home/user/otzaria. next: real-DB harness dev vs branch

update 2026-12-23T13:05:23Z: harness /tmp/w/qa/zz_qa_8086q_harness_test.dart (temp, copied to test/find_ref in branch + /tmp/w/base worktree of upstream/dev 5d9aabf), queries /tmp/w/qa/queries.txt (329), typing.txt (20). apt libgtk-3-dev needed for flutter test native hooks. next: run harness base vs branch (+QA_ROOT_PREFIX single-root sim)

update 2026-12-23T13:12:05Z: runs done: base/branch x norm/root (/tmp/w/qa/*.jsonl, cmp.py). norm: 0 lost, 2 added (1 noise: מהרם נדרים -> מהר"ם חריף על ביצה סימן ט heading at #1). root-sim: 0 lost, 24 added in 11 q. next: timing rerun + typing perf

update 2026-12-23T13:16:15Z: pushed QA test commit eeacfd6 on fix/find-ref-eiger-talmud-work-8086. timing: full warm +2..4ms median (2 runs), typing no diff. next: fail-on-base, suites branch vs base, merge with #8068/#8014, analyze/format/ui_lint, merge-tree, prbody

update 2026-12-23T13:16:48Z: fail-on-base: whole_talmud test -2/4 on dev 5d9aabf (the 2 author tests), +4 on branch. fixture of acronym test = real v44 paths (checked). RUNNING suites -j1 branch then base (list /tmp/w/qa/tests.txt)

update 2026-12-23T13:29:31Z: suites -j1 (91 files): branch 1449/~6/-0, base 1445/~6/-0. next: combined merge with #8068 + #8014, analyze/format/ui_lint, merge-tree

done: prbody/8086q-qa de02d5d3eaabed8459cbbdd79915b6f676a2fff2 (2026-12-23T13:43:26Z, 99-U8); branch head eeacfd6f0
