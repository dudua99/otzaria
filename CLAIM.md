2026-12-16T13:23:32Z worker 00-B: fix 7584f (find-ref whole word before prefix) per FIX.md + notes/7584f.md
wip: wip/fix-7584f (none yet)
instructions: FIX.md + notes/7584f.md
done so far:
- claimed
next: setup + reproduce on dev with library v43
2026-12-16T13:32:01Z progress:
done so far:
- Flutter 3.50.1 in /root/flutter; seforim.db v43 (v43-20261212161059 parts 000+001, zstd) decompressed; apt libgtk-3-dev etc. for the super_native_extensions build hook (rust 1.99 via rustup)
- probe: test/zz_probe/probe_test.dart (copy of test/find_ref/find_ref_toc_batch_real_db_benchmark_test.dart setup + worker.getBookAcronymCache alias rules), run with OTZARIA_BENCH_DB, PROBE_Q (queries file), PROBE_OUT
- titles v43: 3822 'לבושי שרד על שלחן ערוך אורח חיים', 8606 'לבוש החור אורח חיים'
next: run probe on dev for the 3 queries, find the comparison in find_ref_ranking.dart
2026-12-16T13:38:45Z progress: wip: wip/fix-7584f 460fc0677ddb4746f6305201261555047e4a58cb
done so far:
- reproduced on dev+v43 (probe): both rows equal in all match-class keys, orderIndex 999 both; decided by specificity (סימן שח TOC level 1 in 3822 vs 2 in 8606). titleWordMatches is startsWith, nothing compares whole word vs prefix. Not a regression (c7e313d83, e7f1f116f).
- commit 1 test test/find_ref/find_ref_whole_word_before_prefix_test.dart (fails on dev 2/3), commit 2 fix: FindRefRankQuery.wholeTitleWords + FindRefRankKey.wholeTitleWords, last key of compareFindRefMatchClass; passes 3/3
next: before/after sample on v43 (probe test/zz_probe/probe_test.dart, not committed — recreate from benchmark), find_ref suite branch vs base, merge-tree vs open PRs (#7585), prbody
2026-12-16T13:47:40Z progress:
- before/after sample on v43 (77 queries, full lists): 7 queries change, all whole-word-before-prefix/absent; for single "לבוש" the relevance cap now cuts "לבושי שרד" (lower class). Tried a prefix-only penalty variant: worse (substring 'מנחות' above prefix 'נחום' for 'נח') — rejected, wip head keeps whole-word count.
- open PRs (99): no new merge-tree conflict; #7585 and #7529 touch the same files, merge clean.
- RUNNING: related suites (98 files: test/find_ref + importers) with 'flutter test -j 1 <files>' on branch (/home/user/otzaria) and base worktree (../base = upstream/dev); logs /root/suite-branch.log /root/suite-base.log
next: counts, dart format/analyze/ui_lint, prbody/7584f-fix (BODY.md/VERDICT.md) + push fix/find-ref-whole-word-before-prefix-7584
2026-12-16T14:01:30Z progress: wip: wip/fix-7584f 665c95de4
- suite round 1 (branch 1822/~6/-2 vs base 1823/~6/-1): new failure global_alt_toc_prune_test 'מכסת תת-המחרוזת נשמרת מעבר לתקרה' — whole word anywhere promoted 'על נח' (substring tail #839). Fixed by commit 3: first query word counts only as title's first word. Sample now 8 changed queries, all OK.
- RUNNING: branch suite again (/root/suite-branch2.log), base result kept (/root/suite-base.log)
next: compare per-test names, write prbody/7584f-fix, push fix/find-ref-whole-word-before-prefix-7584
2026-12-16T14:10:02Z done: prbody/7584f-fix 3daad20b61d9f112b51295c1a474f3eb8f1904f4 (branch fix/find-ref-whole-word-before-prefix-7584 @ 665c95de49)
