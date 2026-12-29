claim: fix-scope8451 by worker 99-U1 (started 2026-12-29T15:15Z)
instructions: FIX.md + notes/new29c.md section scope8451 + notes/in/8451.md
wip: wip/fix-scope8451 c0eb79809
done so far:
- root cause: search_scope_menu.dart _baseGroups uses _folderRow(top) at root of the base view -> selects whole category facet (/תנ"ך incl. commentators); since 18107dd55 (20.07), in 0.9.98.3 too
- failing widget test in test/search/search_scope_menu_test.dart, fix _baseFolderRow (selectFacets of base books)
- v44 table: /tmp scope_table (folder vs base counts); isBaseBook flags 6 commentaries in מדרש (242,243,253,254,272,287) = library data
running: flutter test test/search branch vs base
next: analyze/format/ui_lint, merge-tree, real shots? (UI behavior only, no visual change) BODY/VERDICT
heartbeat: 2026-12-29T15:16:41Z
done: prbody/scope8451-fix 3717be3 (branch fix/foundational-scope-8451 @ c0eb79809)
