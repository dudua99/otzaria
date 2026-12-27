load-hidden2 (00-C) working notes
- base: perf/hidden-tab-font-load-hidden @ c73895501
- probe: hidden_tabs_probe.dart (+HT_DIRTY=1: debugOnRebuildDirtyWidget with creator chain, debug build only)
- after load-hidden, per font change still 30,223 builds; roots: Row 34x/11.9k, BlocBuilder<SettingsBloc> 237x/5.4k, Stack 38x/3.4k, LibraryGridKeyNavigator 1x/2.2k
- candidate A: per-line BlocBuilder<SettingsBloc> in combined_book_screen.dart (_shouldRebuildLineForSettings, 3525/4014) rebuilds on fontSize though lines take the size from TextBookLoaded (widget.textSize); audit of global fontSize readers under the line: none found so far (grep list in this file later)
