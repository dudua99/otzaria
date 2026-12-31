time: 2026-12-31T21:13:19Z
worker: 00-B
what: speed37 perf (PDF: open, page turn, side list, commentary at side; one core)
instructions: notes/dec31.md speed37 + speed31, notes/round29.md perf29 rules, FIX.md
wip: wip/fix-speed37 (not yet)
next: read rules, older TABLE.tsv, plan measurement
heartbeat: 2026-12-31T21:24:57Z
wip: wip/fix-speed37 ab1bcf25d (branch perf/pdf-3112 from upstream/dev b4d907044)
done so far: older reports read (speed32a: open/scroll/zoom/thumbnails no waste; speed31: reading; btn-pdfui ACTIONS p7-p10 left open). p7 left pane tab switch: count test 7c3d5da50 (3 screen builds on dev) + fix ab1bcf25d (ListenableBuilder on the tab controller for ThumbnailsView) -> 0; pdf_restored_search_pane_test 19/19.
next: measure cost of p7 (rebuilt elements/time) dev vs branch; then p9 commentary panel setState x2 per page turn with empty query (_applySearchState, pdf_commentary_panel.dart:1038); related tests branch vs dev
heartbeat: 2026-12-31T21:34:50Z
wip: wip/fix-speed37 fff1fd503
done so far: p7 fixed (7c3d5da50 test, ab1bcf25d fix): left pane tab switch 1,083 -> 167 rebuilt elements, first frame 68 -> 26 ms (widget test, 3 runs). p9 fixed (92f82c00f test, fff1fd503 fix): page turn w/o query panel builds 3x -> 1x; 20 turns 17,045 -> 9,550 rebuilt elements, 1,514 -> 979 ms.
running: related tests (149 files = test/pdf_book + importers of pdf_book_screen/pdf_commentary_panel) on branch, flutter test -j 2, then the same on dev
next: dev run, analyze, ui_lint, merge-tree with open PRs, check speed36 overlap, TABLE/BODY/VERDICT
heartbeat: 2026-12-31T21:43:04Z
done so far: analyze/format clean on 4 files; ui_lint 0 new; merge-tree vs 73 open PRs: no new conflict (8337, 3036 only an extra auto-merge). TABLE/BODY drafted in container (/root/out).
running: related tests branch (log /root/m/rel-branch.txt), ~1200 tests done
next: dev run of the same 149 files (git checkout upstream/dev -- the 4 changed files), compare, push prbody/speed37-fix
heartbeat: 2026-12-31T21:56:28Z (dev related run in progress)
done: prbody/speed37-fix 6b387ea480 (branch perf/pdf-3112 @ fff1fd503)
