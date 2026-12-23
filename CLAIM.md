claim fix-8051f
worker: 99-U7
started: 2026-12-23T13:50Z
instructions: notes/new2312c.md section 8051f + notes/in/8051.md + FIX.md
wip: wip/8051f (2e4e360a8 test + 998917f6d fix on upstream/dev 5d9aabf7e)
done so far:
- read notes; native reclaim exists only for plugin-forwarded shortcut (plugin_tab_page.dart:893 -> returnKeyboardToFlutterWhenItOwnsIt, 2 s timer)
- both dialogs register FocusRepository.registerActiveRestorer in initState (find_ref_dialog.dart:268, search_dialog.dart:484) = candidate single point
next: related suite running (test/core test/plugins/services test/find_ref test/search test/tabs) on branch + base; then push fix/search-dialog-focus-8051 + prbody/8051f-fix (BODY drafted)
- root causes found: (1) requestTabContentFocus / pending tab focus steal focus from an open dialog (test fails on dev); (2) native WebView keyboard reclaimed only for plugin-forwarded shortcut -> now in registerActiveRestorer (returnKeyboardToFlutter, Windows)

done: prbody/8051f-fix f29c3ff01 (branch fix/search-dialog-focus-8051 16f1d9b97)
