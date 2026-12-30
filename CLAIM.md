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

update 2026-12-30T15:13:12Z
- tests + fix pushed to wip/fix-seg8506 e43c5ea7c; ui_lint no new; analyze/format clean; merge-tree: only #8506 itself conflicts (this branch replaces it)
- running: related suites branch vs dev (/tmp dirs list: test/widgets settings text_book design_system goldens search reports tools/calendar theme personal_notes attached_libraries navigation)
- running: real shots BEFORE (dev 283ae3762) with harness integration_test/shots_seg8506_test.dart (local; based on prbody/heads8496-shots harness; opens ברכות page shape, gear key reader-page-shape-settings, scope tile, drag ResizableDragHandle to ~260)
next: AFTER shots, push qa-shots/seg8506-real, BODY/VERDICT
heartbeat: 2026-12-30T15:24:44Z (loop; running related suites branch+base: flutter test -j 1 on dirs in CLAIM)

update 2026-12-30T15:32:13Z
- shots done: qa-shots/seg8506-real a6bc46135, report prbody/seg8506-shots 0a3b0c3ac
- local branch rebuilt: 3abfec60b (test, now incl. white_selected_test) + bc8132f83 (fix), same lib as e43c5ea7c
- suites still running (branch/dev), both have the same 2 root-permission failures so far
next: finish suites, rerun test/settings on branch (files swapped briefly during run), push fix/segmented-label-word-break-8493b, prbody/seg8506-fix
heartbeat: 2026-12-30T15:35:05Z suites still running
heartbeat: 2026-12-30T15:39:49Z (loop; running related suites branch+base: flutter test -j 1 on dirs in CLAIM)
heartbeat: 2026-12-30T15:54:52Z (loop; running related suites branch+base: flutter test -j 1 on dirs in CLAIM)
heartbeat: 2026-12-30T16:03:30Z (suites running; OOM killed 2 runs at ~16:03, restarted with fewer in parallel)
heartbeat: 2026-12-30T16:09:55Z (loop; running related suites branch+base: flutter test -j 1 on dirs in CLAIM)
heartbeat: 2026-12-30T16:24:58Z (loop; running related suites branch+base: flutter test -j 1 on dirs in CLAIM)
heartbeat: 2026-12-30T16:35:12Z (branch suite rerun split: /home/user/otzaria settings..goldens, /tmp/w/sa search..navigation)
heartbeat: 2026-12-30T16:40:01Z (loop; running related suites branch+base: flutter test -j 1 on dirs in CLAIM)
heartbeat: 2026-12-30T16:55:04Z (loop; running related suites branch+base: flutter test -j 1 on dirs in CLAIM)
heartbeat: 2026-12-30T17:10:08Z (loop; running related suites branch+base: flutter test -j 1 on dirs in CLAIM)
done: prbody/seg8506-fix cb552ded27e871cafc0b977c7278d2d6623d8957 (2026-12-30T17:11:31Z); branch fix/segmented-label-word-break-8493b @ bc8132f83; shots qa-shots/seg8506-real a6bc46135
