claim: fix-7621f
worker: 00-C (trigger trig_0191yEooq9dFbNH3trM5cwAF) started 2026-12-16T19:20Z
heartbeat: 2026-12-16T19:23:38Z
instructions: FIX.md + notes/7621f.md
wip: branch fix/pdf-commentary-repeated-title-7621 416aa6d84 (clean: test 79adecd8b + fix; old wip/fix-7621f obsolete)
done so far:
- failing tests (5) in test/pdf_book/pdf_commentary_lazy_list_test.dart group '#7621' — all fail on dev (10d79df57)
- root cause: ea88ba167 (#5098) added repeatsPrevious only to text view (commentary_list_items.dart); PDF _PdfCommentaryLinkItem never compares
- env: flutter 3.50.1 in /home/user/flutter; needs apt libgtk-3-dev for native assets
- fix committed 416aa6d84: shared commentaryTitleRepeatsPrevious, PDF item hides repeated title (marker kept), full-select copy skips it; 5/5 new tests fail on base, pass on branch
next: related tests branch vs base (list: grep pdf_commentary_panel|commentary_title_visibility|commentary_list_base in test/), analyze/format/ui_lint, merge-tree vs open PRs, real shots per notes/linuxshots/SHOTS.md
