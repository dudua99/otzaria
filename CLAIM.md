claim: 2027-01-01T03:43Z by worker 00-B; heartbeat 2027-01-01T03:31:02Z
item: speed53 perf (text size / font / spacing with several books open)
instructions: notes/jan01.md speed52-54 + speed43-45 rules, notes/round29.md perf29 rules, notes/round24.md
wip: wip/fix-speed53 (none yet); branch perf/textsize-0101 from upstream/dev 1c6c0fe91
done so far:
- older tables read: font SIZE with 15 tabs is settled by perf30-joinB (#8538: hidden tabs defer UpdateFontSize, reader skips fontSize-only builds). speed47: sliders write once on change end.
- open candidates (lib/text_book/view/text_book_screen.dart ~470-530 and ~1078): (a) font FAMILY change makes EVERY open text tab (hidden too) dispatch LoadContent(preserveState) although TextBookBloc never reads fontFamily; (b) global line height change rebuilds every hidden reader (BlocBuilder<SettingsBloc> buildWhen only ignores fontSize); (c) PerBookSettings.cleanupRedundantSettings reads every per-book file on each global size change (async).
next: history of the font-family reload (why), count test on dev (LoadContent events per hidden tab on font family change), then decide
