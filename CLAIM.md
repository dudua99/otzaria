claim: fix-selmark8484
time: 2026-12-29T20:28:39Z
worker: 99-U9
instructions: FIX.md + notes/new29d.md section selmark8484 + notes/in/8484.md
wip: wip/fix-selmark8484 17d240849 (on dev bcaafd11b)
root cause: lib/widgets/smart_text/selection_fill_text.dart: only AppSurfaces.permanentMark span backgrounds are painted under the selection (#6756/c9b198ec3 and later); book backgrounds (docx w:highlight -> <span style="background-color:yellow">, inline_html_document -> TextStyle.background) are painted with the glyphs over the selection, opaque -> selection invisible
done so far:
- failing test 240121301 test/widgets/smart_text/book_background_selection_visible_test.dart (dev: 4024 yellow pixels left after selectAll)
- fix 17d240849: every span background except searchHitCurrentBackground (#2198) goes into the background layer under the selection; mask only for the mark
- link_mark_selection_visible_test + search_highlight_selection_visible_test pass
next: related suites branch vs dev (test/widgets/smart_text test/text_book test/tzurat_hadaf + importers of selection_fill_text), merge-tree vs open PRs (#7669), real shots per notes/linuxshots/SHOTS.md (docx personal book with Word highlight, select text, before/after) -> qa-shots/selmark8484-real, then branch fix/selection-over-book-background-8484 + prbody/selmark8484-fix
heartbeat: 2026-12-29T20:32:55Z
heartbeat: 2026-12-29T20:43:59Z final branch fix/selection-over-book-background-8484 @ 7814cd4ae (test c95be3a32 + fix; tree == wip); merge-tree clean with #7669 after keeping the text setter as on dev; related suites running (test/widgets/smart_text test/text_book test/tzurat_hadaf + 16 importers) branch vs dev
done: prbody/selmark8484-fix 7ffb7b6; branch fix/selection-over-book-background-8484 @ 4c44674d4 (READY, REAL SHOTS NEEDED) 2026-12-29T20:59:52Z
