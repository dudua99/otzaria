claim qa-strict8594 2026-12-31T21:25:57Z worker 00-A
instructions: QA.md + notes/dec31.md section strict8594
heartbeat: 2026-12-31T21:30:18Z
done so far: diff of PR #8594 (6584a7626, base aa70ad07f) read; order persisted as one JSON list (UserStateListRepository), bloc mutate by id; merge-tree vs dev b4d907044 clean.
running: related tests -j 1 on branch (worktree pr-8594) and on dev: test/widgets/lists test/workspaces test/bookmarks test/history + compact_list_contract, personal_tools_responsive, title_bar_flyout, workspace_mutation_restore_state, move_selected_tabs_to_workspace
next: adversarial tests (drag during search/rename, delete in other window during drag, self drop, 1/2/60 items, RTL/LTR), then prbody/strict8594-qa
heartbeat: 2026-12-31T21:40:01Z running related tests branch then dev (rust 1.99 toolchain repaired: cargo missing)
heartbeat: 2026-12-31T21:55:04Z (loop)
done: prbody/strict8594-qa 9f0716b18 (2026-12-31T22:06:16Z); extra tests wip/strict-8594 ed2439b21
