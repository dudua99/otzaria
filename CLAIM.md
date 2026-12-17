claim qa-7734
2026-12-17T23:02:32Z worker 00-A: QA of prbody/7734-fix (fix/caret-hard-break-end-7734 @ c7dfa88b6a) per QA.md + notes/7734.md
wip: wip/qa-7734 (none yet)
instructions: QA.md + notes/7734.md
next: setup flutter, verify test fails on dev
2026-12-17T23:14:53Z progress:
done so far: flutter 3.50.1 + libgtk-3-dev + rustup 1.99.0; new test file fails on dev (5 fail/6 pass), passes on branch 11/11.
finding: REGRESSION — End key on an EMPTY line (text 'a\n\nb', caret on empty line) moves caret to end of previous line on the branch (base: first End stays). Tap past line end and End on empty line give the same (offset-after-\n, upstream) value, so fix via an Action override for ExtendSelectionToLineBreakIntent (no move when extent line is empty).
next: implement + test, then related suites branch vs base.
2026-12-17T23:16:57Z pushed 517658489 (End-on-empty-line fix + 2 tests) to fix/caret-hard-break-end-7734 and wip/qa-7734. next: related suites (/tmp/related.txt = git grep RtlTextField|rtl_text_field|rtl_hard_break_workaround in test) branch vs base
2026-12-17T23:33:17Z done: prbody/7734-qa c762a5369a03526c9067ddfd0d5f222d285d9400 (READY; pushed 517658489 to fix/caret-hard-break-end-7734)
