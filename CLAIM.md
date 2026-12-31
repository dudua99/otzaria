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

update 2026-12-31T00:29:14Z:
wip: wip/qa-segall8506 575d87442
found: cache key of _fitOf lacked letterSpacing/wordSpacing/lineHeight/bold/locale -> maintainer test 'הריווח הצר נמדד גם עם ריווח אותיות מנגישות' failed in suite order. Fixed (450062aea test, 8ccee9a72 fix). Maintainer test 'תווית מקטע קטועה בשל ריווח נגישות ניתנת לקריאה בריחוף' adapted (575d87442): 2-option label that fits alone in a row is now whole (intended rule), cut+tooltip kept for a label too long even alone.
running: /root/segtests.sh (related 23 files branch vs dev)
next: compare suites, QA checklist (keyboard/semantics/flicker), Windows shots of VERDICT places, BODY correction (Refs #8493, continues #8506)

update 2026-12-31T00:34:23Z: suites 23 files: branch 300 pass/2 skip, dev 296/2. merge-tree dev clean; no open PR 84xx-85xx touches segmented_control/overflow_tooltip_text. Windows probe run 52871323981 (tmp/seg8506-run2): 9 sites x widths 200-480 x scale 1.0/1.3, before=dev aa70ad07f after=575d87442, out branches tmp/seg8506-out-*-52871323981.
next: read table-before/after.tsv, write BODY (Refs #8493, continues #8506) + VERDICT, push prbody/segall8506-qa; push branch fix/segmented-labels-all-controls

takeover: 2026-12-31T07:53:15Z from 28eb104e620bf1648bf83d584bee50bcd9f54f6c (worker 00-F)

update 2026-12-31T08:01:06Z (00-F):
wip: wip/qa-segall8506 e25f43b7c
found: _fitCache did not clear on fontsChange (system fonts loaded by FontLoader under the same family name, app_fonts.dart) -> stale measure; test c00946a42 fails before, fix pushed. segmented_control_test 22/22.
next: rerun 23 related files branch vs dev, write BODY+VERDICT, push prbody/segall8506-qa

done: prbody/segall8506-qa 8b9ebb4, branch fix/segmented-labels-all-controls @ e25f43b7c (00-F 2026-12-31T08:09:08Z)
