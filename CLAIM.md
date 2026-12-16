2026-12-16T12:53:52Z worker 00-A: fix 6818f per FIX.md + notes/6818f.md (merge single-child folder chains in search results tree) -> prbody/6818f-fix
instructions: FIX.md + notes/6818f.md + notes/in/6818.md
wip: wip/6818f (none yet)
next: read thread, reproduce on upstream/dev
2026-12-16T13:10:46Z heartbeat: wip/6818f 87e1e9be5 = failing test (8/8 fail on dev). Fix = merge chain in _flattenChildren (lib/search/view/search_navigation_tree.dart), patch applied locally, not yet in wip.
done so far: Flutter 3.50.1 + apt build deps installed; new test test/search/search_navigation_tree_single_child_chain_test.dart
next: adapt 18 existing tests in test/search (fixtures with single-child chains), commit fix, base-vs-branch counts, shots
