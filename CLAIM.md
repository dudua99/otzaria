claim fix-7734
worker 00-W8, 2026-12-17T22:27:01Z
will do: FIX.md + notes/7734.md (caret jumps to next line start on click at end of hard-break line)
instructions: /tmp/FIX.md + notes/7734.md
wip: wip/fix-7734 (none yet)
next: setup flutter, reproduce with widget test
2026-12-17T22:39:45Z progress
wip: wip/fix-7734 0c5abf957 (branch fix/caret-hard-break-end-7734 on upstream/dev 796a8aa69)
done so far:
- repro: test a09f48d57 (rtl_text_field_line_end_tap_test, real font Rubik) 4 fail on dev: click >=20px past RTL line end -> engine gives offset after \r\n with affinity upstream -> caret at next line start. Test font (Ahem-like) hides it, so #5771 tests passed.
- fix 0c5abf957: _HardBreakController snaps collapsed upstream offset right after a hard break to before it; 10/10 pass
- suspected cause: Flutter 3.47.7->3.50 upgrade (df7df3ac1); verifying with mini project in scratchpad
next: related suites branch vs base, analyze, ui_lint, merge-tree, prbody
2026-12-17T23:01:38Z done: prbody/7734-fix 3e148f0e5b3b5534375c1620bf4b6c0625094c67 (branch fix/caret-hard-break-end-7734 @ c7dfa88b6a, READY)
