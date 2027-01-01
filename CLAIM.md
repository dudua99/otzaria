claim: speed92 by worker 00-B at 2027-01-01T22:13:15Z
instructions: WORKER.md + FIX.md + notes/jan01.md section speed92 (rules of speed81, round29 perf29)
next: read notes, setup
2027-01-01T22:22:15Z wip: wip/fix-speed92 8a06f4f96 (branch based on perf/round-0101b 59cb228f4 = PR #8737)
done so far: flutter 3.50.4 + libgtk-3-dev; measurement test test/pdf_book/zz_speed92_measure_test.dart (copy of pdf_tab_switch_shown harness). Numbers on 59cb228f4: page change x4 = 425 widgets (pane closed) / 432 (open), zoom in+out x2 = 626/598, pane toggle = ~1160 each way; PdfBookScreen 0 builds in all.
next: find rebuild roots for each action (which builder rebuilds the toolbar on pane toggle / zoom), remove needless ones without new state
