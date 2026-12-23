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

heartbeat: 2026-12-23T12:55:50Z
running: flutter test -j 1 test/plugins on branch (log local); real-shot env set up (WPE, lunar libs, libjpeg), library v41 downloading; harness integration_test/shots_8074_test.dart (demo plugin archive from docs/plugin-sdk/examples/design-gallery with startup perms)
next: base test/plugins counts, linux build + shots before/after, push qa-shots/8074-real, BODY/VERDICT

heartbeat: 2026-12-23T13:17:36Z
branch test/plugins: +5141 ~17 -1 (root-only fs test); base run in progress; real shots: harness issue — install screen not shown on InstallPluginRequested, debugging

done: prbody/8074t-fix ab8ff6181 (READY; branch fix/startup-permission-wording-8074 4f01e633e; shots qa-shots/8074-real bd2b218e1) 2026-12-23T13:32:27Z
