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
