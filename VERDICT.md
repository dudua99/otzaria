READY
qa-btn-readerB (independent QA, worker 99-U9 run of 24.12 18:04Z; not the session that wrote btn-readerB-fix) — branch perf/report-dialog-toc-btn-readerB @ c57366b1d (one lib file, +15 net; base upstream/dev 50143c7e2). Merges clean with upstream/dev 1df534c09 and #8079.
PR title: דיווח על טעות בספר: הטופס נפתח בלי לקרוא שוב את כל כותרות הספר — Refs #1692. Ready for review (not draft).

## 1. The author's open question (more frames/CPU after the dialog, weak, cold) — measured, explained, no extra work
Real app, v44, probe perf/action-probe-btn 6c34de0b1, --cpu weak --warm 0 (cold sample only), dev 50143c7e2 and branch ALTERNATING in one container, 6+6; scenario qa-local/qb_test.dart (wip/qa-btn-readerB); cpu_ms = CPU of the process from the click until quiet (the end of all work, not a fixed window).
| מיקרופדיה תלמודית, right after the book opened (6+6) | dev | branch |
|---|---|---|
| content (dialog shown) | 1,164 [1,097..1,309] | 710 [341..723] |
| cpu_ms until quiet | 9,000 [8,400..10,600] | 9,740 [8,990..9,990] |
| ui_cpu_ms | 664 [608..1,110] | 828 [642..1,050] |
| ui_block_ms | 123 [115..214] | 401 [94..402] |
| frames | 23 | 22 |
Per launch (qa-local/res/weak-*.tsv): the branch is bimodal — 4 launches show the dialog at ~710 ms with a ~400 ms lag at 445-524 ms that is mostly WAITING (lag_wait 317-327 + throttled 230-240, own work 63-66 ms), 2 launches show the dialog at 341-353 ms with a ~100 ms lag. The dialog now arrives ~450 ms earlier, while the big book's opening work is still running (the setup waits only 500 ms of quiet), so the dialog shares the one weak core with it. CPU totals overlap (dev max 10,600 > branch max 9,990).
CONTROL (qa-local/qb_test.dart 'report big settled': the app 3 s without a frame before the right click, menu 2 s quiet, 3+3 alternating):
| מיקרופדיה תלמודית, app quiet before the click | dev | branch |
|---|---|---|
| content | 1,288 [1,048..1,476] | 408 [354..794] (-68%) |
| cpu_ms until quiet | 9,870 [9,870..10,270] | 9,640 [9,460..9,810] (-2%) |
| ui_cpu_ms | 994 [737..1,077] | 705 [699..738] (-29%) |
| max_build_ms | 50 [21..85] | 32 [12..90] |
| ui_block_ms | 222 [114..323] | 101 [83..199] |
| frames | 23 | 22 |
=> The change does not add work: with the opening finished, total work is equal or lower and everything else is better. The extra seen right after opening is the overlap with the opening's own work, not work of the dialog.

## 2. Small and medium book, weak, 6+6 (not worse)
| book | content dev -> branch | cpu_ms until quiet | ui_cpu_ms |
|---|---|---|---|
| בראשית | 799 -> 355 | 9,170 -> 8,565 | 788 -> 729 |
| ברכות | 353 -> 332 | 8,835 -> 8,635 | 613 -> 656 (ranges 498..1,091 / 514..1,084) |

## 3. Equality of the frozen target (by code + the author's data proof)
- Only `currentRef` changes source; every other field of the frozen map is computed as before.
- Same tree: the reader loads it with TextBookRepository.getTableOfContents -> LibraryProviderManager.getBookToc (or loadBookToc when not cached/official), the old path book.tableOfContents = loadBookToc -> the same getBookToc; refFromIndex/refFromTocList is the same function. Author's data proof: every line of 6 books, 234,296 lines, 0 differences (prbody/btn-readerB-fix eq-summary.txt).
- _requiresWholeBookContent (Markdown: the reader's tree is parsed from the rendered text): such a book never reaches the form — the form needs resolveReportSource != null = isOfficialLibraryBook, no versionTitle, resolved DB book not file-backed; a Markdown book has a file path (file-backed) -> "correction unavailable" before currentRef, as before. So no address can differ there.
- Commentary open / report on the commentary book: reportBook is another TextBook -> not identical(state.book, book) -> DB read as before. PDF side text: state == null -> DB read. Alternative edition and personal book: stopped before currentRef (no source), as before. Split view / page shape: the same TextBookLoaded of the reader's book.
- Library update replacing the DB while the reader is open: the address now comes from the tree of the text the user sees; the original line is still read from the DB (resolveReportSource) as before.
- Report right after opening (point 4): TextBookLoaded carries the tree before the reader is shown (the bloc awaits it); an empty tree -> the old DB read; no new exception path (the helper never throws, Future.value or the old future).

## 4. Checks
- 19 test files importing error_report_dialog.dart: branch 364 pass / 0 fail (re-run here). The new group on dev: compile error 'Member not found: ErrorReportHelper.resolveReportTableOfContents' (fails as expected).
- dart analyze and dart format on the 2 files: clean; dart tool/ui_lint_cli.dart --check: 0 new.
- git merge-tree: clean with upstream/dev 1df534c09 and with #8079.

Files: qa-local/ in wip/qa-btn-readerB (qb_test.dart, medrb.py, res/weak-*.tsv, res/ctl-*.tsv); also copied here.
Reproduce: copy qb_test.dart to integration_test/action_probe/ with the probe files of perf/action-probe-btn, then alternately per side
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/qb_test.dart --cpu weak --runs 1 --warm 0 --out weak-<side>.tsv
  ... --only 'report big settled' --out ctl-<side>.tsv
  python3 medrb.py weak-dev.tsv weak-br.tsv
