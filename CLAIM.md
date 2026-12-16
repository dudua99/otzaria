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
