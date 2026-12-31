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
