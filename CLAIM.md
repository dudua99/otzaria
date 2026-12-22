claim fix-7945
2026-12-22T07:00:28Z worker 99-U8: per FIX.md + notes/7945.md -> prbody/7945-fix
wip: wip/fix-7945 (none yet)
next: read notes, recheck
2026-12-22T07:05:53Z heartbeat
instructions: FIX.md + notes/7945.md
wip: wip/fix-7945 46fa9c66dc
done so far: root cause found — resolveHtmlTextForSelection slices source lines injected rangesOnly (no visible markers) -> selection with shown commentary markers does not match -> HTML falls back to plain text, <small> (Rema) lost. failing test committed (selected_text_copy_test '#7945').
next: fix in _selectionSourceLine (inject visible markers + baseTitle when markers shown), suites, prbody
2026-12-22T07:09:33Z heartbeat: fix branch fix/copy-rema-small-7945 @ 98f37045a5 pushed (test 81182b81a6 fails on dev 2/68, passes 68/68). running: 61 related test files -j 1 on branch and ../base7945 (list: grep -rlE 'selected_text_copy|reader_paragraph_copy|copy_utils|selected_text_print|reader_selection_copy|context_menu_utils|link_anchor_markers' test)
next: counts, analyze/format/ui_lint, merge-tree, prbody
done: prbody/7945-fix d2fb6be (READY fix/copy-rema-small-7945 @ 98f37045a5)
