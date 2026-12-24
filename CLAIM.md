claim qa-btn-reader3
started: 2026-12-24T15:38:16Z
worker: 99-U1
instructions: QA.md + notes/btn-reader3-qa.md + notes/round24.md
will: build perf/reader-rebuilds-btn-reader3-qa (dev + readerA + reader2 + reader3), weak pairs, stale-line checks, prbody/btn-reader3-qa
wip: wip/qa-btn-reader3 844c5bac1 (= perf/reader-rebuilds-btn-reader3-qa, pushed; dev 321f6da86 + readerA 2 + reader2 2 + reader3 2 cherry-picked clean)
done so far:
- combined branch built by cherry-pick, pushed perf/reader-rebuilds-btn-reader3-qa @ 844c5bac1
- probe env + library v44 ready in container; scenario reader3qa_test.dart (scroll gemara/SA, open gemara, line click, right click)
next: profile builds dev (/work/dev) + branch (/work/br), weak interleaved 7+7 on scroll gemara + SA, then stale-line checks
heartbeat: 2026-12-24T15:58:19Z (loop)
progress 2026-12-24T16:03:00Z:
- fail-on-base: 3 test files on dev 321f6da86: 5 pass, 8 FAIL (all new tests); analyze/format clean; ui_lint --check 0 new; merge-tree dev clean, PRs 8144 8120 8114 7939 6319 3036 no new conflicts
- branch count run normal: ברכות SmartTextWidget 2,708 (author 2,704)
- running (/work/drive.sh, in container only): dev count -> equality (all texts per line, scenario qa_equal_test.dart, pass A scroll + pass B commentators change) -> weak 7+7 interleaved (scenario reader3qa_test.dart: scroll gemara/SA, open gemara, line click, right click)
next: collect, write prbody/btn-reader3-qa
heartbeat: 2026-12-24T16:13:21Z (loop)
heartbeat: 2026-12-24T16:28:24Z (loop)
progress 2026-12-24T16:39:43Z:
- tests test/text_book: branch 4119 pass 1 skip 0 fail; dev 4111 pass 1 skip 0 fail
- counts normal 1 launch dev->branch SmartTextWidget: ברכות 6503->2708, שו"ע 10043->2579, open ברכות 120->120 (all widgets 10740->12578, 1 sample), line click 38->2, right click 36->0
- equality branch (all texts per line): A ברכות 22 places/238 lines 0 diff, שו"ע 22/203 0, משנה ברורה 22/64 60 diff; B (commentators changed) ברכות 11/125 0, שו"ע 11/104 0, מ"ב 11/31 29. dev equality running to compare
next: dev equality -> weak 7+7 -> diag scenario qa_diag_test.dart on מ"ב -> prbody
heartbeat: 2026-12-24T16:43:26Z (loop)
heartbeat: 2026-12-24T16:58:29Z (loop)
