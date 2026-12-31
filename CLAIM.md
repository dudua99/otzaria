claim: fix-note8605
start: 2026-12-31T12:23:01Z
worker: 00-B
instructions: FIX.md + notes/dec31.md section note8605
plan: reproduce hover-on-note in tzurat hadaf, reuse text-view note popup
wip: wip/fix-note8605 bb4abae50
done so far:
- never built (fc0c3f11f: tap only). tests 7f27986ed (daf_target_test + daf_highlights_test), fix bb4abae50 (controller noteIdsAt/onNoteHover, view MouseRegion, strategy showPersonalNotesPreview)
- target+highlights tests pass 62/62
next: related tests branch vs base, ui_lint, merge-tree open PRs, real shots per SHOTS.md
heartbeat: 2026-12-31T12:32:53Z
- related tests: branch 748 pass/8 skip, base 745/8 (test/tzurat_hadaf + text_book_bloc_test + fixed_page_reader_responsive_test); new tests do not compile on dev (noteId/onNoteHover)
- ui_lint no new; merge-tree: new conflict only with #8510 (split of talmud_daf_view.dart)
next: real shots (check tzurat hadaf data availability on linux), then prbody
heartbeat: 2026-12-31T12:38:25Z
done: prbody/note8605-fix 396539a9c (READY, REAL SHOTS NEEDED: library v45 not published; v44 has no fixed_page tables). branch fix/daf-note-hover-8605 @ bb4abae50. shots harness on wip/fix-note8605 @ 990c845ad (integration_test/shots_8605_test.dart).
finished: 2026-12-31T12:50:45Z
