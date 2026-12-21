claim fix-7961b
started: 2026-12-21T22:22:04Z
worker: 99-U10
instructions: FIX.md + notes/7961b.md + prbody/7961r-shots:REPORT.md
wip: wip/fix-7961b (none yet)
next: read notes, write failing tests for A (end-of-book clamp) and C (search jump re-measure)

heartbeat: 2026-12-21T22:26:22Z
wip: wip/fix-7961b a42723c51
done so far:
- test 2c018df06 test/text_book/view/combined_view/jump_target_location_test.dart: base 2 pass 4 fail, branch 6/6
- fix a42723c51 LineScrollController._measure: landed target kept (edge incl. intraLineFraction, end-of-book clamp, persists until its edge moves); captureAnchor returns it
next: related suites -j1 branch vs base (tests importing line_scroll_controller / text_book view), analyze/format/ui_lint, merge-tree, real shots (A ערכין לד, C והאופה) or REAL SHOTS NEEDED marker

heartbeat: 2026-12-21T22:41:29Z
wip: wip/fix-7961b e47fc59ed (tree = local fix/jump-location-target-7961 @ 9472d27a1: STACKED on our PR #7995 branch fix/alt-arrow-landed-segment-7261 @ 29622028f, which adds LineScrollController._landed)
key findings: real app A path = tab opened at index via initialScrollIndex (no _run) -> needs openedAt(); C = _restsAt ignored intraLineFraction
done so far:
- test fe013c06b jump_target_location_test.dart: upstream/dev 2 pass 6 fail, 29622028f 2 pass 6 fail, branch 8/8
- fix 9472d27a1 (line_scroll_controller.dart + text_tab.dart openingReadingAnchor -> lines.openedAt)
- real-app env ready (WPE /opt/wpe-sdk, ~/shotwt worktree, harness = wip/shots-7961r shots_7961r_test.dart, v44 db+index)
next: suites -j1 branch vs 29622028f, AFTER shots SCEN=AC (BEFORE = qa-shots/7961r-real @ 02a677281), BODY/VERDICT

heartbeat: 2026-12-21T22:53:09Z
wip: wip/fix-7961b 17612ba64 (tree = fix head 845e9e259, stacked on 29622028f)
done: real shots qa-shots/7961-real @ 3aca4392d (A: דף לד. / 1239, C: דף עד: / 1853), analyze/format/ui_lint clean, merge-tree clean
running: suites -j1 in ~/shotwt (branch) and ~/base7995 (list: tests importing line_scroll_controller/reading_position + combined_view + utils + tabs)
next: counts -> BODY/VERDICT (draft ready), push fix/jump-location-target-7961 + prbody/7961b-fix

heartbeat: 2026-12-21T23:32:27Z
wip: wip/fix-7961b 98172b43a (tree = fix head b5ca84544, stacked on 29622028f)
done: fixed 2 regressions found by suite (simple_text_viewer anchor precision; #3708 whole-book-on-screen); shots final qa-shots/7961-real @ 106d8abf0; base 29622028f suite: 3115 pass 1 skip 3 helper-load errors
running: final branch suite in ~/shotwt (/tmp/b61.log)
next: counts -> push fix/jump-location-target-7961 (b5ca84544) + prbody/7961b-fix
done: prbody/7961b-fix 68b36eb732bd5b620df213a1c3d5311dc3435f2a (2026-12-21T23:55:28Z) READY; branch fix/jump-location-target-7961 @ b5ca84544 (stacked on #7995 29622028f)
