claim: fix-pdf8332
worker: 00-C
time: 2026-12-31T16:08:45Z
what: #8332 PDF reader selection takes the first letter of the next word (notes/dec31.md section pdf8332)
instructions: FIX.md + notes/dec31.md section pdf8332
wip: wip/fix-pdf8332 (none yet)
next: read 8332 notes + prbody/8332b-fix, reproduce in pdfrx selection
2026-12-31T16:13:28Z progress:
- lead 1: PDF reader itself has NO "report mistake" entry; pdfrx drag selection = nearest char rect (TextSelectionIndex.nearest, 8pt margin), end inclusive (getRangeFromAB) -> releasing in the word gap closer to next letter, or touching it, selects the next word's first letter. Fork Otzaria/pdfrx pinned b6f53307 packages/pdfrx/lib/src/widgets/pdf_viewer.dart _findTextAndIndexForPoint/_updateTextSelectRectTo.
- lead 2: PDF commentary panel (pdf_commentary_panel.dart) report -> same CommentaryContent as checked by 8332b.
next: native pdfium probe (Hebrew PDF, release points at word end / gap 25-75% / next letter) to prove lead 1
2026-12-31T16:21:00Z progress:
- PROVEN: pdfrx free drag = nearest char inclusive. Native pdfium probe (test/zz_probe in otzaria checkout, not committed): generated spaces are clamped to the preceding word, so 2.3pt of a 7pt gap sit next to the next letter -> selects it; 1pt into the next letter -> selects it.
- library branch pushed: dudua99/pdfrx fix/pdf-selection-caret-8332 @ b74f046 (test 197b606 fails on pin b6f53307: 'שלום ע' instead of 'שלום '; after fix 3/3 pass)
next: run pdfrx selection test files before/after (drag, hit_testing, memory, context_menu, text_selection_index), analyze; then otzaria side check (app selection code unaffected; local pin test), BODY/VERDICT NEEDS LIBRARY MERGE
