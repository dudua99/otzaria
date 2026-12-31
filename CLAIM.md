claim: qa-segall8506
started: 2026-12-31T00:21:00Z
worker: 99-U9
what: segall8506 qa — rebuild branch fix/segmented-labels-all-controls on latest dev with 4 commits after #8506 merge, rerun tests, Refs #8493, BODY correction, real Windows shots, independent QA per QA.md
instructions: QA.md + notes/pal30.md sections qa8506all + segall8506 + QUEUE line
wip: (none yet)
done so far: -
next: fetch fix/segmented-labels-everywhere-8493 @ 562b02ce1, cherry-pick 4 commits on upstream/dev

update 2026-12-31T00:21:55Z:
wip: wip/qa-segall8506 f9dc677c4 (branch fix/segmented-labels-all-controls = upstream/dev aa70ad07f + 4 cherry-picks)
done so far: #8506 merged as rebased head + ypl commit db35a18ea (textOverflows requireIntactWords: options>2 && lines>1). Conflict in _labelFits resolved: keep maintainer helper, requireIntactWords: maxLabelLines > 1 (our intent: 2 options too).
next: run segmented_control_test + 20 related files branch vs dev; QA checklist; Windows shots
