claim: fix-re8247
time: 2026-12-26T20:46:44Z
worker: 00-W4
what: fix re8247 per its notes + FIX.md
wip: wip/re8247 482c04e5d354f34abcf02dcfd788a3287f04ef27
instructions: FIX.md + notes/re8247.md
done so far:
- branch fix/scrollbar-thumb-stable-on-estimate-8037-v2-v3 on upstream/dev, cherry-picked v2 test commit 88a6e851b (wip/re8247)
next: replace estimateOffsetToReveal/indexForScrollOffset with scrollDelta from ScrollUpdateNotification + ItemScrollController.anchor (laid-out children) at ScrollMetricsNotification; fix _carried edge snap (direction kept); add tests for both review points
