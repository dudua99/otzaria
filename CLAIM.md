claim: fix-re8247
time: 2026-12-26T20:46:44Z
worker: 00-W4
what: fix re8247 per its notes + FIX.md
wip: wip/re8247 482c04e5d354f34abcf02dcfd788a3287f04ef27
instructions: FIX.md + notes/re8247.md
done so far:
- branch fix/scrollbar-thumb-stable-on-estimate-8037-v2-v3 on upstream/dev, cherry-picked v2 test commit 88a6e851b (wip/re8247)
next: replace estimateOffsetToReveal/indexForScrollOffset with scrollDelta from ScrollUpdateNotification + ItemScrollController.anchor (laid-out children) at ScrollMetricsNotification; fix _carried edge snap (direction kept); add tests for both review points
heartbeat: 2026-12-26T21:03:56Z
done so far:
- wip/re8247 360cd0e758697469dce03a5ef49229f4fca3ffda: test commits (v2 tests + 2 review tests) + new fix; scrollbar test file 84/84 on branch
next: run the 2 review tests on v2 head 5b6748912a (expect fail), test file on dev (count fails), related suites branch vs base, ui_lint, conflicts, BODY/VERDICT
heartbeat: 2026-12-26T21:20:34Z (loop)
heartbeat: 2026-12-26T21:35:37Z (loop)
heartbeat: 2026-12-26T21:50:40Z (loop)
heartbeat: 2026-12-26T22:05:42Z (loop)
done: prbody/re8247-fix 249d665c52240b138d5c6979e5f178dcf00dd0ca (branch fix/scrollbar-thumb-stable-on-estimate-8037-v2-v3 @ 360cd0e758) 2026-12-26T22:16:05Z
