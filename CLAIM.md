claim 4394d4
interrupted: run time budget (worker 99-U9, 2026-12-15T12:46:22Z) — partial work, take over after 5h (or earlier by the coordinator).

DONE so far
- feat/commentary-marker-tiers-4394-c @ f0779d652 = round 3 (feat/commentary-marker-tiers-4394-b @ 46868eecc) rebased onto upstream/dev 8e7cad385 (was 303 behind).
  Conflicts only in the 3 files that 30506c7a5 had reverted (commentator_group_builder / commentators_menu / commentator_name_matching): resolved to dev, so 30506c7a5 became empty and was dropped -> 10 commits, same 25-file diff.
  dart analyze on all touched files: clean. flutter test -j 1 link_anchor_commentator_tiers/markers/variants + raised_markers: 136 passed.
- Round-3 style axes (read from code): tier (scale .88/.76/.68, opacity .85/.75/.70, raised only tertiary), delimiter ( ) [ ] { } none, bold; ONE fixed font Mekorot for all markers. No square-script axis yet.
- (4) spacing REPRODUCED in the real Linux app (library v43, 1280x800, justify, light), measurement test attached (shots_4394_test.dart, local only, opens SA CM/OC @40 with all their commentators, measures per marker the gap to the previous/next visible glyph via RenderParagraph boxes):
  OC: e.g. "כי אם⟦ [ב] ⟧מלאחריו" gapBefore=10.5px gapAfter=2.6px; "ומלפניו (ד) טפחיים" 10.5 vs 2.6; "אסור לישן (ז) {יא}" 10.5 vs 5.2.
  Cause visible in the data: the marker is injected right BEFORE the next visible char after the anchor, i.e. after the word space -> before = stretched U+0020 + U+2009, after = U+2009 only (not stretched) -> glued to the following word.
  Also: a raised tertiary marker (באר הגולה, no gaps) followed by inline markers: "וכו'. ב [א]" 8.0 vs 2.6.
  CM @40 mostly measured symmetric (diff 0) — check why before fixing (different line slack?); full per-marker log in r3_markers.log / r3_summary.log here.
NOT DONE: (2) Netivot one style / Ketzot, font axis FrankRuhlCLM instead of bold; (3) tones + contrast table; (4) fix + failing test; shots; BODY.md.
Proposed mapping (no two equal on a page; M=Mekorot, S=FrankRuhlCLM square, bold axis replaced by font):
  CM: ש"ך P( )M, סמ"ע P[ ]M, קצות P{ }S, באר היטב S( )M, אורים S( )S, גר"א S{ }M, תומים S{ }S, נתיבות (both) S[ ]M, באר הגולה T none.
  OC: מג"א P( )M, ט"ז P[ ]M, מ"ב P{ }M, באר היטב S( )M, שערי תשובה S[ ]M, עטרת זקנים S{ }M, חק יעקב S( )S; EH: בית שמואל P[ ]S.
Environment note: smart-search-free; Linux build works with SHOTS.md recipe (Flutter 3.50.1).
