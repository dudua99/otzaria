claim: scout29 by 00-A at 2026-12-29T05:55:31Z
instructions: WORKER.md + FIX.md + notes/new29b.md section 8403 + 8422
wip: wip/fix-scout29 (none yet)
done so far:
- claimed
next: 8422 git log of continuous-reading button; 8403 Sukkah PDF line range vs commentator links on v44
progress 2026-12-29T05:59:35Z:
- 8422: by design (737bd1723 / 8eb72dcde, doc comment + test category_id_routing_test excludes commentators); continuous mode merges lines between TOC lines (reading_layout.dart) -> commentators' separate DH lines would merge.
- 8403: v44 data is complete for Sukkah (Rashi 2646/2645 lines linked, all on the right amud; Tosafot 450/451).
- 8403 app bug found: PdfCommentatorsTabScreen._getLineRangeForPara + _linesForNavItem + headingParagraphs give 0-based line indices, pdfLinkInVisibleScope compares with link.index1 (1-based, database_library_provider.dart:971). Whole-amud mode drops last line of each amud (915/15628 links on Sukkah) and shows prev amud's last line; paragraph mode shows the previous line's commentary.
next: flutter 3.50.1 setup, failing test on _getLineRangeForPara range vs index1, fix (+1), branch fix/pdf-commentators-tab-line-range-8403
progress 2026-12-29T06:08:01Z: wip/fix-scout29 @ 4ac591320 (test ae22797ca fails on dev, fix 4ac591320; 27/27 in pdf_commentators_tab_screen_test). next: test/pdf_book branch vs base, analyze, ui_lint, merge-tree, BODY/VERDICT
progress 2026-12-29T06:28:31Z: wip/fix-scout29 @ d8434e0b2; branch suite test/pdf_book + 11 importers: 1695 pass 1 fail (restore_position expectation, fixed in d8434e0b2, 28/28). base suite running in /home/user/base (log /tmp/claude-0/base.log); merge-tree vs 55 open PRs clean; analyze/format/ui_lint clean. next: base counts, BODY/VERDICT, prbody/scout29-fix
progress 2026-12-29T06:49:01Z: base 1695/1695 pass; branch rerun at d8434e0b2 running (log /tmp/claude-0/branch2.log). next: counts into BODY/VERDICT, push fix branch + prbody/scout29-fix
done: prbody/scout29-fix f476fdf24 (2026-12-29T07:08:13Z) READY, branch fix/pdf-commentators-tab-line-range-8403 @ d8434e0b2
