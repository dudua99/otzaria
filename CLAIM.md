claim: qa-re8247
time: 2026-12-26T22:23:38Z
worker: 00-B
item: independent QA of prbody/re8247-fix (fix/scrollbar-thumb-stable-on-estimate-8037-v2-v3 @ 360cd0e758)
instructions: WORKER.md + QA.md + notes/re8247.md
wip: none yet
next: read QA.md + notes/re8247.md, check out the branch
heartbeat: 2026-12-26T22:34:48Z
done so far:
- flutter 3.50.1 at /home/user/flutter; needs apt libgtk-3-dev for native test build
- step 1: component test file: branch 84/84; on upstream/dev 29ee380c6 lib: 14 fail; on old #8247 lib (5b6748912): 2 fail (the two review tests) -> matches author
next: read new tests, write own adversarial tests (top-edge reversal, separated list, cost), related suite base vs branch
heartbeat: 2026-12-26T22:38:31Z
- own adversarial tests (test/qa_tmp/qa_re8247_test.dart, not committed; copy in wip/qa-re8247): 18 cases (4 height modes x reverse x separated: thumb never against motion, estimate-only keeps top, ends physical; pinned thumb drag reaches end; tap+wheel same frame). branch 18/18, base 15 fail, #8247 lib 1 fail (review reversal)
next: related suite -j 1 branch vs base
heartbeat: 2026-12-26T22:40:51Z
- format/analyze clean, ui_lint 0 new, merge-tree vs dev 29ee380c6 clean; of upstream PRs >=7800 only closed #8119/#8247 touch the file
- cost: computeItemPositions 1 call per metrics notification (1/frame), ~35 us debug JIT with 6 children
- running: /tmp/runsuite.sh on /home/user/otzaria and /home/user/base (248 related files from /tmp/related.txt, -j 1) -> /tmp/suite-*.log
next: compare counts, write prbody/re8247-qa
heartbeat: 2026-12-26T22:59:50Z (suites at ~3160/4130)
done: prbody/re8247-qa cceb095c2cd3819bcc75ae56d900a0bb51f7f48b (READY, no fix commits; own tests in wip/qa-re8247) 2026-12-26T23:09:43Z
