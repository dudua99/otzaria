claim: fix-8027u
started: 2026-12-28T08:23:10Z by worker 00-B
instructions: FIX.md + notes/new28.md section 8027u
plan: rework open PR #8027 (notes screen cards) to match the closest existing list screen; real shots
progress 2026-12-28T08:27:24Z:
wip: wip/fix-8027u (base = PR branch feat/notes-screen-full-width-7982 @ f854917a4)
done so far: read PR #8027 diff, ItemsListView (bookmarks/history), NoteTile. Flutter 3.50.1 at ~/sdk/flutter.
plan: notes screen grid -> full-width grouped rows like bookmarks/history (shared header + row frame extracted from ItemsListView); actions in one trailing row in NoteTile order (edit, open/reposition, delete, open/close).
next: implement, tests, real shots before(PR head)/after + bookmarks screen for comparison
progress 2026-12-28T08:36:35Z:
wip: wip/fix-8027u 26a40df0d (3 commits on top of PR head f854917a4: test, shared parts refactor, notes rows)
done so far: notes screen tests 33/33 pass on wip. apt CI deps installed; v41 library downloading to ~/dl.
next: verify new tests fail on f854917a4; related suites branch vs PR head; ui_lint; merge-tree; real shots (before=f854917a4 PR head, after=wip, + bookmarks screen)
progress 2026-12-28T08:40:24Z: suites running (branch vs PR head f854917a4, logs local); shots env ready (WPE+lunar libs+libjpeg62, v41 db). harness = prbody/7982-shots harness + GroupedListRow rows + bookmarks dialog shot. merge-tree vs upstream/dev 68c5cad04: clean.
next: real shots before=f854917a4 after=wip head; then BODY/VERDICT
progress 2026-12-28T09:00:12Z: wip/fix-8027u b92e8a4eb (6 commits on PR head). Targeted tests 302/302 pass. BEFORE shots done (~/shots/out, local). AFTER rerun on b92e8a4eb running. ui_lint --check ok (baseline 560->557, CI_ENFORCEMENT updated).
next: full suite rerun on branch (first run had 8 failures, all fixed in 825a807d1/b92e8a4eb), push qa-shots/8027u-real, BODY/VERDICT
progress 2026-12-28T09:11:45Z: shots pushed qa-shots/8027u-real @ 3e309ba86. New tests fail on f854917a4 (3), pass on branch. Full suite rerun on b92e8a4eb running (base: 4021 pass ~3 skip 0 fail).
finding: maintainer PR #8306 (Y-PLONI) deletes list_icon_badge.dart and rewrites ItemsListView rows into CompactListRow (history/bookmarks as menus) -> conflict + the design matched here is going away. VERDICT will be NOT READY / MAINTAINER DECISION, no push to PR branch.
next: wait suite, write prbody/8027u-fix
done: prbody/8027u-fix 4f30778707fabd383085d65ae5b92863bdf3b214 (NOT READY, MAINTAINER DECISION #8306); wip/fix-8027u b92e8a4eb; shots qa-shots/8027u-real 3e309ba86 2026-12-28T09:20:11Z
