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
