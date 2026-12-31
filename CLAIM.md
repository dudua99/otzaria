claim: fix-twin8554n
worker: 00-E
time: 2026-12-31T15:07:03Z
what: #8554 active twin tab loses its location (PR #8593 reviewer). Continue fix/twin-tab-book-name-8554 @ 673f4d925 on wip/twin8554n.
instructions: FIX.md + notes/dec31.md section twin8554n
wip: wip/twin8554n (not yet)
next: read notes, reproduce on 673f4d925
heartbeat: 2026-12-31T15:09:08Z
wip: wip/twin8554n db707b445
done so far:
- test 7abc0be34 fails on 673f4d925 (book 20 px at width 20), passes after fix
- fix: book width = min(bookPart, max(min(24, w/2), w - suffix)) in buildFadedTabTitle
next: related tests branch vs base (test/navigation, tabs), analyze, ui_lint, merge-tree, then real shots per twin8554m (notes/linuxshots/SHOTS.md, 8/12/16 mixed tabs, dev above, new head below)
heartbeat: 2026-12-31T15:32:03Z (loop, real shots build running)
takeover: 2026-12-31T16:47:27Z from 0b1327172 (worker 00-E run 16:46Z)
next: related tests, analyze, ui_lint, merge-tree, real shots
heartbeat: 2026-12-31T16:55:23Z
done so far (takeover run):
- flutter 3.50.1 + gtk libs installed; faded_tab_title_test: 10/10 pass on db707b445, new test fails on 673f4d925 lib (book 20 > 10.01)
next: test/navigation + tab tests branch vs 673f4d925, analyze/format/ui_lint, merge-tree, real shots
heartbeat: 2026-12-31T17:02:43Z (loop)
heartbeat: 2026-12-31T17:07:37Z
- test/navigation: branch 842 pass / 1 fail, base 673f4d925 841 / 1 (same root-only failure checkLibraryIsEmpty #1483); analyze+format clean; ui_lint 0 new; merge-tree clean vs dev; only open PR touching the files is #8593 (ff from it)
next: real shots per twin8554m harness (prbody/twin8554m-fix), then prbody/twin8554n-fix
heartbeat: 2026-12-31T17:10:31Z
- shots env ready (WPE 2.48.7 + lunar libs + libjpeg62, library v44 db.zst sha 13ba97ef..., Xvfb :99). harness = shots_8554m_test.dart from prbody/twin8554m-fix REPORT.md
running: BEFORE phase (aa70ad07f) via flutter test integration_test/shots_8554m_test.dart -d linux; then PR 673f4d925, then new head db707b445
next: strips dev/PR/new, push qa-shots/8554-mixed-real2, prbody/twin8554n-fix
heartbeat: 2026-12-31T17:17:46Z (loop)
heartbeat: 2026-12-31T17:32:49Z (loop)
heartbeat: 2026-12-31T17:38:54Z
- shots pushed: qa-shots/8554-mixed-real2 @ 02072beec (dev/PR/new strips 8/12/16); final branch fix/twin-tab-book-name-8554n @ db707b445 (= wip/twin8554n)
- BODY drafted (/home/user/work/pb). running: test/design_system/responsive branch vs base
next: push prbody/twin8554n-fix
done: prbody/twin8554n-fix 6b0361342 (2026-12-31T17:43:25Z)
