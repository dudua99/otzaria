claim: fix-7621f
worker: 00-C (trigger trig_0191yEooq9dFbNH3trM5cwAF) started 2026-12-16T19:20Z
heartbeat: 2026-12-16T19:19:11Z
instructions: FIX.md + notes/7621f.md
wip: wip/fix-7621f 10d79df57 (base upstream/dev 2de93777c)
done so far:
- failing tests (5) in test/pdf_book/pdf_commentary_lazy_list_test.dart group '#7621' — all fail on dev (10d79df57)
- root cause: ea88ba167 (#5098) added repeatsPrevious only to text view (commentary_list_items.dart); PDF _PdfCommentaryLinkItem never compares
- env: flutter 3.50.1 in /home/user/flutter; needs apt libgtk-3-dev for native assets
next: fix in lib/pdf_book/view/pdf_commentary_panel.dart (buildCommentaryFlatItems isLinkVisible + previousVisibleLink to item + full-selection title)
