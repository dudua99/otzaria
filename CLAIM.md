claim: speed92 by worker 00-B at 2027-01-01T22:13:15Z
instructions: WORKER.md + FIX.md + notes/jan01.md section speed92 (rules of speed81, round29 perf29)
next: read notes, setup
2027-01-01T22:22:15Z wip: wip/fix-speed92 8a06f4f96 (branch based on perf/round-0101b 59cb228f4 = PR #8737)
done so far: flutter 3.50.4 + libgtk-3-dev; measurement test test/pdf_book/zz_speed92_measure_test.dart (copy of pdf_tab_switch_shown harness). Numbers on 59cb228f4: page change x4 = 425 widgets (pane closed) / 432 (open), zoom in+out x2 = 626/598, pane toggle = ~1160 each way; PdfBookScreen 0 builds in all.
next: find rebuild roots for each action (which builder rebuilds the toolbar on pane toggle / zoom), remove needless ones without new state
2027-01-01T22:28:45Z wip: wip/fix-speed92 0a3a9d827
done so far: fix 1 = top bar no longer listens to showLeftPane (only NavPanelToggleButton via ValueListenableBuilder): pane toggle 1167 -> 632 widgets; count test test/pdf_book/pdf_nav_pane_toggle_rebuild_test.dart (topBar 4 -> 0, 4 toggles 4593 -> 2453).
findings: page change rebuilds are inside pdfrx (StreamBuilder<Matrix4>, InteractiveViewer x14/4 pages) = library, not ours. Zoom: animated zoom sends UpdateZoom every frame -> label 285->265->279->285 (flicker) - needs a new comparison, report only.
next: reader main content (AdaptiveSidePane ~200 widgets) on pane toggle; related tests branch vs base; TABLE.tsv + prbody
2027-01-01T22:32:12Z wip: wip/fix-speed92 4122e0def
done so far: fix 2 = Ctrl+Shift+C open of the commentary pane: no setState (assignment only; the showRightPane BlocBuilder rebuilds the pane): screen 2->0, 2020->1397 widgets; test test/pdf_book/pdf_commentary_pane_shortcut_rebuild_test.dart (also checks the remembered tab).
next: related tests test/pdf_book + test/tabs branch vs base 59cb228f4 (worktree /home/user/base92), analyze, ui_lint, merge-tree with open PRs, TABLE.tsv, prbody/speed92-fix
2027-01-01T22:46:31Z done so far: related tests branch 2499/0 failed; analyze/format/ui_lint clean; no new conflicts with open PRs; merge with dev d568bacbf clean. Draft BODY/TABLE in container only.
next: base run (/home/user/base92, /tmp/claude-0/runrel.sh) then prbody/speed92-fix
2027-01-01T22:50:20Z done: prbody/speed92-fix 81a207c (branch perf/pdfpage-0101 @ 4122e0def)
