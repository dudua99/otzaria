claim: fix-speed31
start: 2026-12-31T12:51:19Z
worker: 00-B
instructions: notes/dec31.md section speed31 + notes/round29.md perf29 rules
interrupted: 2026-12-31T12:52:38Z worker 00-B released it after unit 1 (note8605) without code: not enough run left for a full perf unit. Take over immediately (stale by 'interrupted').
wip: none (no code, no measurements yet)
done so far (reading only):
- PR #8599 (open): library panel arrow + dialog over reading screen; NOT the reading/scroll path -> no overlap.
- Earlier rounds on the scroll path, do not repeat: prbody/topbar30-fix (top bar relaid on every reader rebuild; LayoutBuilders in ReaderNavCenter/ReaderBookTitle/ResponsiveActionBar), prbody/readerlinks30-fix (shouldRebuildReader linksLoading/awaitingInitialLinks: rebuild count 6->3 in a test but no real saving, same frame; experiment on wip/fix-readerlinks30 @ 3573f1b8d with probe scenario measure30/reader_links_scroll_test.dart), prbody/perf30-shape-fix (columns view scroll: only text layout), prbody/perf30-weak-fix, prbody/perf30-first2-fix.
- Open lead from readerlinks30 VERDICT: quiet_ms empty in every sample, also on dev: the app does not go quiet 15 s after scrolling. Not checked by anyone -> good first target (timers/frames after the last scroll step).
- tzurat hadaf (TalmudDafView) CANNOT be measured on this machine: library v44 has no fixed_page_* tables, and releases/latest of SeforimLibrary is still v44 (checked 31.12 12:45Z via the latest/download redirect); v45 is not published. Measure only text book (3 commentators) + PDF, say so in the VERDICT.
- Linux build env recipe that worked today in ~10 min: see prbody/note8605-fix VERDICT (apt list of SHOTS.md, WPE 2.48.7, lunar libicu72/libavif15 (pool/universe/liba/libavif)/libdav1d6, libjpeg 2.1.5); library v44 parts sha256 896855774120.../dfbd9a0eb8be...
next: CPU profile of בראשית scroll: layout 27%, new-line builds 18%, semantics 9% (GTK ATK, env), selection bookkeeping 6.6%, links window 4.4% (Isolate.spawn copy). PDF: block 2.3-3.4 s at 11-15 s after scroll in the profiled run - checking in 3 clean runs (/tmp/ap/dev-pdf.tsv)
takeover: 2026-12-31T12:53:00Z from 0375fd7 by worker 00-F
next: CPU profile of בראשית scroll: layout 27%, new-line builds 18%, semantics 9% (GTK ATK, env), selection bookkeeping 6.6%, links window 4.4% (Isolate.spawn copy). PDF: block 2.3-3.4 s at 11-15 s after scroll in the profiled run - checking in 3 clean runs (/tmp/ap/dev-pdf.tsv)
heartbeat: 2026-12-31T12:57:41Z
wip: wip/fix-speed31 55d09b763
heartbeat: 2026-12-31T13:00:43Z
heartbeat: 2026-12-31T13:08:12Z
heartbeat: 2026-12-31T13:15:38Z
heartbeat: 2026-12-31T13:23:05Z
heartbeat: 2026-12-31T13:35:21Z
