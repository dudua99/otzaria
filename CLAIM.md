claim: fix-load-hidden
worker: 00-W6
time: 2026-12-27T05:45:21Z
plan: load-hidden per WORKER.md + notes/load27.md
wip: wip/fix-load-hidden 9c4b64851
instructions: WORKER.md + notes/load27.md (load-hidden) + notes/round24.md + notes/btn.md; btn-idle already measured idle/minimized CPU (prbody/btn-idle-fix)
done so far:
- 2026-12-27T05:58:34Z real library v44 fetched (fetch_real_library.sh), probe tool/perf_probe/hidden_tabs_probe.dart (15 text + 2 pdf + search tab; heap per tab via VM service; rebuilds/timers/tasks per phase with hidden tabs) running: /home/user/m/htrun.sh
next: read results (h1.mem, HTPHASE lines), build LOADS.tsv, pick 1-2 fixes
- 2026-12-27T06:30:12Z FOUND: global font-size change (also every tick of the font slider in the reader display dialog, applyWhileDragging) sends UpdateFontSize to every open text tab; each hidden tab rebuilds its list + lines + reading position. Real v44, 14 text + 2 pdf + search: 37.3k builds / UI frame 179-201 ms vs 1 tab 9.5k / 40-47 ms (13 hidden text tabs = +24k builds, +120 ms). Rejected: buildWhen on the outer BlocBuilder<SettingsBloc> (0 change, /home/user/m/proto1).
- fix branch perf/hidden-tab-settings-load-hidden @ 2b8d54f28: test 4d0df610c + fix (hidden tab defers its settings listener; applies on TabsBloc selection pre-frame, TickerMode fallback). Branch tests running (41 files importing text_book_screen/reading_screen).
next: base tests, re-measure with probe (wip/fix-load-hidden hidden_tabs_probe.dart) normal + weak, LOADS.tsv, prbody
- 2026-12-27T06:51:37Z branch tests 654/0 fail, base 652/0 fail (41 files importing text_book_screen/reading_screen); analyze/format/ui_lint clean; merge-tree vs #8120 #7528 #6220: no new conflict. Normal: font change 37.3k->30.2k builds, UI frame 181-195->119-133 ms. Weak runs in progress (/home/user/m/devw.log, fixw.log).
next: weak numbers, push prbody/load-hidden-fix (VERDICT/BODY/LOADS.tsv)
- 2026-12-27T07:09:47Z FINAL branch perf/hidden-tab-font-load-hidden @ c73895501 (font only; nikud/punct/font-family reloads stay immediate to avoid old text on show). Old branch perf/hidden-tab-settings-load-hidden superseded. Tests 654/0 vs base 652/0. Weak: 186-202 -> 131-150 ms. Data in wip/fix-load-hidden tool/perf_probe/load-hidden-data.
next: 5 interleaved normal runs per side finishing (/home/user/m/dev3-5, fix3-5), then prbody/load-hidden-fix
done: prbody/load-hidden-fix 1679a09a3 (READY, perf/hidden-tab-font-load-hidden @ c73895501)
