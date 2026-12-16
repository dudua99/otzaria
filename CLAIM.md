2026-12-16T15:19:54Z worker 00-C: fix 7584f2 (#7584 redesign, whole word before prefix without breaking #5741/#839)
instructions: FIX.md + notes/7584f2.md (cloud-notes); base branch fix/find-ref-whole-word-before-prefix-7584 @ 665c95de49
wip: wip/fix-7584f2 (not yet)
next: setup flutter, analyze ranking code
2026-12-16T15:32:23Z progress
wip: wip/fix-7584f2 be50b6391
done so far:
- redesign committed: key prefixOnlyTitleWords (query word that is only a prefix of the title word at its matched position = penalty; absent word = no penalty) moved from compareFindRefMatchClass to compareFindRefRelevance before orderIndex
- whole_word_before_prefix (3), named_book_before_commentaries (#5741), global_alt_toc_prune (#839) all pass (32/32)
next: full test/find_ref + importers on branch vs upstream/dev (+new test), 77-query comparison, merge-tree, prbody
2026-12-16T15:34:05Z heartbeat
wip: wip/fix-7584f2 d4dcbf977 (merged upstream/dev into branch, clean)
running: /tmp/suite.sh = flutter test -j 1 on 103 files (test/find_ref + importers) on branch and on ../base (upstream/dev + new test); v43 seforim-schema7.db.zst download for the 77-query comparison (release v43-20261212161059, 2 parts per manifest)
next: compare suite counts; 77-query comparison dev vs branch (previous list in prbody/7584f-fix BODY); merge-tree vs open PRs; prbody
2026-12-16T15:41:43Z heartbeat
wip: wip/fix-7584f2 f618dde17
done so far:
- prefix-only key BEFORE orderIndex broke find_ref_exact_alias_priority_test "במ ב" (content-only AltToc row beat name-prefix book). Proved no scalar key before orderIndex satisfies #7584+#5741+#839+that test.
- moved key AFTER orderIndex (before specificity) in compareFindRefRelevance; לבוש החור/לבושי שרד both orderIndex 999 in v43. seedLibrary got optional orderIndexes; new test seeds 999. 4 key test files 47/47 on branch; new test fails on dev (1 of 3).
- v43 seforim.db at /tmp/lib43 (sha verified), comparison test = scratchpad zz_cmp_test.dart (89 queries) copied into test/find_ref (NOT committed)
running: /tmp/cmp.sh (branch vs ../base outputs /tmp/cmp_*.txt)
next: diff comparison, full suites (103 files) branch vs base, merge-tree vs open PRs, prbody
2026-12-16T15:44:40Z heartbeat
wip: wip/fix-7584f2 9772bd223
done so far: final design = wholeTitleWords (count of whole words at matched title position) compared in compareFindRefRelevance right AFTER orderIndex. 47/47 on the 4 key files. v43 comparison 89 queries: 10 changed, all by the rule (details in /tmp only, will be in BODY). merge-tree vs 100 open PRs: no new conflict (at f618dde17; re-check at final head).
running: /tmp/suite.sh (103 files, branch then ../base) ~15 min
next: counts, ui_lint, prbody
2026-12-16T15:57:55Z done: prbody/7584f2-fix 0d45985 (branch fix/find-ref-whole-word-before-prefix-7584 @ 9772bd223c)
