claim: fix-4394g
worker: 00-C
started: 2026-12-17T11:41Z
heartbeat: 2026-12-17T11:49:35Z
wip: wip/fix-4394g (none yet)
instructions: FIX.md + notes/4394g.md (same branch feat/commentary-marker-spacing-4394f fast-forward, PR #7669 head c7a1d5b04)
done so far:
- v42 investigation (python+zstd over link/link_anchor/line_content): SA commentaries start with "(L)" (no tags), letter == base anchor label in ~99%; ש"ך YD/CM, חוו"ד, Tur commentaries, קונטרס אחרון: no head letter; באר הגולה חו"מ uses "L)"; MB 1011 "{L}"; עטרת זקנים label ◆ (mismatch -> unchanged)
- design: CommentaryContent(headLetterLikeMarker) wraps leading token in <span class="link-anchor-head link-anchor-N" data-marker="FORM">TOKEN</span>; RaisedMarkerOverlay paints FORM in variant style; inline glyph transparent keeps original chars (copy/search unchanged)
next: tests (link_anchor_head_letter_test + widget test both paths), then implementation
