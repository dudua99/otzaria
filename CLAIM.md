claim seg8506
time: 2026-12-30T14:55:08Z
worker: 99-U1
plan: FIX.md + notes/pal30.md seg8506 (one row with tighter padding, joined two rows)

update 2026-12-30T15:09:18Z
wip: wip/fix-seg8506 e43c5ea7ce2759e7688726caf00615023ce588c2
instructions: FIX.md + notes/pal30.md section seg8506
done so far:
- branch fix/segmented-label-word-break-8493b = old 2 commits cherry-picked on dev 283ae3762 + test commit 9b4317afd + fix e43c5ea7c
- tight padding: at 318 panel (control 286, seg 71.5) normal leaves 47.5 < 48.8 'קטגוריה', tight 55.5 -> one row
- joined rows via _JoinedRows; segmented_control_test 16/16, panel narrow test 20/20
next: related suites branch vs dev, goldens, ui_lint, merge-tree, real shots (SHOTS.md), BODY/VERDICT
