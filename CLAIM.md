claim fix-8443
started: 2026-12-29T12:05:34Z
worker: 99-U8
instructions: FIX.md + notes/round29.md section 8443 + notes/8443-input.md
wip: wip/fix-8443
next: setup, library v44 DB check of Tosafot links Chullin 112a
heartbeat: 2026-12-29T12:14:47Z
done so far:
- v44 DB (SeforimLibrary release v44-20261218123905, sha256 ok): Tosafot on Chullin (book 1935) has 4 dibburim on 112a (lineIndex 1248-1251), all linked COMMENTARY to Chullin lines 3432,3434,3436,3441 (112a א,ג,ה,י). No link_suppressed_side rows. Neighbours 111a/111b/112b/113a similar density. => not missing data.
- real getLinksForBookRange('חולין',17, exactBookId 132, 3400..3470) returns those links (probe test/_probe/chullin_probe_test.dart, not committed).
next: check commentators tab segment selection / commentator filter (commentators_tab_screen.dart, commentary_list_base.dart) with a widget test.
done: prbody/8443-fix d3135b6 (2026-12-29T12:17:44Z)
