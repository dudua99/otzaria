claim fix-8423 by worker 00-B, started 2026-12-29T05:13Z
heartbeat: 2026-12-29T05:22:06Z
instructions: FIX.md + notes/new29.md section 8423
wip: wip/fix-8423 dd0ce68bd (first test draft); final branch fix/find-ref-double-book-name-8423 @ f00c411ff
done so far:
- root cause: NOT qualifyAltTocReference (AltToc); the main TOC titleHeadingId in seforim_repository.dart _buildTocCacheForBook only drops a root equal to the title (2d7b7c36e). Beit Meir YD root "בית מאיר יורה דעה".
- v44 scan: 128 books with a single line-0 root whose words are a subsequence of the title starting with the same word; 2 (ימי מוהרנת) start with another word -> kept.
- test 57d6c157c fails on dev, fix f00c411ff passes test/find_ref/find_ref_title_heading_test.dart (45/45)
next: regression tests branch vs base, analyze, ui_lint, merge-tree, prbody
done: prbody/8423-fix 80f846afb (READY, branch fix/find-ref-double-book-name-8423 @ f00c411ff) 2026-12-29T05:39:37Z
