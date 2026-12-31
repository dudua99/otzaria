claim: qa-winsem30
time: 2026-12-31T08:37:13Z
worker: 00-D
instructions: QA.md + prbody/winsem30-fix + notes/pal30.md section qa3012b
next: read fix (3 branches a/b/c), verify each
heartbeat: 2026-12-31T08:39:07Z
done: reviewed diffs a/b/c; (a) matches Flutter CheckboxListTile (internalAddSemanticForOnTap:false). fail-on-dev aa70ad07f: a state_rows 1/-6 + plugin_group_dialog 24/-1; b panel_open_handle 0/-1; c nav_toggle 3/-1 + app_virtual_window_frame 5/-1
running: branch tests + related suites in worktrees /home/user/qa_a qa_b qa_c
next: related suites branch vs base, other platforms reasoning, merge-tree, BODY/VERDICT
heartbeat: 2026-12-31T08:41:54Z
done: merge-tree vs 45 open PRs: only #8583 (ours) conflicts for a (find_ref_panel) and c (nav_side_panel), as producer said; dev unchanged aa70ad07f. Twins search: no Semantics with button:true + checked/toggled left; tools_management_panel selection rows keep a separate unnamed Checkbox node (not this bug). MSAA in CI: producer retried 6x, bridge never opened; not repeated.
running: /tmp/qw_run.sh (branch suites) + /tmp/qw_base.sh (base suites)
next: counts, BODY/VERDICT prbody/winsem30-qa
heartbeat: 2026-12-31T08:44:29Z
done: QA test commit 32de38c88 on fix/switch-row-state-screen-reader (find-ref selection-mode row: checkbox not button; fails on dev, passes on branch). analyze/format clean on a.
running: suites (branch/base)
next: counts, analyze b/c, ui_lint, BODY/VERDICT
heartbeat: 2026-12-31T08:51:45Z
done: a branch 685/0 (incl. QA test) vs dev 677/0 (dev without new tests); b branch 173/0 vs dev 172/0; ui_lint a,b exit 0 no new; analyze/format a,b clean
running: c branch + base suites
next: c counts, BODY/VERDICT prbody/winsem30-qa
heartbeat: 2026-12-31T08:59:03Z
done: c analyze/format/ui_lint clean; BODY draft in container
running: c suites (pdf tests slow)
next: fill c counts, push prbody/winsem30-qa
done: prbody/winsem30-qa 03fae80f7 (a @ 32de38c88 +QA test, b @ 97e5a0517, c @ 8b2f6d7ec)
