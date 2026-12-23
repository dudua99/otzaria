claim fix-8055a (worker 99-U1)
started: 2026-12-23T08:31Z; heartbeat 2026-12-23T08:38:00Z
instructions: FIX.md + notes/ms23.md section 8055a + notes/in/8055.md
wip: wip/fix-8055a (not yet)
done so far:
- physical RIGHT column = config key 'left' (page_shape_default_commentators.dart: position 0 -> 'left'; Row is RTL) = single _CommentaryPane with חלקת מחוקק by default; key 'right' = בית שמואל.
- v41 DB: SA EH (book 384) -> חלקת מחוקק (3809) 2261 COMMENTARY links, 922 src lines 5..2190; 73 non-monotonic.
- built a real-data widget test (PageShapeScreen harness of page_shape_right_pane_follows_main_test.dart + fixture extracted from v41 DB) that scrolls main and logs expected vs visible index per column.
next: run it on dev and on 0.9.98.3+809; then scrollbar / jump / selected line / multiple mode.
