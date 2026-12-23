claim fix-8051f
worker: 99-U7
started: 2026-12-23T13:50Z
instructions: notes/new2312c.md section 8051f + notes/in/8051.md + FIX.md
wip: wip/8051f (not yet); branch fix/search-dialog-focus-8051 on upstream/dev 5d9aabf7e
done so far:
- read notes; native reclaim exists only for plugin-forwarded shortcut (plugin_tab_page.dart:893 -> returnKeyboardToFlutterWhenItOwnsIt, 2 s timer)
- both dialogs register FocusRepository.registerActiveRestorer in initState (find_ref_dialog.dart:268, search_dialog.dart:484) = candidate single point
next: map every open path x tab kind, widget tests of who holds focus 1 s after open; root fix at registerActiveRestorer
