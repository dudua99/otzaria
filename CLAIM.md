claim: 2026-12-25T08:36:30Z worker 00-C
item: 8169 bug (new-issues sweep)
instructions: FIX.md + notes/in/8169.md
progress 2026-12-25T08:42:32Z: wip: wip/fix-8169-b dbc96b595 (= branch fix/commentator-preview-fixed-title-8169 pushed). test b1e89d8fc fails on dev (title y 152->24 after scroll), fix dbc96b595 16/16. root c072706ef.
next: related suites branch vs base (tests importing link_context_menu_entry / commentator_links_preview / commentators_menu), analyze, ui_lint, merge-tree vs open PRs (#8114), prbody
progress 2026-12-25T08:57:32Z: FINAL branch fix/commentator-preview-fixed-title-8169-b b4964d523 (test b1e89d8fc + fix; old fix/...-8169 dbc96b595 superseded: conflicted with #8114). related 26 files: branch 627 pass, base 626 pass. analyze/format/ui_lint clean. merge-tree: no new conflict.
next: real-app shots per SHOTS.md (or REAL SHOTS NEEDED), then prbody/8169-fix
progress 2026-12-25T09:00:30Z: real-app shots: env via tool/perf_probe/setup_linux_probe_env.sh (origin/perf/action-probe-btn) done; library v44 via fetch_real_library.sh --with-index running; app worktree /root/w/app (upstream/dev 4aa139ccd) + local harness integration_test/shots_8169_test.dart (not committed); building debug.
next: BEFORE run (upstream/dev), AFTER run (cherry-pick b4964d523), push qa-shots/8169-real, prbody/8169-fix
done: prbody/8169-fix 0f820e80e (2026-12-25T09:12:08Z) READY — branch fix/commentator-preview-fixed-title-8169-b b4964d523, shots qa-shots/8169-real 211fa0eab
