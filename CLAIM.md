claim fix-8074t
time: 2026-12-23T12:41:25Z
who: worker 99-U7
what: #8074 permission wording per notes/8074t.md
instructions: FIX.md + notes/8074t.md + notes/in/8074.md

heartbeat: 2026-12-23T12:51:15Z
wip: wip/fix-8074t 19ff7e7f3-amended (branch fix/startup-permission-wording-8074, 2 commits: test + fix)
done so far:
- test fails on dev (5 failing: labels_test x3, install_screen x2); passes on branch (94/94 of labels+install+runtime_prompt+startup_service)
next: test/plugins full on branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, real shots (permission list + install screen), BODY/VERDICT
