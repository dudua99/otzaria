claim fix-zoombar0101
worker 00-D
started: 2027-01-01T06:10:42Z
instructions: FIX.md + notes/jan01.md section zoombar0101
wip: wip/fix-zoombar0101 (none yet)
next: read notes, reproduce
progress 2027-01-01T06:14:02Z: mechanism from code (dev 1c6c0fe91): PdfBookLoaded.zoom starts at 1.0 (state default), pdfrx fits width at another zoom; _onPdfViewerControllerUpdate (pdf_book_screen.dart ~4519) sends UpdateZoom+SetShowZoomBar(true) on the first controller update after Loaded whose zoom differs => first wheel scroll shows the bar. Need real-app proof (notes/jan01.md).
env: Linux build deps + WPE 2.48.7 + lunar libs + libjpeg62 installed; library v44 seforim.db; harness base = prbody/8225-shots (shots_8225_test.dart, mkpdf.py).
next: integration test that opens a generated PDF, real xdotool wheel scroll, logs showZoomBar/zoom; build linux debug on dev
progress 2027-01-01T06:15:47Z: running the real app probe on dev 1c6c0fe91: flutter test integration_test/zoombar_probe_test.dart -d linux (Xvfb :99 + openbox, library v44, generated 18-page PDF). First Linux build may take 30+ min.
progress 2027-01-01T06:26:13Z: REPRODUCED in the real Linux app on dev 1c6c0fe91 (log: blocZoom=1.0 controllerZoom=1.9525 after load; first xdotool wheel -> showZoomBar=true for ~2s, zoom unchanged; wheels 2-3 none). Regression test test/pdf_book/pdf_zoom_bar_first_scroll_test.dart written. next: run it on dev (expect fail), fix in _onPdfViewerControllerUpdate (bar only when the controller zoom itself changed), rerun probe AFTER.
progress 2027-01-01T06:32:18Z: fix committed wip/fix-zoombar0101 (test + fix). Real app AFTER: no bar on 3 wheels + wheel up; Ctrl+wheel still shows it (6 emissions), hides after 2s. running: flutter test -j 3 test/pdf_book test/tabs branch then dev (/tmp/base).
next: compare, analyze, format, ui_lint, merge-tree vs open PRs, prbody/zoombar0101-fix
progress 2027-01-01T06:44:05Z: branch test/pdf_book+test/tabs +2367 all pass; dev run in progress. analyze whole project 0 (with the pairs->cover repair commit e8c415cf59), format, ui_lint clean, merge-tree 0 new conflicts, perf/pdf-0101 clean.
done: 2027-01-01T06:51:25Z prbody/zoombar0101-fix 4102b6f (READY, branch fix/pdf-zoom-bar-first-scroll @ e8c415cf59)
