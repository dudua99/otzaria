claim fix-segall8506 by worker 99-U9 (started 19:59Z)
instructions: FIX.md + notes/pal30.md segall8506
wip: wip/fix-segall8506 aa5d16981 = branch fix/segmented-labels-everywhere-8493 (dev a86a2b2a5 + merge of PR head 4d82c54b6 + 2 commits)
done so far:
- inventory of 70 call sites (file:line, options, flag, maxLines, labels): in prbody later / script in CLAIM history
- shared rule in AppSegmentedControl (non-flag path): labels fit -> exactly as before; else tight -> joined rows -> one option per row; if even one per row is cut -> today's layout + tooltip. 2 options: widest word measured too.
- tests: segmented_control_test 18/18 (2 new fail on dev and on 4d82c54b6; 4 old adapted, reasons in commit)
next: related tests branch vs dev (settings, page shape narrow, white_selected, dialogs); TABLE.tsv with real font (Liberation Sans = Arial metrics; Segoe UI not on Linux); caching of measurement (step 4); real screenshots (qa-shots/segall8506-real) per SHOTS.md
heartbeat: 2026-12-30T19:59:21Z
done: prbody/segall8506-fix READY (real shots needed) branch fix/segmented-labels-everywhere-8493 @ 562b02ce1 2026-12-30T20:13:47Z
