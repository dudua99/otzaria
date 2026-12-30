claim srcalign8433
time: 2026-12-30T20:30:36Z
worker: 99-U9
instructions: FIX.md + notes/pal30.md section srcalign8433
next: read notes, reproduce
wip: wip/fix-srcalign8433 758f2854cb97cff2bbfcf257095f91dfd617f1c2 (branch fix/biography-source-label-bio29 + merge of upstream/dev 0c56c6f67)
done so far:
- probe with real fonts (Noto Sans Hebrew, Fluent, OtzariaIcons): head 89208c779 baseline diff 0 at scale 1.0/1.3, at 2.0 on windows platform label is 1.31 px lower (Row takes the label ICON baseline). 0d9fed546 (before alignment) on windows/compact density: 4.79 px = the maintainer's ~6 px picture.
next: center the row with ActionButton.inline (+chevron), links below in value column; tests with Rubik + icon fonts; real shots.
heartbeat: 2026-12-30T20:43:03Z
