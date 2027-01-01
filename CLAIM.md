claim: 2027-01-01T03:43Z by worker 00-B; heartbeat 2027-01-01T03:42:48Z prev 2027-01-01T03:31:02Z
item: speed53 perf (text size / font / spacing with several books open)
instructions: notes/jan01.md speed52-54 + speed43-45 rules, notes/round29.md perf29 rules, notes/round24.md
wip: wip/fix-speed53 @ 876e575b34 (first try); branch perf/textsize-0101 @ 60f2c5b920 on upstream/dev 1c6c0fe91
done so far:
- older tables read (perf30-joinB settled font SIZE, speed47 sliders).
- root: f91631114f (25.12.2025) reloads the book (LoadContent preserveState) on every fontFamily change in EVERY open text tab, hidden too; TextBookBloc never reads fontFamily, reader reads it from SettingsBloc in build.
- test text_book_hidden_tab_settings_test.dart 'גופן אחר מצויר בלי לטעון מחדש את הספר': dev 7 pass 1 fail, branch 8/8. Proven on dev that the reader paints the new family without the reload (mock bloc ignores LoadContent).
- lib net -6 lines.
running: related suites test/text_book test/tabs test/settings on branch (/home/user/w53) and dev (/home/user/wbase), flutter test -j 2
next: suite counts, analyze, ui_lint, merge-tree vs open PRs, prbody/speed53-fix
heartbeat: 2027-01-01T03:58:07Z (loop, suites running)
done: prbody/speed53-fix 37926932fa (2027-01-01T04:03:13Z) — READY perf/textsize-0101 @ 60f2c5b920
