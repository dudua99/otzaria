claim: 2027-01-01T07:23:05Z fix-speed61 by worker 00-B
plan: perf61 typing in every search field, base = head of #8678 (perf/round-0101). instructions: FIX.md + notes/jan01.md speed61/speed43 + notes/round29.md perf29 + round24.md
heartbeat 2027-01-01T07:31:56Z
wip: wip/fix-speed61 (= base 35ffe1b87, perf/round-0101 head)
done so far:
- older TABLE.tsv read (speed44/46/53/55/57, perf29-find, p24): library, find-ref, in-book search, acronyms, gematria, history/bookmarks, notes filter already covered
- OtzariaSearchField self-rebuild per letter: probe 96 -> 81 element builds per letter (-16%), +5 lines: REJECTED (<20%, not net deletion)
- checked: settings search (entries cached), biographies (cached), aramaic (speed44), library changes (debounced), commentary filter (scoped ListenableBuilder)
- search dialog: SearchDialogQuery.saveLastTyping = Hive put per letter (needed for draft restore)
next: remaining fields (tab_search_menu, nav_panel_search, links_list_view, pdf_commentary filter, selection_dialog, hidden_books_picker, books_list_dialog, plugin_group_dialog, tools_launcher), then TABLE.tsv
done: prbody/speed61-fix ab99d958b (DONE no change; wip/fix-speed61 @ e6d49802d) 2027-01-01T07:33:32Z
