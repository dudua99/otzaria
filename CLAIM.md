claim: fix-7621f
worker: 00-C (trigger trig_0191yEooq9dFbNH3trM5cwAF) started 2026-12-16T19:20Z
heartbeat: 2026-12-16T19:26:15Z
instructions: FIX.md + notes/7621f.md
wip: branch fix/pdf-commentary-repeated-title-7621 416aa6d84 (clean: test 79adecd8b + fix; old wip/fix-7621f obsolete)
done so far:
- failing tests (5) in test/pdf_book/pdf_commentary_lazy_list_test.dart group '#7621' — all fail on dev (10d79df57)
- root cause: ea88ba167 (#5098) added repeatsPrevious only to text view (commentary_list_items.dart); PDF _PdfCommentaryLinkItem never compares
- env: flutter 3.50.1 in /home/user/flutter; needs apt libgtk-3-dev for native assets
- fix committed 416aa6d84: shared commentaryTitleRepeatsPrevious, PDF item hides repeated title (marker kept), full-select copy skips it; 5/5 new tests fail on base, pass on branch
- open-PR merge-tree: no NEW conflicts (5 PRs touch files: 7583 7530 7528 clean; 6554 3036 conflict same as on dev); analyze/format clean; ui_lint same as base
next: real shots: env setup running (/home/user/work/setup.sh, lib.sh per SHOTS.md) — redo from scratch on takeover; then generate ברכות.pdf w/ daf outline (recipe prbody/7004-shots) in books/תלמוד בבלי/, shots test opens PDF + commentary pane with רש"י, before=dev after=fix
