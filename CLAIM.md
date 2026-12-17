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
