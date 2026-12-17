claim fix-7664b
2026-12-17T22:46:49Z worker 00-C: 7664b per FIX.md + notes/7664b.md -> prbody/7664b-fix
instructions: FIX.md + notes/7664b.md
wip: wip/fix-7664b (none yet)
next: read notes + PR #7709 branch
2026-12-17T22:51:19Z progress
wip: wip/fix-7664b cdb75dca7 (on fix/settings-tile-narrow-stack-7664 ef39ee830, fast-forward)
done so far:
- option (a): switch stays beside text; below 276 the row drops the leading icon, title 2 lines; stacking + disabled-grey of round 1 removed; segmented part of round 1 kept
- tests a647811e9: on ef39ee830 7 pass 4 fail; on cdb75dca7 11/11
next: suites (round-1 file list) branch vs ef39ee830, ui_lint, real shots 220/252/300/350 (BEFORE=ef39ee830 AFTER=cdb75dca7, also dev), prbody/7664b-fix
2026-12-17T23:33:45Z progress: wip/fix-7664b 73a4a8a70 (3rd commit: title up to 3 lines in narrow host); shots qa-shots/7664b-real 97e4dd0b254834cd6a27b712b69f80162846c908; next: push branch fast-forward + prbody/7664b-fix
2026-12-17T23:34:43Z done: prbody/7664b-fix 50821ba076057bc32c4476713a272e9a561f0b3f (branch fix/settings-tile-narrow-stack-7664 @ 73a4a8a70; shots qa-shots/7664b-real 97e4dd0b2)
