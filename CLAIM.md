claim qa-speed92
started: 2027-01-01T22:53:15Z
worker: 00-F
instructions: QA.md + notes/jan01.md section speed92 + prbody/speed92-fix
what: independent QA of perf/pdfpage-0101 @ 4122e0def
done so far: -
next: setup flutter, tests base vs branch
heartbeat: 2027-01-01T23:04:07Z
done so far: flutter 3.50.4 + libgtk-3-dev; both new tests fail on base 59cb228f4 (4 / 2 builds) and pass on branch; code read: no reader of showLeftPane left in the top bar, panel still rebuilt by the showRightPane BlocBuilder.
next: related suites (test/pdf_book test/tabs + importers) branch vs base, own break tests, merge-tree
heartbeat: 2027-01-01T23:21:25Z (loop; running related suites branch then base: /tmp/w/run.sh = flutter test -j 2 test/pdf_book test/tabs + importers of pdf_book_screen)
