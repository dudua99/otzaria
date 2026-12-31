claim: func32 (00-D) 2026-12-31T16:36:34Z
instructions: WORKER.md + notes/dec31.md section func32 + notes/round29.md split29 proofs
wip: wip/fix-func32 (not yet)
done so far: claimed
next: setup flutter, measure longest methods under lib, exclude files of open PRs
heartbeat: 2026-12-31T16:45:53Z
done so far: dev 7c7efc06c; ten longest methods under lib that no open PR (73 fetched) and no running 31.12 branch touches = see list below (analyzer AST, method/function/constructor)
568	lib/tools/tikkun_korim/engine/line_paginator.dart:276	paginateAllTokens
358	lib/plugins/view/plugin_webview_host.dart:277	PluginWebViewHost.initPluginHost
335	lib/settings/tabs/design_settings_tab.dart:170	DesignSettingsTab.build
327	lib/pdf_book/view/pdf_scrollbar.dart:203	_PdfScrollbarState.build
256	lib/plugins/services/plugin_packager.dart:54	PluginPackager.packDirectory
241	lib/utils/file/cfb_reader.dart:51	CfbFile.new
216	lib/widgets/text/otzaria_search_field.dart:561	_OtzariaSearchFieldState._buildField
214	lib/tools/shamor_zachor/widgets/category_books_grid.dart:67	_CategoryBooksGridState.build
212	lib/navigation/view/tab_context_menu.dart:240	buildTabContextMenuEntries
212	lib/plugins/services/plugin_book_correction_service.dart:62	PluginBookCorrectionService.submit
next: read candidates, extract 3-5 clearest into private methods on refactor/func-3112, one commit each
heartbeat: 2026-12-31T16:53:19Z
wip: wip/fix-func32 ab1acee2b8
done so far: commit 1 CfbFile.parse (test/utils/file 1427 pass 42 skip). Chosen: CfbFile.parse, PluginPackager.packDirectory, PluginBookCorrectionService.submit. Not taken: paginateAllTokens (closures over mutable locals -> would need a class), initPluginHost (plugin bridge callbacks, risk per lesson 30.12)
next: packDirectory, then submit; then full suite branch vs dev
note: tests need apt-get install libgtk-3-dev (super_native_extensions build hook)
heartbeat: 2026-12-31T16:56:17Z
wip: wip/fix-func32 84f719d339
done so far: 3 commits (CfbFile.parse ab1acee2b, packDirectory 87ab7af3a, submit 84f719d33); related tests green; split_check: names 9->9, MISSING only renames skipDirs->_skipDirs etc, correction= -> return, // -> ///
running: full flutter test on branch (/home/user/otzaria) and dev (/home/user/base); re-run: flutter test -j 2
next: compare counts, flutter analyze, ui_lint, TABLE.tsv + prbody/func32-fix
heartbeat: 2026-12-31T17:10:33Z suites running (branch ~5265 tests done, dev ~4616)
heartbeat: 2026-12-31T17:21:42Z suites running (~7300 tests each, -9 fails on both so far)
heartbeat: 2026-12-31T17:39:09Z suites still running
heartbeat: 2026-12-31T17:48:36Z suites still running
heartbeat: 2026-12-31T17:58:27Z suites still running
heartbeat: 2026-12-31T18:07:34Z suites still running
heartbeat: 2026-12-31T18:17:01Z suites still running
heartbeat: 2026-12-31T18:26:42Z suites still running
heartbeat: 2026-12-31T18:36:19Z suites still running
heartbeat: 2026-12-31T18:44:26Z suites still running
done: prbody/func32-fix be706ab5d (branch refactor/func-3112 @ 84f719d33) 2026-12-31T19:00:42Z
