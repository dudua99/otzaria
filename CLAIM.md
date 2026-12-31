claim: fix-hl8552
worker: 99-U1
started: 2026-12-30T19:44:36Z
instructions: FIX.md + notes/pal30.md section new30e (hl8552) + public issue #8552
next: read issue, reproduce on dev with the real reader
heartbeat: 2026-12-30T19:47:49Z
wip: wip/fix-hl8552 45ffc6f00 (integration_test/hl8552_probe_test.dart + .github/workflows/tmp_hl8552.yml)
done so far:
- Windows run on tmp/hl8552-run1 (dev c567e25e6, full app, v44, profile): matrix of in-book search cases; results pushed by the job to tmp/hl8552-out-<run_id>
next: read the matrix; NOT REPRODUCED table or fix
heartbeat: 2026-12-30T19:55:17Z run 52826874609 at the probe step
heartbeat: 2026-12-30T20:04:44Z run1 detector missed RichText subclasses (0 everywhere, invalid); run2 tmp/hl8552-run2 wip b543a464b
heartbeat: 2026-12-30T20:12:31Z run 52829684158 probe step
heartbeat: 2026-12-30T20:27:45Z
findings run2 (tmp/hl8552-out-52829684158 log-dev.txt): after navigating to a result the reader has hits>=1 in every case (plain, typed, 7 options, two words, advanced, combined). One gap: after switching tabs + next -> line 277 ('יין') hits=0. run3 tmp/hl8552-run3 (wip 3245fbaa6) walks 12/14 results with line text.
next: read run3; NOT REPRODUCED table or a concrete failing line
heartbeat: 2026-12-30T20:33:53Z run3 52833622671 building
interrupted: 20:50Z run time limit (3h) reached; unit not finished. REPRODUCED on dev c567e25e6 (not "not reproduced").
wip: wip/fix-hl8552 0ba011ab9 (integration_test/hl8552_probe_test.dart = real app matrix on Windows, .github/workflows/tmp_hl8552.yml = push tmp/hl8552-run* to run it, test/tmp_hl/hl_probe_test.dart = unit reproduction; NONE of these go to a PR)
instructions: FIX.md + notes/pal30.md new30e (hl8552)
done so far:
- Real app on Windows, library v44, dev c567e25e6 (runs 52829684158, 52833622671; logs in branches tmp/hl8552-out-52829684158 and tmp/hl8552-out-52833622671, file log-dev.txt): שו"ע יו"ד split view + 4 commentators. Option matrix (plain, typed in the pane, after tab switch, 7 word options, two words, advanced, combined view): after navigating to a result the text IS highlighted (hits>=1).
- THE GAP (matches the report): typing in the in-book pane runs the SIMPLE search with wholeWord=false. Query 'יין': the pane lists lines 8, 42, 97, 128 (they contain only "דהיינו"), and the reader shows NO highlight there (hits=0, WALK lines in log-dev.txt of run 52833622671). Lines with "עיין/ועיין" are highlighted.
- Root cause (unit, test/tmp_hl/hl_probe_test.dart): the list uses buildLiteralPattern('יין', wholeWord:false) (lib/search/utils/literal_search_pattern.dart, via searchInContent in lib/text_book/utils/section_search_utils.dart:1049), whose source folds the final letter: (?:י..י..ן)|(?:י..י..נ) -> matches "יינ" inside "דהיינו". The reader highlight (_visitSearchHighlights in lib/utils/text/text_manipulation.dart with partialWordMatch=true, from reader_line_spec.dart partialWordHighlight=literalPartialWordMatch) uses the engine highlight pattern without that fold -> highLight('ושוטה דהיינו', 'יין', partialWordMatch:true) = [] while 'ועיין' -> [יין].
- So: any query ending in a final letter (ך ם ן ף ץ), simple in-book search, whole word off: results whose match is the regular-letter form mid-word are listed but never highlighted.
next:
1. git log -S on the final-letter fold in buildLiteralPattern / the otzaria_search literal builder (when was it added, deliberate?) and on partialWordHighlight (which commit made the reader highlight partial matches) -> root-cause commit.
2. Failing test first (commit 1): highLight / reader line for 'יין' on 'דהיינו' with partialWordMatch must highlight exactly what searchInContent lists (same line -> same ranges).
3. Fix at the root, smallest: for partialWordMatch (simple literal search) the highlight should use the SAME literal pattern as the list (buildLiteralPattern(query, wholeWord:false).regExp, e.g. through the existing userRegex path of _CompiledHighlightPattern), so list and highlight cannot diverge; or, if maintainers prefer, drop the fold from the partial list pattern (decision: does 'יין' partial mean also 'יינ' mid-word?). Check twins: commentary_list_base/commentary_list_items/page_shape simple_text_viewer/combined_book_screen use literalPartialWordMatch too.
4. FIX.md steps 4-8 (tests branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, real-app shots: reuse integration_test/hl8552_probe_test.dart on Windows with the walk of 'יין').

takeover: 2026-12-31T07:43:04Z from 83fc48a (worker 00-G)
heartbeat: 2026-12-31T07:47:53Z (00-G)
wip: wip/fix-hl8552-b 10e5b4d4a (new branch from dev aa70ad07f: fix/in-book-partial-highlight-final-letter-8552)
done so far (00-G):
- reproduced on dev aa70ad07f with the unit probe; root cause a6626a878 (#1546, fold added only to buildLiteralPattern)
- commit 1 test (literal_search_pattern_test '8552') fails on dev; commit 2 fix: literalPartialRegularLetter shared rule + _withPartialRegularLetter alternative in _resolveHighlightPattern for partial (3 sites). literal_search_pattern_test 32/32.
next: related tests branch vs base, analyze/ui_lint, merge-tree, BODY/VERDICT -> prbody/hl8552-fix
heartbeat: 2026-12-31T07:49:33Z real-app Windows probe on the fix: tmp/hl8552-run4 run 52926264125 (results -> tmp/hl8552-out-52926264125 log-fix.txt, WALK lines for 'יין'); related tests running (91 files branch then base)
heartbeat: 2026-12-31T08:04:36Z (loop)
done: prbody/hl8552-fix c21d02ed65f41e6d2781db61ed3f7d6c37a58907 (2026-12-31T08:05:56Z) READY @ 10e5b4d4a (00-G)
