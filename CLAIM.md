claimed: 2026-12-18T13:49:06Z by worker 00-C
item: 7441 bug per FIX.md + QUEUE line 7441 (+ notes/in/7441*.md, prbody/7441s16-fix)
wip: wip/fix-7441 (none yet)
next: setup flutter, read input, reproduce
2026-12-18T13:54:42Z progress:
done so far:
- flutter 3.50.1 /root/flutter, pub get ok; branch fix/filter-tree-keep-at-scopes-7441 from upstream/dev a30fecf4d
- hypothesis: SearchNavigationTree auto-expands only branches leading to currentFacets (a0e6846a3); with @-scope all scope branches open before click, after SetFacet(בית יוסף) the רשב"א branch collapses -> row disappears
next: failing test (tree/filtering), fix default expansion to include scope facets
2026-12-18T14:00:57Z progress:
- reproduced: test/search/search_tree_at_scope_selection_test.dart fails on dev (רשב"א row gone after tapping בית יוסף; counts intact) — cause: auto-expansion only by currentFacets (a0e6846a3)
- fix pushed: fix/filter-tree-keep-at-scopes-7441 @ e821533df77c799f55f5f361a8c9961379679d5b (wip/fix-7441 holds an older draft, ignore)
next: related tests branch vs base, ui_lint, merge-tree vs open PRs, shots, prbody
