claim: fix-4394g
worker: 00-C
started: 2026-12-17T11:41Z
heartbeat: 2026-12-17T12:01:17Z
wip: wip/fix-4394g 0ebfd9cc1 (tests commit)
instructions: FIX.md + notes/4394g.md (same branch feat/commentary-marker-spacing-4394f fast-forward, PR #7669 head c7a1d5b04)
done so far:
- v42 investigation (python+zstd over link/link_anchor/line_content): SA commentaries start with "(L)" (no tags), letter == base anchor label in ~99%; ש"ך YD/CM, חוו"ד, Tur commentaries, קונטרס אחרון: no head letter; באר הגולה חו"מ uses "L)"; MB 1011 "{L}"; עטרת זקנים label ◆ (mismatch -> unchanged)
- design: CommentaryContent(headLetterLikeMarker) wraps leading token in <span class="link-anchor-head link-anchor-N" data-marker="FORM">TOKEN</span>; RaisedMarkerOverlay paints FORM in variant style; inline glyph transparent keeps original chars (copy/search unchanged)
- tests committed 0ebfd9cc1 (test/book_common/utils/link_anchor_head_letter_test.dart, test/widgets/commentary/commentary_head_letter_test.dart)
- fix implemented locally (markCommentaryHeadLetter in link_anchor_markers.dart; RaisedMarker.paintText; smart_text_css; formatTextWithParentheses head skip; CommentaryContent.headLetterLikeMarker <- showAnchorMarker)
- env: apt CI deps, WPE /opt/wpe-sdk + lunar libs + libjpeg62 done; v42 db at ~/lib42/seforim.db
next: run tests, commit fix, suites branch vs base, then real-app shots (template = shots test in prbody/4394f-fix:REPORT.md)
2026-12-17T12:22:36Z progress:
- clean commits on wip/fix-4394g-clean: 316d46e49 (tests) + 3684cc00a (fix) on top of c7a1d5b04 (PR #7669 branch head). New tests pass (23 unit + 7 widget).
- running (detached): flutter test -j 1 test/book_common test/widgets test/text_book test/printing test/utils test/pdf_book on branch (/home/user/otzaria, log /tmp/suite_branch.log) and base c7a1d5b04 (worktree ../base, /tmp/suite_base.log)
next: suite counts; real-app shots (oc_1 + yd_91, light+dark; before=c7a1d5b04 after=3684cc00a); BODY/VERDICT; FF push to feat/commentary-marker-spacing-4394f
heartbeat: 2026-12-17T12:37:31Z (loop)
2026-12-17T12:38:23Z: real-app finding: pane wraps head "(א)" in link-anchor-range (linked anchor) -> regex now allows that wrapper. Clean commits now on wip/fix-4394g-clean2: 0126f7b16 (tests) + eefcaacf3 (fix). Shots worktree /home/user/shots (test integration_test/shots_4394g_test.dart, runner /tmp/claude-0/inv/run_shots.sh <phase>); commentaryPaneOpen:true + UpdateSelectedIndex needed to show the pane.
next: AFTER shots rerun, BEFORE = lib files from c7a1d5b04, compare, push qa-shots/4394g-real, BODY/VERDICT, FF push PR branch
heartbeat: 2026-12-17T12:52:34Z (loop)
heartbeat: 2026-12-17T13:07:37Z (loop)
heartbeat: 2026-12-17T13:22:40Z (loop)
done: prbody/4394g-fix cc215b13111aa9361a520bc2ce6cbafa377f7808 (PR branch feat/commentary-marker-spacing-4394f @ eefcaacf3, shots qa-shots/4394g-real @ 2074c411f) 2026-12-17T13:23:52Z
