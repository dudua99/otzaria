claim: 2026-12-31T15:13:04Z worker 00-C
will do: speed32a perf (PDF) per notes/dec31.md speed31+speed32, notes/round29.md perf29
instructions: WORKER.md + notes/dec31.md speed31/speed32 + notes/round29.md perf29
wip: wip/fix-speed32a (none yet)
done so far: claimed
next: read rules, look at open PRs touching lib/pdf_book, set up flutter
heartbeat: 2026-12-31T15:14:05Z
wip: /home/user/m32 = upstream/dev 7c7efc06c + probe tooling from perf/action-probe-btn f1509e686 + measure31 quiet patch (not pushed yet)
done so far: open PRs touching lib/pdf_book: 8606 8584 8583 8577 8391 8337 8156 8072 8046 7528 6220 3036 (mostly pdf_book_screen.dart). setup_linux_probe_env.sh running
next: build profile, scenario with 300/1000 page PDFs (synthetic data)
heartbeat: 2026-12-31T15:19:07Z
wip: wip/fix-speed32a 022bf1f9f (tools only: probe f1509e686 + quiet patch + measure/make_pdf32.py + integration_test/action_probe/pdf32_test.dart + measure/pdfrx_count_hook.patch applied to pub-cache pdfrx_engine 0.10.9)
running: build profile + runs: source /opt/otzaria-probe-env.sh; python3 -I measure/make_pdf32.py 300|1000 /tmp/sc/pN.pdf; tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/pdf32_test.dart --cpu normal --data synthetic --runs 3 --out /tmp/w/ap/dev-normal.tsv

takeover: 2026-12-31T16:53:31Z from 7396a4a7c by worker 00-A (stale, no heartbeat 75+ min)
instructions: notes/round29.md perf29 + notes/dec31.md speed31/speed32
next: read history and continue
heartbeat: 2026-12-31T17:01:48Z
wip: wip/fix-speed32a 022bf1f9f (worktree /home/user/m32)
done so far: env set up again (flutter 3.50.1 /opt/fl, probe env, pdfrx count hook applied to pub-cache pdfrx_engine 0.10.9, /tmp/sc/p300.pdf p1000.pdf from measure/make_pdf32.py)
running: dev baseline: native deps + build + run_action_probe.sh --scenario integration_test/action_probe/pdf32_test.dart --cpu normal --data synthetic --runs 3 --out /root/ap/dev-normal.tsv (env PDF32_COUNT=1 ACTION_PROBE_QUIET_NO_LAG=1)
next: weak runs dev, then look for renders nobody sees in [PDF32R] log lines
heartbeat: 2026-12-31T17:16:51Z (loop)
heartbeat: 2026-12-31T17:18:50Z
done so far: scenario fixed (pages tab by tooltip, pane via toggleNavPaneNotifier, settle before tap) -> wip 100fa7fc0+; hook2 (measure/pdfrx_count_hook2.patch) logs [PDF32W] real pdfium work per task.
finding 1: pdfrx viewer cancels a LOW prefetch preview as soon as its page becomes visible (pdf_viewer.dart ~2579), also when the engine already finished it -> same page rendered again at high: p300 scroll rep1 2 of 9 renders, 64 of 209 ms render work; rep2 0. Small vs action cpu (~5000 ms) -> library-only, below 20%.
running: /root/ap/try3 (thumbnails scroll, search, close)
next: full dev baseline normal+weak 3 runs, then decide
heartbeat: 2026-12-31T17:31:54Z (loop)
heartbeat: 2026-12-31T17:34:45Z
wip: wip/fix-speed32a cdf25ba86 (scenario works for all 7 actions now)
finding 2: search inside 300 pages: ~52 frames in 5-8 s, each 100+ ms of llvmpipe software raster (cpu 15-19 s); experiment: pdfrx searcher repaint only for on-screen pages -> frames unchanged (they come from the results list progress, a real UI update); reverted. Not a real-user cost with a GPU.
running: dev baseline normal 3 runs warm 2 -> /root/ap/dev-normal.tsv (log /root/logs/dev-normal.log)
next: analyze renders per action (python3 /root/tools/waste.py style: dup renders, cancelled), weak runs, TABLE
heartbeat: 2026-12-31T17:46:57Z (loop)
heartbeat: 2026-12-31T17:49:02Z dev-normal 77 samples of ~126
heartbeat: 2026-12-31T18:00:11Z
wip: wip/fix-speed32a 5de3d5eca (measure/results32: dev-normal.tsv/.md, renders per action, tools)
done so far: dev normal 3 runs x (1 cold + 2 warm), 300 + 1000 pages, all 7 actions. App side: nothing rendered that nobody sees (thumbnails: renders only on-screen items, 0 discarded; open: 4 renders = preview + sharp of 2 pages; zoom 2). Library side: scroll discards ~1.6 of ~9 finished prefetch renders (avg 55 of 250 ms pdfium work), finding 1. Thumbnails-scroll 'content not found' samples = scenario flaw (expects text 30 that scrolled past).
running: dev weak 3 runs (open, scroll, zoom, close) -> /root/ap/dev-weak.tsv
next: weak results, then prbody/speed32a-fix NOT READY-style report (nothing >=20% in app code) with TABLE.tsv
heartbeat: 2026-12-31T18:02:00Z (loop)
done: prbody/speed32a-fix b47f71684 (SCOUT: no app change; library finding in VERDICT); wip/fix-speed32a 988a1c804
