claim: fix-7384u
claimed by worker 00-C (19:23Z)
heartbeat: 2026-12-17T19:49:50Z
instructions: FIX.md + notes/7384u.md
wip: wip/fix-7384u 1f638d4d5 (test + fix; branch suite 261/261 pass)
done so far:
- Flutter 3.50.1 (CI version) + apt libgtk-3-dev (needed by super_native_extensions native build)
- only buildCommentaryContextMenu (lib/utils/ui/context_menu_utils.dart) shows BOTH rows on dev (callers: commentary list text view, PDF commentary panel, LinksListView text+PDF). #7539 adds 2nd row in page-shape commentary column; #7704 adds an icon button (not a menu row) to floating preview.
- design: buildReportMenuEntry() in lib/book_common/utils/reader_context_menu.dart: row 'דווח' with children 'על טעות בספר'/'על יעד הקישור', unavailable one disabled, null if none
- new test fails on base 3/4 (verified)
next: real shots running (integration_test/shots_7384u_test.dart, local only; BEFORE build at upstream/dev e9d50c3de, log /tmp/run_before.log); then AFTER on branch; base suite 258 pass/3 fail (new test), branch 261/261; p7539/p7704 patches made in /tmp; then BODY/VERDICT
done: prbody/7384u-fix 15c26671bd228fa7aff829a50486d1d3c83f280e (2026-12-17T20:04:37Z); branch feat/unified-report-menu-7384u 1f638d4d5; shots qa-shots/7384u-real 44c8e36b9
