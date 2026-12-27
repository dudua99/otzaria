claim fix-load-pdfct
time: 2026-12-27T09:58:56Z
worker: 00-G
what: QUEUE row load-pdfct (perf: PDF commentators tab reads all links twice on cold open). Instructions: FIX.md + notes/load27.md + prbody/load-rest-fix NEXT.md item 2.

progress 2026-12-27T10:06:11Z:
instructions: FIX.md + notes/load27.md + prbody/load-rest-fix:NEXT.md row 2 (+ prbody/load-pdf-fix tools)
done so far:
- env: tool/perf_probe/setup_linux_probe_env.sh, flutter 3.50.1, v44 via fetch_real_library.sh, PDF built with prbody/load-pdf-fix make-pdf.py+mk.js
- probe: lib/probe_trace.dart (uncommitted) writes a stack for every getAllLinksForBook + commentators State init/dispose
running: profile build + run-meas (scenario loadpdf_test.dart --only 'pdf commentary open'), base upstream/dev e34af2750
next: read /tmp trace -> who makes the 2nd getAllLinksForBook; then fix + counting test
done: prbody/load-pdfct-fix 02dab95 (NOT READY: CAUSE DISPROVEN) 2026-12-27T10:15:39Z
