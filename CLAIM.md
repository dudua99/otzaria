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
